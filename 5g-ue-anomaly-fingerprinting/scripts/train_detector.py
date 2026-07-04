#!/usr/bin/env python3
"""
Trains and evaluates the UE device-fingerprinting anomaly detector on
dataset/tracks.csv. The framing: learn what EACH device archetype's behavior
normally looks like (phone, sensor, camera, smart_meter), then detect a
device whose behavior deviates from its OWN claimed type's baseline -- not a
single generic "benign vs attack" split. sensor_compromised identities are
the test case: they keep the sensor's normal tiny periodic report pattern
but additively inject abrupt re-registration churn a real sensor never does.

Feature set: mean_gap, std_gap, cv_gap, mean_duration, mean_n_messages,
upf_max_gap, upf_min_gap, upf_n_packets, sd_value, five_qi. has_sec_mode_cmd,
mean_n_pdu_sessions, and sst_value are dropped -- constant (=1) across every
identity in this dataset (every successful registration includes Security
Mode Command; only one PDU session ever auto-establishes per UE in this
UERANSIM build; every device type in this project uses sst=1, only sd
varies), the same kind of finding the prior identity-attribution project
made about constant features in this exact testbed. sd_value and five_qi
(REPORT.md Section 20) are the two NEW features: both are real, subscriber-
provisioned-and-varying NGAP signals (slice differentiator + 5QI), added on
top of the original 8 by request -- but both are CONSTANT WITHIN a device
type by construction (every identity of a given type is provisioned with
the same slice+QoS), so they contribute nothing to within-type LOO-CV (the
detectors below) and exist here purely so the generic/pooled-detector
contrast and the per-type fingerprint summary can show what they actually
do: separate types from each other, not deviations within a type.

Two evaluations:
  1. Per-device-type fingerprint summary: mean/std of each feature, per
     type -- showing the archetypes are behaviorally distinguishable from
     each other before any anomaly detection happens at all.
  2. Per-type baseline detector: One-Class SVM fit on ONLY that type's
     normal identities (LOO-CV for the false-positive rate on held-out
     normal samples of the same type), then sensor_compromised evaluated
     specifically against the SENSOR baseline -- the type it's impersonating
     -- contrasted against a generic detector fit on ALL benign types pooled,
     to show why a type-specific baseline is the right comparison here.

Usage:
    python3 train_detector.py --tracks dataset/tracks.csv
"""
import argparse
import csv
from collections import defaultdict

import numpy as np
from sklearn.svm import OneClassSVM
from sklearn.preprocessing import StandardScaler

FEATURES = ["mean_gap", "std_gap", "cv_gap", "mean_duration", "mean_n_messages",
            "upf_max_gap", "upf_min_gap", "upf_n_packets", "sd_value", "five_qi"]
NORMAL_TYPES = ["phone", "sensor", "camera", "smart_meter",
                "ar_vr_headset", "connected_car", "industrial_iot_plc", "drone",
                "smart_lock", "voice_assistant", "asset_tracker", "fwa_cpe_router"]
# Three deviation axes per type: "_compromised" (churn injection -- deviates
# on the control-plane gap-stat features), "_compromised_volume" (a blunt,
# fixed-4x-multiplier data-volume spike), and "_compromised_adaptive" (an
# evasive volume spike calibrated from the type's own measured normal
# upf_n_packets distribution to land at ~mean+1.5std instead of a blind 4x --
# Phase 3, testing whether the per-type baseline still catches a deviation
# deliberately tuned to minimize its footprint). The 4 device-diversity
# types added after Phase 3 (ar_vr_headset/connected_car/industrial_iot_plc/
# drone) only have the churn axis so far -- the missing volume/adaptive
# identities are simply absent from by_type_idx, and every lookup below
# already guards on `if not idx: continue`, so this is safe, not a bug.
COMPROMISED_TYPES = {
    t: [f"{t}_compromised", f"{t}_compromised_volume", f"{t}_compromised_adaptive"]
    for t in NORMAL_TYPES
}


def load(tracks_path):
    rows = list(csv.DictReader(open(tracks_path)))
    X = np.array([[float(r[f]) for f in FEATURES] for r in rows])
    return rows, X


def fingerprint_summary(rows, X):
    print("=== Per-device-type fingerprint (mean ± std, raw units) ===")
    by_type = defaultdict(list)
    for r, x in zip(rows, X):
        by_type[r["profile"]].append(x)
    for profile, vecs in by_type.items():
        arr = np.array(vecs)
        print(f"\n{profile} (n={len(vecs)}):")
        for i, f in enumerate(FEATURES):
            print(f"  {f:18s} {arr[:, i].mean():12.4f} ± {arr[:, i].std():.4f}")


