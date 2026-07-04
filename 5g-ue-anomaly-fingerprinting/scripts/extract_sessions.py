#!/usr/bin/env python3
"""
Extracts one row per NGAP UE context (keyed by RAN-UE-NGAP-ID, present on
every NGAP frame for that context from the very first Initial UE Message)
from the N2/N3 pcap, recovers ground truth (SUPI/role/profile/group_id) from
the SUCI MSIN on the bootstrap Registration Request (every registration here
is Initial Registration with protection-scheme=NULL, so the SUPI is in clear
-- same technique validated in the prior 5g-identity-attribution project),
and pulls out the per-context AMF/SMF-visible fields the whiteboard's feature
list asks for: security-mode procedure presence (AMF sec mode), distinct DNN
+ distinct PDU-session-id count (SMF "which slice"/sessions), distinct SST
(slice), and -- added once slice (sst/sd) and QoS (5QI) became real,
subscriber-provisioned-and-varying signals in this testbed rather than
constant-across-every-identity values (REPORT.md Section 20) -- the actual
SST/SD value and the 5QI assigned to the PDU session's default QoS flow.

Ground-truth columns (supi/role/profile/group_id) are for labeling/evaluation
only and are never fed to the detector as input features.

Usage:
    python3 extract_sessions.py --pcap pcaps/run1/n2_n3_*.pcap --out labels/sessions.csv
"""
import argparse
import csv
import glob
import subprocess
from collections import defaultdict

FIELDS = [
    "frame.time_epoch",
    "ngap.RAN_UE_NGAP_ID",
    "ngap.AMF_UE_NGAP_ID",
    "ngap.procedureCode",
    "nas_5gs.mm.message_type",
    "nas_5gs.mm.suci.msin",
    "ngap.pDUSessionID",
    "ngap.sST",
    "ngap.sD",
    "ngap.fiveQI",
]
SEP = "|"

# nas_5gs.mm.message_type code for Security Mode Command (3GPP TS 24.501 Table 9.7.1)
SEC_MODE_COMMAND = "0x5d"
# NGAP id-PDUSessionResourceSetup procedure code (3GPP TS 38.413). PDU session
# establishment is NAS-SM content nested inside this NGAP procedure's transfer
# IE, which tshark 3.6.2 doesn't recurse into as nas_5gs fields by default --
# but ngap.pDUSessionID/ngap.sST ARE exposed directly on these frames, which
# is enough to count sessions and read the slice without needing decode-as.
PDU_SESSION_RESOURCE_SETUP = "29"


def run_tshark(pcap):
    cmd = ["tshark", "-r", pcap, "-Y", "ngap", "-T", "fields", "-E", "header=n", "-E", f"separator={SEP}"]
    for f in FIELDS:
        cmd += ["-e", f]
    proc = subprocess.run(cmd, capture_output=True, text=True, check=True)
    return proc.stdout.splitlines()


def first_value(field):
    return field.split(",")[0] if field else ""


def parse_rows(lines):
    rows = []
    for line in lines:
        parts = line.split(SEP)
        if len(parts) != len(FIELDS):
            continue
        vals = [first_value(p) for p in parts]
        time_s, ran_id, amf_id, proc_code, mm_type, msin, pdu_id, sst, sd, five_qi = vals
        if not ran_id:
            continue
        rows.append(dict(time=float(time_s), ran_id=ran_id, amf_id=amf_id, proc_code=proc_code,
                          mm_type=mm_type, msin=msin, pdu_id=pdu_id, sst=sst, sd=sd, five_qi=five_qi))
    return rows


def load_identities(path):
    with open(path) as f:
        return {r["supi"]: r for r in csv.DictReader(f)}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--pcap", required=True, help="glob pattern for N2/N3 pcap(s)")
    ap.add_argument("--identities-csv", default="labels/identities.csv")
    ap.add_argument("--mcc", default="001")
    ap.add_argument("--mnc", default="01")
    ap.add_argument("--out", default="labels/sessions.csv")
    args = ap.parse_args()

    identities = load_identities(args.identities_csv)

    all_rows = []
    for pcap_path in sorted(glob.glob(args.pcap)):
        all_rows.extend(parse_rows(run_tshark(pcap_path)))

    sessions = defaultdict(list)
    for r in all_rows:
        sessions[r["ran_id"]].append(r)

    out_rows = []
    unmatched = 0
    for ran_id, msgs in sessions.items():
        msgs.sort(key=lambda r: r["time"])
        msin = next((m["msin"] for m in msgs if m["msin"]), None)
        if not msin:
            unmatched += 1
            continue
        supi = f"{args.mcc}{args.mnc}{msin}"
        identity = identities.get(supi)
        if identity is None:
            unmatched += 1
            continue

        start, end = msgs[0]["time"], msgs[-1]["time"]
        gaps = [msgs[i + 1]["time"] - msgs[i]["time"] for i in range(len(msgs) - 1)]
        mm_types = [m["mm_type"] for m in msgs if m["mm_type"]]
        ssts = {m["sst"] for m in msgs if m["sst"]}
        sds = {m["sd"] for m in msgs if m["sd"]}
        five_qis = [m["five_qi"] for m in msgs if m["five_qi"]]
        pdu_ids = {m["pdu_id"] for m in msgs if m["pdu_id"] and m["proc_code"] == PDU_SESSION_RESOURCE_SETUP}

        # sst/sd are OCTET STRING IEs -- tshark prints them as hex ("01",
        # "000002"); decoded to the actual slice values they represent.
        # sst/sd/5qi are constant per identity (subscriber-provisioned, not
        # behavior), so any one observed value is the identity's value.
        sst_value = int(next(iter(ssts)), 16) if ssts else 0
        sd_value = int(next(iter(sds)), 16) if sds else 0
        five_qi = int(five_qis[0]) if five_qis else 0

        out_rows.append(dict(
            session_id=ran_id,
            supi=supi,
            role=identity["role"],
            profile=identity["profile"],
            group_id=identity["group_id"],
            start_time=start,
            end_time=end,
            duration=end - start,
            n_messages=len(msgs),
            mean_gap=(sum(gaps) / len(gaps)) if gaps else 0.0,
            max_gap=max(gaps) if gaps else 0.0,
            has_sec_mode_cmd=int(SEC_MODE_COMMAND in mm_types),
            n_pdu_sessions=len(pdu_ids),
            n_distinct_sst=len(ssts),
            sst_value=sst_value,
            sd_value=sd_value,
            five_qi=five_qi,
        ))

    out_rows.sort(key=lambda r: r["start_time"])
    if out_rows:
        with open(args.out, "w", newline="") as f:
            w = csv.DictWriter(f, fieldnames=list(out_rows[0].keys()))
            w.writeheader()
            w.writerows(out_rows)

    print(f"Wrote {len(out_rows)} sessions -> {args.out}")
    print(f"{unmatched} NGAP UE contexts had no recoverable SUCI MSIN or unmatched SUPI (skipped)")


if __name__ == "__main__":
    main()
