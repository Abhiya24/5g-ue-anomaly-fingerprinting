#!/usr/bin/env python3
"""
Conformal prediction on top of the device-TYPE classifier (train_classifier.py),
as a single-model alternative to train_detector.py's per-type anomaly detector.

Motivation: the per-type detector (Section 6/18/19/22) gets the best raw
detection numbers, but it does so by being 12 separate one-class models, each
needing its own clean baseline and its own tuned threshold -- expensive to
maintain and onboard a new device type into. The classifier (Section 21/22.4)
is a single shared model, cheap to maintain, but its raw confidence score
isn't a calibrated anomaly signal -- it was never asked to be one.

Conformal prediction turns the SAME single classifier into a calibrated,
per-class novelty test without training anything new per type:

1. Non-conformity measure (NCM) for a point x claiming type t:
     NCM(x, t) = 1 - P(t | x)        (low confidence in claimed type = high NCM)
2. Calibration: for each type t, the distribution of NCM scores that NORMAL
   devices of type t actually get, measured fairly via leave-one-out (each
   normal identity is scored by a model that never saw it during training --
   the same LOO methodology this project uses everywhere else).
3. For a new device (rogue or not) claiming type t, compute its NCM under a
   classifier fit on ALL normal data, then its conformal p-value against
   type t's calibration distribution:
     p = (#{calibration NCMs >= test NCM} + 1) / (n_calibration + 1)
   A small p-value means "a normal device of this type is very unlikely to
   score this badly" -- i.e. flag it.

This is ONE trained classifier, reused for two jobs (fingerprinting +
calibrated novelty detection) instead of N per-type models.

Usage:
    python3 test_conformal_classifier.py --tracks dataset/tracks_run11.csv
"""
import argparse
import csv
from collections import defaultdict

import numpy as np
from joblib import Parallel, delayed
from sklearn.ensemble import RandomForestClassifier
from sklearn.preprocessing import StandardScaler
from sklearn.model_selection import LeaveOneOut

FEATURES = ["mean_gap", "std_gap", "cv_gap", "mean_duration", "mean_n_messages",
            "upf_max_gap", "upf_min_gap", "upf_n_packets", "sd_value", "five_qi"]

SUFFIXES = ["_compromised_adaptive", "_compromised_volume", "_compromised"]


def true_type(profile):
    for suf in SUFFIXES:
        if profile.endswith(suf):
            return profile[: -len(suf)], suf[1:]
    return profile, None


def _fit_one_fold_ncm(X, y, train_idx, test_idx, seed):
    scaler = StandardScaler().fit(X[train_idx])
    Xtr, Xte = scaler.transform(X[train_idx]), scaler.transform(X[test_idx])
    # n_jobs=1 deliberately -- see train_classifier.py's _fit_one_fold for why
    # (tiny per-fold forests don't benefit from internal parallelism; the
    # outer Parallel() over folds below is what uses a many-core host well).
    clf = RandomForestClassifier(n_estimators=300, random_state=seed, n_jobs=1)
    clf.fit(Xtr, y[train_idx])
    classes = list(clf.classes_)
    proba = clf.predict_proba(Xte)[0]
    i = test_idx[0]
    return i, 1.0 - proba[classes.index(y[i])]


def loo_ncm(rows, features, seed=0):
    """NCM = 1 - P(true_type | x), each scored by a model that never saw it."""
    X = np.array([[float(r[f]) for f in features] for r in rows])
    y = np.array([r["profile"] for r in rows])
    loo = LeaveOneOut()
    splits = list(loo.split(X))
    results = Parallel(n_jobs=-1)(
        delayed(_fit_one_fold_ncm)(X, y, train_idx, test_idx, seed) for train_idx, test_idx in splits
    )
    ncm = np.empty(len(y))
    for i, val in results:
        ncm[i] = val
    return ncm, y


