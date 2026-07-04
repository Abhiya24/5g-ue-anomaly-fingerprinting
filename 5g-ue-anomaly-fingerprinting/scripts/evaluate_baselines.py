#!/usr/bin/env python3
"""
Phase-1 rigor pass on top of train_detector.py's proof-of-concept evaluation
(per-type OCSVM, fixed nu=0.2, hard flag/no-flag counts). Two things that
"more identities" alone doesn't fix:

  1. SCALING ABLATION: reproduces, programmatically and reproducibly, the
     global-vs-per-type StandardScaler comparison found by hand while
     debugging run3 (REPORT.md Section 12.2/12.3) -- across whichever of
     run1/run2/run3's tracks files are passed in, at a fixed nu=0.2 so the
     numbers are directly comparable to what's already in the report.

  2. MULTI-MODEL, SCORE-BASED EVALUATION: hard "flagged/not flagged" counts
     at one arbitrary threshold (nu=0.2) throw away most of the signal a
     one-class model produces. This computes continuous anomaly SCORES via
     leave-one-out (each normal identity scored by a model trained on the
     rest; each compromised identity scored by a model trained on the full
     normal set) and reports ROC-AUC -- which is threshold-independent and
     lets OneClassSVM (with a per-type nu chosen by LOO-AUC, not a fixed
     guess), IsolationForest, and LocalOutlierFactor(novelty=True) be
     compared on equal footing. AUC is reported per deviation axis (churn /
     volume, where both exist) and combined, since the cross-axis-
     generalization claim is the paper's central result.

Usage:
    python3 evaluate_baselines.py --tracks dataset/tracks_run3.csv
"""
import argparse
import csv
from collections import defaultdict

import numpy as np
from sklearn.svm import OneClassSVM
from sklearn.ensemble import IsolationForest
from sklearn.neighbors import LocalOutlierFactor
from sklearn.preprocessing import StandardScaler
from sklearn.metrics import roc_auc_score

FEATURES = ["mean_gap", "std_gap", "cv_gap", "mean_duration", "mean_n_messages",
            "upf_max_gap", "upf_min_gap", "upf_n_packets", "sd_value", "five_qi"]
NORMAL_TYPES = ["phone", "sensor", "camera", "smart_meter",
                "ar_vr_headset", "connected_car", "industrial_iot_plc", "drone",
                "smart_lock", "voice_assistant", "asset_tracker", "fwa_cpe_router"]
AXES = {
    "churn": "{t}_compromised",
    "volume": "{t}_compromised_volume",
    "adaptive": "{t}_compromised_adaptive",
}
NU_GRID = [0.05, 0.1, 0.15, 0.2, 0.25, 0.3, 0.4, 0.5]


def load(tracks_path):
    rows = list(csv.DictReader(open(tracks_path)))
    X = np.array([[float(r[f]) for f in FEATURES] for r in rows])
    by_type = defaultdict(list)
    for i, r in enumerate(rows):
        by_type[r["profile"]].append(i)
    return rows, X, by_type


# ---------------------------------------------------------------- Section 1
def scaling_ablation(rows, X, by_type, nu=0.2):
    """LOO-CV flagged-count for OCSVM@nu=0.2, global scaler vs per-type
    scaler, for every type that has normal identities -- the same
    comparison done by hand in REPORT.md Section 12.3, reproducible here."""
    all_normal_idx = [i for t in NORMAL_TYPES for i in by_type.get(t, [])]
    if not all_normal_idx:
        return []

    global_scaler = StandardScaler().fit(X[all_normal_idx])
    Xg = global_scaler.transform(X)

    out = []
    for t in NORMAL_TYPES:
        idx = by_type.get(t, [])
        if len(idx) < 2:
            continue
        global_flagged = _loo_flagged(Xg[idx], nu)

        local_scaler = StandardScaler().fit(X[idx])
        Xl = local_scaler.transform(X[idx])
        local_flagged = _loo_flagged(Xl, nu)

        out.append((t, len(idx), global_flagged, local_flagged))
    return out


