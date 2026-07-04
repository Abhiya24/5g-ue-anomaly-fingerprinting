#!/usr/bin/env python3
"""
Builds the final per-identity feature vector table ("vector table") for the
device-fingerprinting anomaly detector, aggregating labels/sessions.csv (one
row per NGAP registration) into one row per SUPI -- inter-session gap
statistics are the primary timing signal (mean/std/cv of gaps between
consecutive registrations), the same aggregation the prior
identity-attribution project validated for this exact testbed.

UPF-side features (dataset/upf_features.csv, one row per UE tunnel IP) are
joined in by matching each UPF row's first-packet time against every
identity's registration moments (ue_start / restart / ue_restart events,
each of which triggers a fresh PDU session ~8s later) via greedy global
nearest-neighbor assignment -- not a broad active-window overlap, which
breaks down once *every* device profile generates N6 traffic concurrently
(true here, unlike the single-profile-with-traffic case this script
originally handled). A SUPI that restarts gets a fresh tunnel IP each time,
so its UPF rows are summed/aggregated across all matched episodes.

role/profile/group_id/supi are ground truth for evaluation ONLY and are
dropped before the detector sees the feature matrix.

Usage:
    python3 build_dataset.py --sessions labels/sessions.csv \
        --events labels/ground_truth_events.csv \
        --upf-features dataset/upf_features.csv --out dataset/tracks.csv
"""
import argparse
import csv
import statistics
from collections import defaultdict

def load_ping_burst_windows(events_path):
    """supi -> [(burst_start, burst_end), ...] from the exact ping_burst_start
    /ping_burst_end event pairs already logged per identity. Far more
    reliable than inferring PDU-establishment timing from registration
    events: that approach (tried first) broke down under concurrent-startup
    jitter -- e.g. a camera's true PDU session start could legitimately be
    >20s after its own ue_start while a different identity's registration
    moment happened to land closer in absolute time, stealing the match."""
    open_starts = defaultdict(list)
    windows = defaultdict(list)
    for r in csv.DictReader(open(events_path)):
        if r["event"].startswith("ping_burst_start"):
            open_starts[r["supi"]].append(float(r["ts"]))
        elif r["event"].startswith("ping_burst_end") and open_starts[r["supi"]]:
            start = open_starts[r["supi"]].pop(0)
            windows[r["supi"]].append((start, float(r["ts"])))
    return windows


def overlap_seconds(a_start, a_end, b_start, b_end):
    return max(0.0, min(a_end, b_end) - max(a_start, b_start))


def match_upf_rows_to_supis(upf_rows, burst_windows, tolerance=2.0):
    """Assign each UPF row (one real burst episode, after extract_upf_features.py's
    idle-gap segmentation) to the identity whose ping_burst window it IS --
    both the start AND end times must align within `tolerance` seconds, not
    merely "overlaps" or "is contained within": with e.g. 3 cameras each
    firing ~20 bursts across a 1200s run, camera burst windows are so dense
    (collectively spanning nearly the whole run) that a short, unrelated
    window can easily fall ENTIRELY inside some camera window by pure
    chance, which both a naive any-overlap match and a containment-ratio
    match wrongly accept. Requiring both endpoints to align is what an
    unrelated, much-longer window essentially never does by chance."""
    candidates = []  # (-total_misalignment, ui, supi)
    for ui, u in enumerate(upf_rows):
        u_start, u_end = float(u["start_time"]), float(u["end_time"])
        for supi, windows in burst_windows.items():
            for w_start, w_end in windows:
                start_diff, end_diff = abs(u_start - w_start), abs(u_end - w_end)
                if start_diff <= tolerance and end_diff <= tolerance:
                    candidates.append((start_diff + end_diff, ui, supi))
    candidates.sort(key=lambda c: c[0])

    used_upf = set()
    assignment = defaultdict(list)  # supi -> [upf_row, ...]
    for overlap, ui, supi in candidates:
        if ui in used_upf:
            continue
        used_upf.add(ui)
        assignment[supi].append(upf_rows[ui])
    return assignment


def mode_or_zero(values):
    """sst/sd/5qi are constant per identity (subscriber-provisioned, not
    behavior) -- but a session whose NGAP context-setup frame got dropped
    from the capture window reports 0 (extract_sessions.py's missing-value
    sentinel), so take the most common NON-ZERO value across this identity's
    sessions rather than just the first one."""
    non_zero = [v for v in values if v != 0]
    if not non_zero:
        return 0
    return statistics.mode(non_zero)