def conformal_p(test_ncm, calib_ncms):
    return (np.sum(calib_ncms >= test_ncm) + 1) / (len(calib_ncms) + 1)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--tracks", default="dataset/tracks_run11.csv",
                     help="source of the normal/calibration identities")
    ap.add_argument("--rogue-tracks", default=None,
                     help="source of the rogue identities to test against the "
                          "calibration set, if different from --tracks (e.g. a "
                          "larger merged calibration pool tested against the "
                          "original run's rogue identities)")
    ap.add_argument("--alpha", type=float, default=0.10,
                     help="flag as non-conforming if p-value < alpha")
    args = ap.parse_args()

    calib_rows = list(csv.DictReader(open(args.tracks)))
    normal = [r for r in calib_rows if r["role"] == "benign"]
    rogue_source = args.rogue_tracks or args.tracks
    rogue_rows = list(csv.DictReader(open(rogue_source)))
    rogue = [r for r in rogue_rows if r["role"] != "benign"]

    print(f"=== Step 1: LOO calibration scores for {len(normal)} normal identities ===")
    ncm_normal, y_normal = loo_ncm(normal, FEATURES)
    calib = defaultdict(list)
    for score, t in zip(ncm_normal, y_normal):
        calib[t].append(score)
    calib = {t: np.array(v) for t, v in calib.items()}
    for t in sorted(calib):
        print(f"  {t:20s} n={len(calib[t])}  NCM mean={calib[t].mean():.3f}")

    print(f"\n=== Step 2: false-positive rate on calibration set itself "
          f"(self-consistency check, alpha={args.alpha}) ===")
    fp_count, fp_total = 0, 0
    for t, scores in calib.items():
        for i, s in enumerate(scores):
            rest = np.delete(scores, i)
            p = conformal_p(s, rest)
            fp_total += 1
            if p < args.alpha:
                fp_count += 1
    print(f"  {fp_count}/{fp_total} normal identities flagged at alpha={args.alpha} "
          f"({fp_count/fp_total*100:.1f}% false-positive rate)")

    print("\n=== Step 3: fit final classifier on ALL normal identities ===")
    Xn = np.array([[float(r[f]) for f in FEATURES] for r in normal])
    yn = np.array([r["profile"] for r in normal])
    scaler = StandardScaler().fit(Xn)
    clf = RandomForestClassifier(n_estimators=300, random_state=0)
    clf.fit(scaler.transform(Xn), yn)
    classes = list(clf.classes_)

    print(f"\n=== Step 4: conformal test on {len(rogue)} rogue identities "
          f"(claimed-type NCM vs. that type's calibration distribution) ===")
    by_axis = defaultdict(lambda: {"flagged": 0, "total": 0, "pvals": []})
    print(f"\n{'supi':18s} {'true_type':18s} {'axis':22s} {'NCM':8s} {'p-value':10s} flagged")
    for r in rogue:
        t, axis = true_type(r["profile"])
        if t not in classes or t not in calib:
            continue
        x = scaler.transform([[float(r[f]) for f in FEATURES]])
        proba = clf.predict_proba(x)[0]
        ncm = 1.0 - proba[classes.index(t)]
        p = conformal_p(ncm, calib[t])
        flagged = p < args.alpha
        by_axis[axis]["flagged"] += flagged
        by_axis[axis]["total"] += 1
        by_axis[axis]["pvals"].append(p)
        print(f"{r['supi']:18s} {t:18s} {axis or '-':22s} {ncm:8.3f} {p:10.3f} {flagged}")

    print(f"\n=== Summary: conformal flagging rate by deviation axis (alpha={args.alpha}) ===")
    for axis, d in sorted(by_axis.items()):
        rate = d["flagged"] / d["total"]
        print(f"  {axis:22s} flagged={d['flagged']}/{d['total']} ({rate*100:.0f}%)  "
              f"mean p-value={np.mean(d['pvals']):.3f}")

    total_flagged = sum(d["flagged"] for d in by_axis.values())
    total_n = sum(d["total"] for d in by_axis.values())
    print(f"\n=== Overall: {total_flagged}/{total_n} rogue identities flagged "
          f"({total_flagged/total_n*100:.0f}%) by ONE shared conformal model ===")


if __name__ == "__main__":
    main()
