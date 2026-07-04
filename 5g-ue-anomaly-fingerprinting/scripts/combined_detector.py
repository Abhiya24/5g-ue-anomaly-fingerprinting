#!/usr/bin/env python3
"""
Tests two combination strategies for rogue-device detection, using the two
tools built separately in this project:

  Method A -- per-type OCSVM (the established, validated detector from
  train_detector.py / evaluate_baselines.py): one One-Class SVM trained on
  each device type's normal identities. Most accurate but requires 12
  separately maintained models, one per type.

  Method B -- conformal model (the scalable alternative from
  test_conformal_classifier.py): ONE shared Random Forest classifier,
  calibrated via conformal prediction so its confidence scores become a
  valid statistical test.

Combination strategies:
  OR  -- flag if EITHER method fires. Expected: higher overall recall
         (catches anything either tool catches), at the cost of more
         false alarms (any normal device flagged by either method gets
         flagged by the combined system too).
  AND -- flag only when BOTH agree. Expected: fewer false alarms
         (a normal device has to fool both tools simultaneously), at the
         cost of missing some rogues that only one tool catches.

Outputs per-axis recall (churn / volume spike / adaptive spike) and FPR
on normal identities for all four conditions:
  A only, B only, A OR B, A AND B.

Usage:
    python3 combined_detector.py --calib-tracks dataset/tracks_calib_pool.csv
                                 --rogue-tracks  dataset/tracks_run11.csv
                                 --alpha 0.10
"""
import argparse
import csv
from collections import defaultdict

import numpy as np
from joblib import Parallel, delayed
from sklearn.ensemble import RandomForestClassifier
from sklearn.preprocessing import StandardScaler
from sklearn.svm import OneClassSVM

FEATURES = ["mean_gap", "std_gap", "cv_gap", "mean_duration", "mean_n_messages",
            "upf_max_gap", "upf_min_gap", "upf_n_packets", "sd_value", "five_qi"]

SUFFIXES = ["_compromised_adaptive", "_compromised_volume", "_compromised"]


def true_type(profile):
    for suf in SUFFIXES:
        if profile.endswith(suf):
            return profile[: -len(suf)], suf[1:]
    return profile, None


def feats(row):
    return [float(row[f]) for f in FEATURES]


# ---- Method A: per-type OCSVM -----------------------------------------------

def ocsvm_flags(normal_rows, rogue_rows, nu=0.2):
    """Train one OCSVM per type, return flag dict {supi: bool} for rogues,
    and LOO-based FPR dict {supi: bool} for normal identities.
    Threshold is the raw decision_function=0 boundary set by nu during
    training — NOT calibrated to a target FPR. See ocsvm_calibrated_flags
    for the calibrated version."""
    by_type = defaultdict(list)
    for r in normal_rows:
        by_type[r["profile"]].append(r)

    rogue_flags = {}
    for r in rogue_rows:
        t, _ = true_type(r["profile"])
        if t not in by_type:
            continue
        Xn = np.array([feats(n) for n in by_type[t]])
        scaler = StandardScaler().fit(Xn)
        clf = OneClassSVM(nu=nu, kernel="rbf").fit(scaler.transform(Xn))
        score = clf.decision_function(scaler.transform([feats(r)]))[0]
        rogue_flags[r["supi"]] = bool(score < 0)

    # LOO FPR on normal identities
    normal_flags = {}
    for t, rows in by_type.items():
        if len(rows) < 2:
            continue
        Xn = np.array([feats(r) for r in rows])
        for i, r in enumerate(rows):
            train_idx = [j for j in range(len(rows)) if j != i]
            scaler = StandardScaler().fit(Xn[train_idx])
            clf = OneClassSVM(nu=nu, kernel="rbf").fit(
                scaler.transform(Xn[train_idx])
            )
            score = clf.decision_function(scaler.transform([Xn[i]]))[0]
            normal_flags[r["supi"]] = bool(score < 0)

    return rogue_flags, normal_flags


