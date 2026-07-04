#!/usr/bin/env python3
"""
Per-UE UPF-side (N6) traffic features: total packets/bytes, longest idle gap
("sleep time"), and burstiness of inter-packet timing, keyed by each UE's own
PDU session tunnel IP (192.168.128.x) -- meaningful here because N6 is
captured post-GTP-decapsulation, where each UE's traffic is ordinary IP
traffic with its own source/destination address (see extract_argus_flows.py
for why this doesn't hold on N2/N3).

Built as a tshark-based alternative/complement to scripts/extract_argus_flows.py:
argus 3.0.8.2 (2015) segfaults partway through `ra` on this capture's traffic
pattern (reproducible, data-dependent, not consistently the same record --
a real instability in that old build, not a config error), so it only
covers an early slice of the capture. This script covers the full pcap.

Usage:
    python3 extract_upf_features.py --pcap "pcaps/run3/n6_internet_*.pcap" \
        --identities-csv labels/identities.csv --out dataset/upf_features.csv
"""
import argparse
import csv
import glob
import ipaddress
import subprocess
from collections import defaultdict

UE_SUBNET = ipaddress.ip_network("192.168.128.0/17")


def run_tshark(pcap):
    cmd = ["tshark", "-r", pcap, "-T", "fields", "-E", "header=n", "-E", "separator=|",
           "-e", "frame.time_epoch", "-e", "ip.src", "-e", "ip.dst", "-e", "frame.len"]
    proc = subprocess.run(cmd, capture_output=True, text=True, check=True)
    return proc.stdout.splitlines()


GATEWAY_IP = "192.168.128.1"


def ue_ip_in(addrs):
    for a in addrs:
        if a == GATEWAY_IP:
            continue
        try:
            if ipaddress.ip_address(a) in UE_SUBNET:
                return a
        except ValueError:
            continue
    return None


def _episode_row(ue_ip, pkts):
    times = [p[0] for p in pkts]
    sizes = [p[1] for p in pkts]
    gaps = [times[i + 1] - times[i] for i in range(len(times) - 1)]
    return dict(
        ue_tunnel_ip=ue_ip,
        n_packets=len(pkts),
        total_bytes=sum(sizes),
        mean_pkt_size=sum(sizes) / len(sizes),
        start_time=times[0],
        end_time=times[-1],
        span=times[-1] - times[0],
        mean_gap=(sum(gaps) / len(gaps)) if gaps else 0.0,
        max_gap=max(gaps) if gaps else 0.0,  # intra-episode "sleep" proxy
        min_gap=min(gaps) if gaps else 0.0,  # smallest inter-packet time: "bursty data" proxy
    )


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--pcap", required=True, help="glob pattern for N6 pcap(s)")
    ap.add_argument("--identities-csv", default="labels/identities.csv")
    ap.add_argument("--out", default="dataset/upf_features.csv")
    args = ap.parse_args()

    ip_to_identity = {row["ip"]: row for row in csv.DictReader(open(args.identities_csv))}
    # UE tunnel IPs (192.168.128.x) are assigned by the UPF at PDU session
    # establishment, independent of the gNB-side IP in identities.csv, so we
    # key by whatever UE-subnet address appears in each packet and report it
    # alongside ungrouped per-IP stats; SUPI attribution happens in
    # build_dataset.py by joining on session timing instead.
    per_ip = defaultdict(list)
    for pcap_path in sorted(glob.glob(args.pcap)):
        for line in run_tshark(pcap_path):
            parts = line.split("|")
            if len(parts) != 4:
                continue
            t, src, dst, length = parts
            ue_ip = ue_ip_in([src, dst])
            if not ue_ip or not t or not length:
                continue
            per_ip[ue_ip].append((float(t), int(length)))

    # Split each tunnel IP's traffic into separate episodes wherever the gap
    # between consecutive packets exceeds EPISODE_GAP_S: a non-restarting
    # device (sensor/camera/smart_meter) keeps one tunnel IP for its whole
    # life, so without this split, one IP's row would span its entire
    # multi-minute lifetime including long idle stretches between bursts --
    # which then spuriously overlaps *other* devices' frequent bursts that
    # happen to fall within that wide span when matched against ground
    # truth in build_dataset.py. Each episode here corresponds to one real
    # burst (one ping_burst event), which matches cleanly and lets
    # build_dataset.py reconstruct true cross-episode "sleep time" itself.
    EPISODE_GAP_S = 10.0
    out_rows = []
    for ue_ip, pkts in per_ip.items():
        pkts.sort(key=lambda p: p[0])
        episode = [pkts[0]]
        for prev, cur in zip(pkts, pkts[1:]):
            if cur[0] - prev[0] > EPISODE_GAP_S:
                out_rows.append(_episode_row(ue_ip, episode))
                episode = []
            episode.append(cur)
        out_rows.append(_episode_row(ue_ip, episode))

    out_rows.sort(key=lambda r: r["start_time"])
    if out_rows:
        with open(args.out, "w", newline="") as f:
            w = csv.DictWriter(f, fieldnames=list(out_rows[0].keys()))
            w.writeheader()
            w.writerows(out_rows)

    print(f"Wrote {len(out_rows)} per-UE-tunnel-IP UPF feature rows -> {args.out}")


if __name__ == "__main__":
    main()