def loo_cv_fpr(Xs_type, label):
    """Fraction of held-out normal samples of this type wrongly flagged
    anomalous, refitting on the rest each time."""
    n = len(Xs_type)
    if n < 2:
        print(f"  [{label}] n={n}, too few for LOO-CV")
        return
    flagged = 0
    for i in range(n):
        train = np.delete(Xs_type, i, axis=0)
        model = OneClassSVM(kernel="rbf", nu=0.2, gamma="scale")
        model.fit(train)
        pred = model.predict(Xs_type[[i]])[0]
        flagged += int(pred == -1)
    print(f"  [{label}] LOO-CV false-positive rate on held-out normal: {flagged}/{n}")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--tracks", default="dataset/tracks.csv")
    args = ap.parse_args()

    rows, X = load(args.tracks)
    fingerprint_summary(rows, X)

    by_type_idx = defaultdict(list)
    for i, r in enumerate(rows):
        by_type_idx[r["profile"]].append(i)

    # Per-type sections use a scaler fit on ONLY that type's normal
    # identities, not one global scaler across all types pooled. upf_n_packets
    # alone ranges from ~8 (smart_meter) to ~100,000 (camera) -- a single
    # global StandardScaler's std for that feature is dominated by camera's
    # scale, which crushes a real, large *relative* deviation in a low-volume
    # type (e.g. smart_meter going from 8 to 40 packets, a 5x increase) down
    # to a near-zero value in standardized units before the per-type model
    # ever sees it. Each type's own scale is the only meaningful yardstick
    # for "is this identity unusual for its type".
    print("\n=== Per-type baseline detectors (One-Class SVM, fit on that type's normal identities only) ===")
    type_scalers = {}
    type_normal_scaled = {}
    for t in NORMAL_TYPES:
        idx = by_type_idx.get(t, [])
        if not idx:
            continue
        scaler_t = StandardScaler()
        Xs_t = scaler_t.fit_transform(X[idx])
        type_scalers[t] = scaler_t
        type_normal_scaled[t] = Xs_t
        loo_cv_fpr(Xs_t, t)

    # The generic/pooled contrast is the one place a single shared scaler is
    # actually the right call -- "pooling types together" is the point being
    # tested here, scale included.
    all_normal_idx = [i for t in NORMAL_TYPES for i in by_type_idx.get(t, [])]
    generic_scaler = None
    generic_model = None
    if all_normal_idx:
        generic_scaler = StandardScaler()
        Xs_generic_normal = generic_scaler.fit_transform(X[all_normal_idx])
        generic_model = OneClassSVM(kernel="rbf", nu=0.2, gamma="scale")
        generic_model.fit(Xs_generic_normal)

    for t in NORMAL_TYPES:
        normal_idx = by_type_idx.get(t, [])
        if not normal_idx:
            continue
        scaler_t = type_scalers[t]
        type_model = OneClassSVM(kernel="rbf", nu=0.2, gamma="scale")
        type_model.fit(type_normal_scaled[t])

        for compromised_t in COMPROMISED_TYPES[t]:
            compromised_idx = by_type_idx.get(compromised_t, [])
            if not compromised_idx:
                continue

            print(f"\n=== {compromised_t} evaluated against the {t.upper()}-specific baseline (the type it impersonates) ===")
            preds = type_model.predict(scaler_t.transform(X[compromised_idx]))
            for i, p in zip(compromised_idx, preds):
                print(f"  {rows[i]['supi']} ({rows[i]['profile']}): "
                      f"{'FLAGGED as deviating from ' + t + ' baseline' if p == -1 else 'NOT flagged (missed)'}")

            print(f"=== Contrast: {compromised_t} evaluated against a GENERIC detector (fit on ALL benign types pooled) ===")
            if generic_model is not None:
                preds = generic_model.predict(generic_scaler.transform(X[compromised_idx]))
                for i, p in zip(compromised_idx, preds):
                    print(f"  {rows[i]['supi']} ({rows[i]['profile']}): "
                          f"{'FLAGGED' if p == -1 else 'NOT flagged (missed)'}")

    if all_normal_idx and generic_model is not None:
        # generic model's false-positive rate on normal identities of all types pooled,
        # since pooling types together is exactly the comparison this section exists to make
        other_preds = generic_model.predict(Xs_generic_normal)
        fp = int(np.sum(other_preds == -1))
        print(f"\n  generic-model false positives among the {len(all_normal_idx)} pooled normal identities: {fp}")


if __name__ == "__main__":
    main()
