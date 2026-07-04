#!/usr/bin/env python3
"""
Argus flow-level feature extraction, scoped to the N6 pcap only.

N2 (NGAP/SCTP) and N3 (GTP-U) multiplex ALL UEs' traffic over one SCTP
association / one outer GTP-U tunnel between gNB and AMF/UPF respectively --
same constraint documented in the prior 5g-identity-attribution project --
so a 5-tuple flow model there only ever produces one aggregate flow
regardless of which UE generated the traffic, and is not useful per-UE.

N6 is different: it's *inside* the upf container, captured on ogstun/ogstun2
*after* GTP-U decapsulation, where each UE's traffic appears as ordinary IP
packets with that UE's own PDU session tunnel IP (192.168.128.x /
192.168.101.x) as one endpoint. A 5-tuple/flow model is genuinely meaningful
here, which is why this script only runs argus against the N6 pcap.

Usage:
    python3 extract_argus_flows.py --pcap pcaps/run1/n6_*.pcap --out dataset/argus_flows.csv
"""
import argparse
import csv
import glob
import os
import subprocess
import uuid

RA_FIELDS = "stime,ltime,dur,proto,saddr,sport,daddr,dport,pkts,bytes,sbytes,dbytes,sintpkt,dintpkt"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--pcap", required=True, help="glob pattern for N6 pcap(s)")
    ap.add_argument("--out", default="dataset/argus_flows.csv")
    args = ap.parse_args()

    pcaps = sorted(glob.glob(args.pcap))
    if not pcaps:
        raise SystemExit(f"no pcaps matched {args.pcap}")

    os.makedirs(os.path.dirname(args.out) or ".", exist_ok=True)

    # Plain path, not tempfile.NamedTemporaryFile: that keeps the file open
    # in this process while argus -w writes to the same path, corrupting it
    # (ra then segfaults reading the malformed file).
    argus_path = f"/tmp/argus_flows_{uuid.uuid4().hex}.argus"
    try:
        cmd = ["argus", "-w", argus_path]
        for p in pcaps:
            cmd += ["-r", p]
        subprocess.run(cmd, check=True)

        ra_cmd = ["ra", "-r", argus_path, "-c", ",", "-n", "-s", RA_FIELDS]
        # argus 3.0.8.2 (2015) segfaults partway through `ra` on some flow
        # patterns in this capture (reproducible but data-dependent -- not
        # consistently the same record). It streams valid CSV before
        # crashing, so don't use check=True: take whatever it printed.
        proc = subprocess.run(ra_cmd, capture_output=True, text=True)
        if proc.returncode != 0:
            print(f"WARNING: ra exited {proc.returncode} (likely segfault); "
                  f"using {len(proc.stdout.splitlines())} lines it printed before crashing")
    finally:
        if os.path.exists(argus_path):
            os.remove(argus_path)

    header = RA_FIELDS.split(",")
    rows = [line.split(",") for line in proc.stdout.splitlines() if line.strip()]
    rows = [r for r in rows if len(r) == len(header)]  # drop any truncated final line from a mid-write crash
    with open(args.out, "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(header)
        for r in rows:
            w.writerow(r)

    print(f"Wrote {len(rows)} flow records -> {args.out}")


if __name__ == "__main__":
    main()