def ocsvm_calibrated_flags(normal_rows, rogue_rows, target_fpr=0.10, nu=0.2):
    """Per-type OCSVM with a LOO-calibrated threshold.

    Instead of using the training-time nu parameter as the deployment
    threshold (which gave 46-75% FPR in Section 24 evaluation), this
    finds the decision_function percentile whose LOO-based FPR matches
    target_fpr -- directly analogous to conformal prediction's alpha.

    Steps per type:
    1. Compute LOO decision_function scores for all normal identities
       (each scored by a model trained without seeing it -- same LOO
       discipline used throughout this project).
    2. Set threshold = (target_fpr * 100)th percentile of those scores --
       approximately target_fpr fraction of normals score below it.
    3. Train a final model on ALL normals of that type and score rogues
       against the calibrated threshold.
    """
    by_type = defaultdict(list)
    for r in normal_rows:
        by_type[r["profile"]].append(r)

    # Step 1: LOO decision_function scores for every normal identity
    loo_scores_by_type = defaultdict(dict)
    for t, rows in by_type.items():
        if len(rows) < 2:
            continue
        Xn = np.array([feats(r) for r in rows])
        for i, r in enumerate(rows):
            train_idx = [j for j in range(len(rows)) if j != i]
            scaler = StandardScaler().fit(Xn[train_idx])
            clf = OneClassSVM(nu=nu, kernel="rbf").fit(
                scaler.transform(Xn[train_idx])
            )
            score = clf.decision_function(scaler.transform([Xn[i]]))[0]
            loo_scores_by_type[t][r["supi"]] = score

    # Step 2: per-type calibrated threshold at target_fpr percentile
    thresholds = {}
    for t, score_dict in loo_scores_by_type.items():
        scores = np.array(list(score_dict.values()))
        thresholds[t] = np.percentile(scores, target_fpr * 100)

    # Step 3a: normal identity flags using their own LOO scores
    normal_flags = {}
    for t, score_dict in loo_scores_by_type.items():
        thr = thresholds[t]
        for supi, score in score_dict.items():
            normal_flags[supi] = bool(score < thr)

    # Step 3b: rogue flags using full model + calibrated threshold
    rogue_flags = {}
    for t, rows in by_type.items():
        if t not in thresholds:
            continue
        Xn = np.array([feats(r) for r in rows])
        scaler = StandardScaler().fit(Xn)
        clf = OneClassSVM(nu=nu, kernel="rbf").fit(scaler.transform(Xn))
        thr = thresholds[t]
        for r in rogue_rows:
            rt, _ = true_type(r["profile"])
            if rt != t:
                continue
            score = clf.decision_function(scaler.transform([feats(r)]))[0]
            rogue_flags[r["supi"]] = bool(score < thr)

    return rogue_flags, normal_flags, thresholds


# ---- Method B: conformal model ----------------------------------------------

def _fit_fold_ncm(X, y, train_idx, test_idx, seed=0):
    scaler = StandardScaler().fit(X[train_idx])
    Xtr = scaler.transform(X[train_idx])
    Xte = scaler.transform(X[test_idx])
    clf = RandomForestClassifier(n_estimators=300, random_state=seed, n_jobs=1)
    clf.fit(Xtr, y[train_idx])
    classes = list(clf.classes_)
    proba = clf.predict_proba(Xte)[0]
    return test_idx[0], 1.0 - proba[classes.index(y[test_idx[0]])]


def conformal_flags(normal_rows, rogue_rows, alpha=0.10):
    """LOO calibration on normal_rows, then conformal p-value for each
    rogue, and self-consistency FPR check on normal identities."""
    from sklearn.model_selection import LeaveOneOut

    X = np.array([feats(r) for r in normal_rows])
    y = np.array([r["profile"] for r in normal_rows])

    loo = LeaveOneOut()
    splits = list(loo.split(X))
    results = Parallel(n_jobs=-1)(
        delayed(_fit_fold_ncm)(X, y, tr, te) for tr, te in splits
    )
    cal_ncm = np.empty(len(y))
    for i, val in results:
        cal_ncm[i] = val

    # Per-type calibration distributions
    calib = defaultdict(list)
    for ncm_val, t in zip(cal_ncm, y):
        calib[t].append(ncm_val)
    calib = {t: np.array(v) for t, v in calib.items()}

    # Full model trained on all normal identities
    scaler_full = StandardScaler().fit(X)
    clf_full = RandomForestClassifier(n_estimators=300, random_state=0, n_jobs=1)
    clf_full.fit(scaler_full.transform(X), y)
    classes_full = list(clf_full.classes_)

    def _p_val(x_row, claimed_type):
        if claimed_type not in calib:
            return 1.0
        proba = clf_full.predict_proba(scaler_full.transform([x_row]))[0]
        ncm = 1.0 - proba[classes_full.index(claimed_type)]
        return (np.sum(calib[claimed_type] >= ncm) + 1) / (len(calib[claimed_type]) + 1)

    # Rogue flags
    rogue_flags = {}
    for r in rogue_rows:
        t, _ = true_type(r["profile"])
        if t not in classes_full:
            continue
        p = _p_val(feats(r), t)
        rogue_flags[r["supi"]] = bool(p < alpha)

    # Self-consistency FPR on normal identities (LOO p-values)
    normal_flags = {}
    for i, r in enumerate(normal_rows):
        t = r["profile"]
        if t not in calib:
            continue
        rest = np.delete(calib[t], np.where(calib[t] == cal_ncm[i])[0][:1])
        p = (np.sum(rest >= cal_ncm[i]) + 1) / (len(rest) + 1)
        normal_flags[r["supi"]] = bool(p < alpha)

    return rogue_flags, normal_flags