def _loo_flagged(Xs_type, nu):
    n = len(Xs_type)
    flagged = 0
    for i in range(n):
        train = np.delete(Xs_type, i, axis=0)
        model = OneClassSVM(kernel="rbf", nu=nu, gamma="scale")
        model.fit(train)
        pred = model.predict(Xs_type[[i]])[0]
        flagged += int(pred == -1)
    return flagged


# ---------------------------------------------------------------- Section 2
def _ocsvm_loo_normal_scores(X_normal, nu):
    """Anomaly score (higher = more anomalous) for each normal identity,
    via leave-one-out: trained on the other n-1, scored on the one held out."""
    n = len(X_normal)
    scores = np.zeros(n)
    for i in range(n):
        train = np.delete(X_normal, i, axis=0)
        model = OneClassSVM(kernel="rbf", nu=nu, gamma="scale")
        model.fit(train)
        scores[i] = -model.decision_function(X_normal[[i]])[0]
    return scores


def _ocsvm_query_scores(X_normal, X_query, nu):
    model = OneClassSVM(kernel="rbf", nu=nu, gamma="scale")
    model.fit(X_normal)
    return -model.decision_function(X_query)


def _iforest_loo_normal_scores(X_normal, seed=0):
    n = len(X_normal)
    scores = np.zeros(n)
    for i in range(n):
        train = np.delete(X_normal, i, axis=0)
        model = IsolationForest(n_estimators=200, contamination="auto", random_state=seed)
        model.fit(train)
        scores[i] = -model.decision_function(X_normal[[i]])[0]
    return scores


def _iforest_query_scores(X_normal, X_query, seed=0):
    model = IsolationForest(n_estimators=200, contamination="auto", random_state=seed)
    model.fit(X_normal)
    return -model.decision_function(X_query)


def _lof_loo_normal_scores(X_normal, n_neighbors):
    n = len(X_normal)
    scores = np.zeros(n)
    for i in range(n):
        train = np.delete(X_normal, i, axis=0)
        k = min(n_neighbors, len(train) - 1)
        if k < 1:
            scores[i] = 0.0
            continue
        model = LocalOutlierFactor(n_neighbors=k, novelty=True)
        model.fit(train)
        scores[i] = -model.decision_function(X_normal[[i]])[0]
    return scores


def _lof_query_scores(X_normal, X_query, n_neighbors):
    k = min(n_neighbors, len(X_normal) - 1)
    model = LocalOutlierFactor(n_neighbors=k, novelty=True)
    model.fit(X_normal)
    return -model.decision_function(X_query)


def _grid_search_nu(X_normal, X_compromised_combined):
    """Pick the nu (from NU_GRID) that maximizes LOO-CV AUC -- i.e. best
    separates held-out normal identities from compromised ones -- rather
    than a fixed, unvalidated guess. Picked on the same small sample used
    for everything else here (no separate validation set exists yet at
    this population size); flagged honestly as a limitation, not as a
    fully independent tuning procedure."""
    if len(X_compromised_combined) == 0:
        return 0.2, None
    best_nu, best_auc = 0.2, -1
    y = np.r_[np.zeros(len(X_normal)), np.ones(len(X_compromised_combined))]
    for nu in NU_GRID:
        normal_scores = _ocsvm_loo_normal_scores(X_normal, nu)
        comp_scores = _ocsvm_query_scores(X_normal, X_compromised_combined, nu)
        s = np.r_[normal_scores, comp_scores]
        a = roc_auc_score(y, s)
        if a > best_auc:
            best_auc, best_nu = a, nu
    return best_nu, best_auc