def aggregate_upf(rows):
    if not rows:
        return dict(n_packets=0, max_gap=0.0, min_gap=0.0, mean_pkt_size=0.0)
    total_pkts = sum(int(r["n_packets"]) for r in rows)
    weighted_size = sum(int(r["n_packets"]) * float(r["mean_pkt_size"]) for r in rows)
    # "Sleep time" (max_gap) needs the gap BETWEEN episodes too, not just the
    # largest gap within any single episode -- extract_upf_features.py now
    # splits traffic into one episode per real burst (see its EPISODE_GAP_S
    # comment), so a non-restarting device's true inter-burst idle time only
    # shows up as the gap between consecutive episodes' end/start times.
    sorted_rows = sorted(rows, key=lambda r: float(r["start_time"]))
    intra_max_gaps = [float(r["max_gap"]) for r in sorted_rows]
    inter_episode_gaps = [
        float(sorted_rows[i + 1]["start_time"]) - float(sorted_rows[i]["end_time"])
        for i in range(len(sorted_rows) - 1)
    ]
    overall_max_gap = max(intra_max_gaps + inter_episode_gaps)
    return dict(
        n_packets=total_pkts,
        max_gap=overall_max_gap,
        min_gap=min(float(r["min_gap"]) for r in rows),
        mean_pkt_size=(weighted_size / total_pkts) if total_pkts else 0.0,
    )


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--sessions", default="labels/sessions.csv")
    ap.add_argument("--events", default="labels/ground_truth_events.csv")
    ap.add_argument("--upf-features", default="dataset/upf_features.csv")
    ap.add_argument("--out", default="dataset/tracks.csv")
    args = ap.parse_args()

    sessions = list(csv.DictReader(open(args.sessions)))
    by_supi = defaultdict(list)
    for s in sessions:
        by_supi[s["supi"]].append(s)

    burst_windows = load_ping_burst_windows(args.events)
    upf_rows = list(csv.DictReader(open(args.upf_features))) if args.upf_features else []
    upf_by_supi = match_upf_rows_to_supis(upf_rows, burst_windows)
    print(f"Matched {sum(len(v) for v in upf_by_supi.values())}/{len(upf_rows)} UPF rows to {len(upf_by_supi)} identities")

    out_rows = []
    for supi, sess in by_supi.items():
        sess.sort(key=lambda r: float(r["start_time"]))
        starts = [float(r["start_time"]) for r in sess]
        gaps = [starts[i + 1] - starts[i] for i in range(len(starts) - 1)]
        mean_gap = statistics.mean(gaps) if gaps else 0.0
        std_gap = statistics.stdev(gaps) if len(gaps) > 1 else 0.0
        cv_gap = (std_gap / mean_gap) if mean_gap > 0 else 0.0
        total_span = starts[-1] - starts[0] if len(starts) > 1 else 0.0

        durations = [float(r["duration"]) for r in sess]
        n_messages = [int(r["n_messages"]) for r in sess]
        upf_agg = aggregate_upf(upf_by_supi.get(supi, []))

        out_rows.append(dict(
            supi=supi,
            role=sess[0]["role"],
            profile=sess[0]["profile"],
            group_id=sess[0]["group_id"],
            n_sessions=len(sess),
            mean_gap=mean_gap,
            std_gap=std_gap,
            cv_gap=cv_gap,
            total_span=total_span,
            mean_duration=statistics.mean(durations),
            mean_n_messages=statistics.mean(n_messages),
            has_sec_mode_cmd=int(all(r["has_sec_mode_cmd"] == "1" for r in sess)),
            mean_n_pdu_sessions=statistics.mean(int(r["n_pdu_sessions"]) for r in sess),
            sst_value=mode_or_zero([int(r["sst_value"]) for r in sess]),
            sd_value=mode_or_zero([int(r["sd_value"]) for r in sess]),
            five_qi=mode_or_zero([int(r["five_qi"]) for r in sess]),
            upf_n_packets=upf_agg["n_packets"],
            upf_max_gap=upf_agg["max_gap"],
            upf_min_gap=upf_agg["min_gap"],
            upf_mean_pkt_size=upf_agg["mean_pkt_size"],
        ))

    out_rows.sort(key=lambda r: r["supi"])
    with open(args.out, "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(out_rows[0].keys()))
        w.writeheader()
        w.writerows(out_rows)

    print(f"Wrote {len(out_rows)} identity tracks -> {args.out}")


if __name__ == "__main__":
    main()