# ---- Main -------------------------------------------------------------------

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--calib-tracks", default="dataset/tracks_calib_pool.csv")
    ap.add_argument("--rogue-tracks", default="dataset/tracks_run11.csv")
    ap.add_argument("--alpha", type=float, default=0.10,
                    help="conformal p-value threshold AND target FPR for calibrated OCSVM")
    ap.add_argument("--nu", type=float, default=0.20,
                    help="OCSVM nu used during training (not the threshold)")
    args = ap.parse_args()

    all_calib = list(csv.DictReader(open(args.calib_tracks)))
    all_rogue_src = list(csv.DictReader(open(args.rogue_tracks)))

    normal = [r for r in all_calib if r["role"] == "benign"]
    rogue = [r for r in all_rogue_src if r["role"] != "benign"]
    print(f"Normal calibration pool: {len(normal)} | Rogue test set: {len(rogue)}")
    print(f"Target FPR / conformal alpha: {args.alpha}\n")

    print(f"=== Running Method A (uncalibrated): per-type OCSVM nu={args.nu}, threshold=0 ===")
    a_rogue, a_normal = ocsvm_flags(normal, rogue, nu=args.nu)

    print(f"=== Running Method A* (calibrated): per-type OCSVM, threshold at {args.alpha*100:.0f}th pct of LOO scores ===")
    ac_rogue, ac_normal, thresholds = ocsvm_calibrated_flags(
        normal, rogue, target_fpr=args.alpha, nu=args.nu
    )
    print("  Per-type calibrated thresholds:")
    for t, thr in sorted(thresholds.items()):
        print(f"    {t:20s} threshold={thr:.4f}")

    print("=== Running Method B: conformal model ===")
    b_rogue, b_normal = conformal_flags(normal, rogue, alpha=args.alpha)

    # Combined flags (calibrated OCSVM OR/AND conformal)
    all_supis_rogue = set(ac_rogue) & set(b_rogue)
    all_supis_normal = set(ac_normal) & set(b_normal)
    or_rogue   = {s: ac_rogue[s] or  b_rogue[s]  for s in all_supis_rogue}
    and_rogue  = {s: ac_rogue[s] and b_rogue[s]  for s in all_supis_rogue}
    or_normal  = {s: ac_normal[s] or  b_normal[s] for s in all_supis_normal}
    and_normal = {s: ac_normal[s] and b_normal[s] for s in all_supis_normal}

    # Per-axis recall
    SUFFIXES_MAP = {
        "_compromised":          "churn",
        "_compromised_volume":   "volume_spike",
        "_compromised_adaptive": "adaptive_spike",
    }
    axes = ["churn", "volume_spike", "adaptive_spike"]

    def recall_by_axis(flag_dict):
        by_axis = defaultdict(lambda: [0, 0])
        for r in rogue:
            s = r["supi"]
            if s not in flag_dict:
                continue
            _, suf = true_type(r["profile"])
            axis = f"{suf.split('_compromised')[0]}churn" if suf == "compromised" else suf.replace("compromised_", "")
            axis_name = {"compromised": "churn",
                         "compromised_volume": "volume_spike",
                         "compromised_adaptive": "adaptive_spike"}.get(suf, suf)
            by_axis[axis_name][0] += flag_dict[s]
            by_axis[axis_name][1] += 1
        return by_axis

    def fpr(flag_dict):
        n = len(flag_dict)
        if n == 0:
            return 0.0, 0, 0
        flagged = sum(flag_dict.values())
        return flagged / n, flagged, n

    methods = [
        (f"A  uncalibrated (nu={args.nu})",    a_rogue,   a_normal),
        (f"A* calibrated ({args.alpha*100:.0f}% FPR target)", ac_rogue,  ac_normal),
        (f"B  conformal (α={args.alpha})",     b_rogue,   b_normal),
        ("A* OR  B",                           or_rogue,  or_normal),
        ("A* AND B",                           and_rogue, and_normal),
    ]

    print(f"\n{'Method':<35} {'Churn':>8} {'Volume':>8} {'Adaptive':>10} {'Overall':>9} {'FPR':>7}")
    print("-" * 85)
    for name, r_flags, n_flags in methods:
        by_axis = recall_by_axis(r_flags)
        totals = [0, 0]
        row = [name]
        for ax in axes:
            flagged, total = by_axis[ax]
            row.append(f"{flagged}/{total}")
            totals[0] += flagged
            totals[1] += total
        row.append(f"{totals[0]}/{totals[1]}")
        fpr_rate, fp, fn = fpr(n_flags)
        row.append(f"{fpr_rate*100:.1f}%")
        print(f"{row[0]:<35} {row[1]:>8} {row[2]:>8} {row[3]:>10} {row[4]:>9} {row[5]:>7}")

    by_axis_count = defaultdict(int)
    for r in rogue:
        _, suf = true_type(r["profile"])
        axis_name = {"compromised": "churn",
                     "compromised_volume": "volume_spike",
                     "compromised_adaptive": "adaptive_spike"}.get(suf, suf)
        by_axis_count[axis_name] += 1
    print("\nNote: FPR = fraction of NORMAL identities flagged by each method.")
    parts = ", ".join(f"{ax}={by_axis_count[ax]}" for ax in axes if by_axis_count[ax])
    print(f"{parts} rogue identities total.")


if __name__ == "__main__":
    main()
