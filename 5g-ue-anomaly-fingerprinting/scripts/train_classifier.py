#!/usr/bin/env python3
"""
A device-TYPE classifier, the complementary task to train_detector.py's
per-type anomaly detection. train_detector.py asks "does this identity
deviate from its OWN claimed type's baseline?" (one model per type, fit on
that type's normal identities only). This script asks a different question:
"given only its behavioral + slice/QoS features, which of the 12 known
types does this identity actually look like?" -- ordinary supervised
multi-class classification, label = profile.

Per instruction, trained on NORMAL identities only (role == "benign") --
compromised identities are excluded, since they are not a 13th class, they
are deviant behavior of an already-known type, which is train_detector.py's
job to catch, not this script's.

Same 10-feature set as train_detector.py: the 8 behavioral/timing features
plus sd_value/five_qi (REPORT.md Section 20). Unlike the anomaly-detection
task, where sd_value/five_qi are useless (constant within a type, by
construction), they should be genuinely informative HERE -- they vary
*across* types by design (2 slices x 7 QoS classes spread over 12 types),
which is exactly the kind of signal a type classifier can use that a
per-type anomaly detector cannot. This script's main comparison is the
classifier's LOO-CV accuracy WITH vs WITHOUT those 2 features, to quantify
that difference directly rather than just asserting it.

n=6-8 normal identities per type (Section 20.5/REPORT.md) is small for a
12-class problem -- leave-one-out cross-validation (the same small-sample
methodology used throughout this project) is used instead of a held-out
test split, since a single train/test split at this sample size would be
too noisy to mean anything.

Usage:
    python3 train_classifier.py --tracks dataset/tracks_run10.csv
"""
import argparse
import csv
from collections import Counter, defaultdict

import numpy as np
from joblib import Parallel, delayed
from sklearn.ensemble import RandomForestClassifier
from sklearn.preprocessing import StandardScaler
from sklearn.model_selection import LeaveOneOut
from sklearn.metrics import confusion_matrix

FEATURES = ["mean_gap", "std_gap", "cv_gap", "mean_duration", "mean_n_messages",
            "upf_max_gap", "upf_min_gap", "upf_n_packets", "sd_value", "five_qi"]
BEHAVIORAL_ONLY = FEATURES[:8]


def load_normal(tracks_path):
    rows = [r for r in csv.DictReader(open(tracks_path)) if r["role"] == "benign"]
    return rows


def _fit_one_fold(X, y, train_idx, test_idx, seed):
    scaler = StandardScaler().fit(X[train_idx])
    Xtr, Xte = scaler.transform(X[train_idx]), scaler.transform(X[test_idx])
    # n_jobs=1 deliberately: each fold's forest is tiny (300 trees, <300
    # rows) -- parallelizing tree-building per fold loses to thread spin-up
    # overhead. Parallelizing ACROSS folds (below) is what actually uses a
    # many-core host productively.
    clf = RandomForestClassifier(n_estimators=300, random_state=seed, n_jobs=1)
    clf.fit(Xtr, y[train_idx])
    return test_idx[0], clf.predict(Xte)[0]


def loo_accuracy(rows, features, seed=0):
    X = np.array([[float(r[f]) for f in features] for r in rows])
    y = np.array([r["profile"] for r in rows])

    loo = LeaveOneOut()
    splits = list(loo.split(X))
    results = Parallel(n_jobs=-1)(
        delayed(_fit_one_fold)(X, y, train_idx, test_idx, seed) for train_idx, test_idx in splits
    )
    preds = np.empty(len(y), dtype=object)
    for idx, pred in results:
        preds[idx] = pred

    acc = float(np.mean(preds == y))
    per_class = {}
    for t in sorted(set(y)):
        idx = y == t
        per_class[t] = float(np.mean(preds[idx] == y[idx]))
    return acc, per_class, y, preds


def feature_importances(rows, features, seed=0):
    """Fit once on the full normal set (not LOO) purely to read off which
    features the forest leans on -- a qualitative ranking, not a CV metric."""
    X = np.array([[float(r[f]) for f in features] for r in rows])
    y = np.array([r["profile"] for r in rows])
    scaler = StandardScaler().fit(X)
    clf = RandomForestClassifier(n_estimators=300, random_state=seed)
    clf.fit(scaler.transform(X), y)
    return sorted(zip(features, clf.feature_importances_), key=lambda kv: -kv[1])


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--tracks", default="dataset/tracks_run10.csv")
    args = ap.parse_args()

    rows = load_normal(args.tracks)
    counts = Counter(r["profile"] for r in rows)
    print(f"=== Loaded {len(rows)} normal identities across {len(counts)} types -- {args.tracks} ===")
    for t, n in sorted(counts.items()):
        print(f"  {t:20s} n={n}")

    print("\n=== LOO-CV multi-class accuracy: 10 features (behavioral + slice/QoS) ===")
    acc10, per_class10, y, preds10 = loo_accuracy(rows, FEATURES)
    print(f"Overall accuracy: {acc10:.3f} ({int(round(acc10 * len(rows)))}/{len(rows)})")
    for t, a in sorted(per_class10.items()):
        print(f"  {t:20s} {a:.3f}")

    print("\n=== LOO-CV multi-class accuracy: 8 features (behavioral only, no slice/QoS) ===")
    acc8, per_class8, _, preds8 = loo_accuracy(rows, BEHAVIORAL_ONLY)
    print(f"Overall accuracy: {acc8:.3f} ({int(round(acc8 * len(rows)))}/{len(rows)})")
    for t, a in sorted(per_class8.items()):
        print(f"  {t:20s} {a:.3f}")

    print(f"\n=== Effect of adding slice/QoS: {acc8:.3f} -> {acc10:.3f} "
          f"({'+' if acc10 >= acc8 else ''}{(acc10 - acc8) * 100:.1f} points) ===")

    print("\n=== Feature importances (fit on full normal set, 10 features) ===")
    for f, imp in feature_importances(rows, FEATURES):
        print(f"  {f:18s} {imp:.3f}")

    print("\n=== Confusion matrix (10 features, rows=true, cols=predicted) -- misclassifications only ===")
    labels = sorted(set(y))
    cm = confusion_matrix(y, preds10, labels=labels)
    for i, t in enumerate(labels):
        wrong = [(labels[j], cm[i, j]) for j in range(len(labels)) if j != i and cm[i, j] > 0]
        if wrong:
            print(f"  {t:20s} -> {wrong}")
    if not any(cm[i, j] for i in range(len(labels)) for j in range(len(labels)) if i != j):
        print("  (none -- every identity classified correctly)")


if __name__ == "__main__":
    main()