def model_comparison(rows, X, by_type):
    results = []
    for t in NORMAL_TYPES:
        normal_idx = by_type.get(t, [])
        if len(normal_idx) < 3:
            continue
        scaler = StandardScaler().fit(X[normal_idx])
        Xn = scaler.transform(X[normal_idx])

        axis_idx = {}
        for axis, pattern in AXES.items():
            idx = by_type.get(pattern.format(t=t), [])
            if idx:
                axis_idx[axis] = idx
        if not axis_idx:
            continue
        axis_X = {axis: scaler.transform(X[idx]) for axis, idx in axis_idx.items()}
        combined_X = np.vstack(list(axis_X.values()))

        best_nu, grid_auc = _grid_search_nu(Xn, combined_X)
        n_lof = max(2, len(Xn) // 3)

        model_scores = {
            "ocsvm_nu0.2_fixed": (
                lambda Xq, Xn=Xn: _ocsvm_query_scores(Xn, Xq, 0.2),
                lambda Xn=Xn: _ocsvm_loo_normal_scores(Xn, 0.2),
            ),
            f"ocsvm_nu{best_nu}_tuned": (
                lambda Xq, Xn=Xn, nu=best_nu: _ocsvm_query_scores(Xn, Xq, nu),
                lambda Xn=Xn, nu=best_nu: _ocsvm_loo_normal_scores(Xn, nu),
            ),
            "isolation_forest": (
                lambda Xq, Xn=Xn: _iforest_query_scores(Xn, Xq),
                lambda Xn=Xn: _iforest_loo_normal_scores(Xn),
            ),
            "lof_novelty": (
                lambda Xq, Xn=Xn, k=n_lof: _lof_query_scores(Xn, Xq, k),
                lambda Xn=Xn, k=n_lof: _lof_loo_normal_scores(Xn, k),
            ),
        }

        for model_name, (query_fn, loo_normal_fn) in model_scores.items():
            normal_scores = loo_normal_fn()
            row = dict(type=t, model=model_name, n_normal=len(normal_idx),
                       best_nu=best_nu if "tuned" in model_name else None)
            per_axis_scores = {}
            for axis, Xq in axis_X.items():
                comp_scores = query_fn(Xq)
                y = np.r_[np.zeros(len(normal_scores)), np.ones(len(comp_scores))]
                s = np.r_[normal_scores, comp_scores]
                row[f"auc_{axis}"] = roc_auc_score(y, s) if len(set(y)) > 1 else None
                per_axis_scores[axis] = comp_scores
            if len(per_axis_scores) > 1:
                comp_all = np.concatenate(list(per_axis_scores.values()))
                y = np.r_[np.zeros(len(normal_scores)), np.ones(len(comp_all))]
                s = np.r_[normal_scores, comp_all]
                row["auc_combined"] = roc_auc_score(y, s)
            results.append(row)
    return results


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--tracks", default="dataset/tracks_run3.csv")
    args = ap.parse_args()

    rows, X, by_type = load(args.tracks)

    print(f"=== Section 1: scaling ablation (OCSVM, nu=0.2, LOO-CV flagged/n) -- {args.tracks} ===")
    print(f"{'Type':14s} {'n':>3s} {'global-scaled':>15s} {'per-type-scaled':>17s}")
    for t, n, g, l in scaling_ablation(rows, X, by_type):
        print(f"{t:14s} {n:>3d} {g:>12d}/{n:<2d} {l:>14d}/{n:<2d}")

    print(f"\n=== Section 2: multi-model LOO-CV AUC per type per deviation axis -- {args.tracks} ===")
    results = model_comparison(rows, X, by_type)
    by_type_model = defaultdict(list)
    for r in results:
        by_type_model[r["type"]].append(r)
    for t, rs in by_type_model.items():
        print(f"\n{t}:")
        for r in rs:
            axes_str = "  ".join(
                f"AUC_{k.split('_', 1)[1]}={v:.3f}" for k, v in r.items()
                if k.startswith("auc_") and v is not None
            )
            nu_str = f" (nu={r['best_nu']})" if r["best_nu"] is not None else ""
            print(f"  {r['model']:22s}{nu_str:14s} {axes_str}")


if __name__ == "__main__":
    main()
