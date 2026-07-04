#!/usr/bin/env python3
"""
Generates the labeled identity population for the UE anomaly-fingerprinting
dataset and provisions them into the shared Open5GS Mongo subscriber store.
Also builds the two UE mount dirs ("single" = one internet PDU session,
"dual" = internet + ims sessions) used by behavior_profiles.PROFILES, as
copies of the live testbed's ueransim/ dir with only the `sessions:` block
patched -- everything else (gNB IP, slice sst=1, algorithms) is left as the
real deployment's defaults.

Usage:
    python3 provision.py --benign-normal 8 --benign-dual 4 \
        --signaling-storm 3 --dual-churn 3 --burst-flood 3 \
        --base-ueransim-dir ~/5g_lab/docker_open5gs/ueransim \
        --dbctl-container amf --mongo-ip 172.22.0.2
"""
import argparse
import csv
import ipaddress
import os
import random
import secrets
import shutil

from behavior_profiles import PROFILES

DUAL_SESSIONS_BLOCK = """sessions:
  - type: 'IPv4'
    apn: 'internet'
    slice:
      sst: 1
  - type: 'IPv4'
    apn: 'ims'
    slice:
      sst: 1
"""

IOT_SESSIONS_BLOCK = """sessions:
  - type: 'IPv4'
    apn: 'internet'
    slice:
      sst: 1
      sd: 0x000002
"""

# Per-device-type slice (NSSAI sd) + QoS (5QI/qos.index) assignment -- the
# two features added on top of the original 8 (REPORT.md Section 20). sd is
# None for the default/mobile-broadband slice (matches the network's
# pre-existing single-slice sst:1-no-sd entry, kept in amf.yaml/nssf.yaml for
# backward compatibility with every type below that doesn't set one) and
# "000002" for the constrained-IoT slice added alongside it. Both slices
# route through the same NRF/SMF/UPF -- this testbed doesn't need a second
# SMF instance the way custom_deployments/slicing does, since the point is
# giving the detector a real, non-constant-across-types NSSAI signal, not
# actually isolating traffic. QoS index mirrors real 3GPP 5QI semantics
# (1-4 GBR conversational/real-time, 5-9 non-GBR) loosely matched to each
# archetype's actual traffic character.
SLICE_QOS = {
    "phone":              dict(sd=None,     qos_index=9),
    "sensor":             dict(sd="000002", qos_index=9),
    "camera":             dict(sd=None,     qos_index=6),
    "smart_meter":        dict(sd="000002", qos_index=9),
    "ar_vr_headset":      dict(sd=None,     qos_index=1),
    "connected_car":      dict(sd=None,     qos_index=3),
    "industrial_iot_plc": dict(sd="000002", qos_index=5),
    "drone":              dict(sd=None,     qos_index=2),
    "smart_lock":         dict(sd="000002", qos_index=9),
    "voice_assistant":    dict(sd="000002", qos_index=7),
    "asset_tracker":      dict(sd="000002", qos_index=9),
    "fwa_cpe_router":     dict(sd=None,     qos_index=9),
}


def base_type_of(profile_name):
    """Strips the _compromised[/_volume|_adaptive] suffix so the compromised
    variants of a type share its parent's slice+QoS -- it's the same device,
    still on its subscriber-provisioned slice, regardless of behavior."""
    return profile_name.split("_compromised")[0]


def build_insert_cmd(row, container, db_uri):
    """A custom mongosh insertOne, run directly (bypassing open5gs-dbctl's
    `add`/`add_ue_with_slice` stock commands) so qos.index and sd can both
    be set per-identity in one shot. Schema copied field-for-field from
    `docker exec amf cat /open5gs/misc/db/open5gs-dbctl`'s own add/
    add_ue_with_slice handlers -- when sd is empty this produces the exact
    same document shape as stock `add` (no "sd" key at all in the slice
    object), so every type not assigned a second slice is byte-for-byte
    unaffected by this change."""
    sd_line = f'"sd": "{row["sd"]}",\n                    ' if row["sd"] else ""
    js = f"""db.subscribers.insertOne(
            {{
                "_id": new ObjectId(),
                "schema_version": NumberInt(1),
                "imsi": "{row['supi']}",
                "msisdn": [],
                "imeisv": [],
                "mme_host": [],
                "mm_realm": [],
                "purge_flag": [],
                "slice":[
                {{
                    "sst": NumberInt(1),
                    {sd_line}"default_indicator": true,
                    "session": [
                    {{
                        "name" : "internet",
                        "type" : NumberInt(3),
                        "qos" :
                        {{ "index": NumberInt({row['qos_index']}),
                            "arp":
                            {{
                                "priority_level" : NumberInt(8),
                                "pre_emption_capability": NumberInt(1),
                                "pre_emption_vulnerability": NumberInt(2)
                            }}
                        }},
                        "ambr":
                        {{
                            "downlink": {{ "value": NumberInt(1000000000), "unit": NumberInt(0) }},
                            "uplink": {{ "value": NumberInt(1000000000), "unit": NumberInt(0) }}
                        }},
                        "pcc_rule": [],
                        "_id": new ObjectId(),
                    }}],
                    "_id": new ObjectId(),
                }}],
                "security":
                {{
                    "k" : "{row['key']}",
                    "op" : null,
                    "opc" : "{row['opc']}",
                    "amf" : "8000",
                }},
                "ambr" :
                {{
                    "downlink" : {{ "value": NumberInt(1000000000), "unit": NumberInt(0) }},
                    "uplink" : {{ "value": NumberInt(1000000000), "unit": NumberInt(0) }}
                }},
                "access_restriction_data": 32,
                "network_access_mode": 0,
                "subscriber_status": 0,
                "operator_determined_barring": 0,
                "subscribed_rau_tau_timer": 12,
                "__v": 0
            }}
            );"""
    return f"docker exec {container} mongosh --eval '{js}' {db_uri}"


def rand_hex(n):
    return secrets.token_hex(n).upper()


def gen_imsi(mcc, mnc, seq):
    return f"{mcc}{mnc}{seq:010d}"


def gen_imei():
    return "".join(str(random.randint(0, 9)) for _ in range(15))


def gen_imeisv():
    return "".join(str(random.randint(0, 9)) for _ in range(16))


def build_mount_dirs(base_dir, work_dir):
    single_dir = os.path.join(work_dir, "mountdirs", "single")
    dual_dir = os.path.join(work_dir, "mountdirs", "dual")
    iot_dir = os.path.join(work_dir, "mountdirs", "single_iot")
    for d in (single_dir, dual_dir, iot_dir):
        if os.path.exists(d):
            shutil.rmtree(d)
        shutil.copytree(base_dir, d)
        # The shared lab template ships opType: 'OP' (UE derives OPc from a
        # raw OP value), but open5gs-dbctl's `add` command stores whatever
        # we pass it directly as `opc` (network uses it as-is, no
        # derivation). That asymmetry makes every Milenage computation
        # diverge and surfaces as a permanent "SQN out of range" /
        # "Re-synch MAC failed" auth failure -- confirmed by comparing
        # against the lab's own working nr_ue subscriber, which stores its
        # key under `op` (matching its own opType: 'OP'). Force OPC here so
        # it matches how we provision subscribers.
        yaml_path = os.path.join(d, "ueransim-ue.yaml")
        with open(yaml_path) as f:
            content = f.read()
        content = content.replace("opType: 'OP'", "opType: 'OPC'")
        with open(yaml_path, "w") as f:
            f.write(content)

    dual_yaml = os.path.join(dual_dir, "ueransim-ue.yaml")
    with open(dual_yaml) as f:
        content = f.read()
    start = content.index("sessions:")
    end = content.index("# Configured NSSAI")
    content = content[:start] + DUAL_SESSIONS_BLOCK + "\n" + content[end:]
    with open(dual_yaml, "w") as f:
        f.write(content)

    # IoT-slice variant: same single internet session, but requesting the
    # sd:000002 slice in all three NSSAI-bearing blocks (session, configured,
    # default) -- matching the sd:000002/sst:1 entry added to amf.yaml's and
    # nssf.yaml's plmn_support/nsi lists alongside the original bare sst:1
    # entry (kept untouched for every type that doesn't use this dir).
    iot_yaml = os.path.join(iot_dir, "ueransim-ue.yaml")
    with open(iot_yaml) as f:
        content = f.read()
    start = content.index("sessions:")
    end = content.index("# Configured NSSAI")
    content = content[:start] + IOT_SESSIONS_BLOCK + "\n" + content[end:]
    content = content.replace(
        "configured-nssai:\n  - sst: 1\n",
        "configured-nssai:\n  - sst: 1\n    sd: 0x000002\n",
    )
    content = content.replace(
        "default-nssai:\n  - sst: 1\n",
        "default-nssai:\n  - sst: 1\n    sd: 0x000002\n",
    )
    with open(iot_yaml, "w") as f:
        f.write(content)

    return single_dir, dual_dir, iot_dir


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--phone", type=int, default=3)
    ap.add_argument("--sensor", type=int, default=3)
    ap.add_argument("--camera", type=int, default=3)
    ap.add_argument("--smart-meter", type=int, default=3)
    ap.add_argument("--sensor-compromised", type=int, default=2)
    ap.add_argument("--phone-compromised", type=int, default=0)
    ap.add_argument("--camera-compromised", type=int, default=0)
    ap.add_argument("--smart-meter-compromised", type=int, default=0)
    ap.add_argument("--phone-compromised-volume", type=int, default=0)
    ap.add_argument("--sensor-compromised-volume", type=int, default=0)
    ap.add_argument("--camera-compromised-volume", type=int, default=0)
    ap.add_argument("--smart-meter-compromised-volume", type=int, default=0)
    ap.add_argument("--phone-compromised-adaptive", type=int, default=0)
    ap.add_argument("--sensor-compromised-adaptive", type=int, default=0)
    ap.add_argument("--camera-compromised-adaptive", type=int, default=0)
    ap.add_argument("--smart-meter-compromised-adaptive", type=int, default=0)
    ap.add_argument("--ar-vr-headset", type=int, default=0)
    ap.add_argument("--connected-car", type=int, default=0)
    ap.add_argument("--industrial-iot-plc", type=int, default=0)
    ap.add_argument("--drone", type=int, default=0)
    ap.add_argument("--ar-vr-headset-compromised", type=int, default=0)
    ap.add_argument("--connected-car-compromised", type=int, default=0)
    ap.add_argument("--industrial-iot-plc-compromised", type=int, default=0)
    ap.add_argument("--drone-compromised", type=int, default=0)
    ap.add_argument("--ar-vr-headset-compromised-volume", type=int, default=0)
    ap.add_argument("--connected-car-compromised-volume", type=int, default=0)
    ap.add_argument("--industrial-iot-plc-compromised-volume", type=int, default=0)
    ap.add_argument("--drone-compromised-volume", type=int, default=0)
    ap.add_argument("--smart-lock", type=int, default=0)
    ap.add_argument("--voice-assistant", type=int, default=0)
    ap.add_argument("--asset-tracker", type=int, default=0)
    ap.add_argument("--fwa-cpe-router", type=int, default=0)
    ap.add_argument("--smart-lock-compromised", type=int, default=0)
    ap.add_argument("--voice-assistant-compromised", type=int, default=0)
    ap.add_argument("--asset-tracker-compromised", type=int, default=0)
    ap.add_argument("--fwa-cpe-router-compromised", type=int, default=0)
    ap.add_argument("--smart-lock-compromised-volume", type=int, default=0)
    ap.add_argument("--voice-assistant-compromised-volume", type=int, default=0)
    ap.add_argument("--asset-tracker-compromised-volume", type=int, default=0)
    ap.add_argument("--fwa-cpe-router-compromised-volume", type=int, default=0)
    ap.add_argument("--mcc", default="001")
    ap.add_argument("--mnc", default="01")
    # docker_open5gs_default is a fixed /24 (172.22.0.0/24, gateway .1, usable
    # .2-.254) -- the old default of .150 silently overflowed past .254 (then
    # into the unrelated 172.22.1.x subnet) for any population above ~104
    # identities, with every UE past that point failing `docker run` with
    # "invalid endpoint settings" inside a background thread whose exception
    # never surfaced to the main thread (run10, 136 identities, lost the 4
    # device types provisioned last in main()'s `counts` dict -- REPORT.md
    # Section 20). All core NFs sit at .2-.39 (checked via `docker network
    # inspect docker_open5gs_default`), so .50 leaves headroom on both ends.
    ap.add_argument("--ip-start", default="172.22.0.50")
    ap.add_argument("--reserved-ips", default="172.22.0.23,172.22.0.24")
    # IMSI seq and group_id suffix both default to starting fresh each run --
    # a second batch run to grow an existing run's normal-device pool (e.g.
    # to widen a conformal-prediction calibration set) must override both, or
    # its identities silently collide with the earlier run's SUPIs/group_ids.
    ap.add_argument("--seq-start", type=int, default=1)
    ap.add_argument("--group-suffix", default="",
                     help="appended to every group_id, e.g. '_b2' for a second batch")
    ap.add_argument("--dbctl-container", default="amf")
    ap.add_argument("--mongo-ip", default="172.22.0.2")
    ap.add_argument("--base-ueransim-dir", required=True)
    ap.add_argument("--work-dir", default=os.path.expanduser("~/5g-ue-anomaly-fingerprinting"))
    args = ap.parse_args()

    os.makedirs(os.path.join(args.work_dir, "labels"), exist_ok=True)

    single_dir, dual_dir, iot_dir = build_mount_dirs(os.path.expanduser(args.base_ueransim_dir), args.work_dir)
    print(f"Built mount dirs: {single_dir} {dual_dir} {iot_dir}")

    reserved = set(args.reserved_ips.split(","))
    ip_cursor = ipaddress.IPv4Address(args.ip_start)

    def next_ip():
        nonlocal ip_cursor
        while True:
            ip = str(ip_cursor)
            ip_cursor += 1
            if ip not in reserved:
                return ip

    counts = {
        "phone": args.phone,
        "sensor": args.sensor,
        "camera": args.camera,
        "smart_meter": args.smart_meter,
        "sensor_compromised": args.sensor_compromised,
        "phone_compromised": args.phone_compromised,
        "camera_compromised": args.camera_compromised,
        "smart_meter_compromised": args.smart_meter_compromised,
        "phone_compromised_volume": args.phone_compromised_volume,
        "sensor_compromised_volume": args.sensor_compromised_volume,
        "camera_compromised_volume": args.camera_compromised_volume,
        "smart_meter_compromised_volume": args.smart_meter_compromised_volume,
        "phone_compromised_adaptive": args.phone_compromised_adaptive,
        "sensor_compromised_adaptive": args.sensor_compromised_adaptive,
        "camera_compromised_adaptive": args.camera_compromised_adaptive,
        "smart_meter_compromised_adaptive": args.smart_meter_compromised_adaptive,
        "ar_vr_headset": args.ar_vr_headset,
        "connected_car": args.connected_car,
        "industrial_iot_plc": args.industrial_iot_plc,
        "drone": args.drone,
        "ar_vr_headset_compromised": args.ar_vr_headset_compromised,
        "connected_car_compromised": args.connected_car_compromised,
        "industrial_iot_plc_compromised": args.industrial_iot_plc_compromised,
        "drone_compromised": args.drone_compromised,
        "ar_vr_headset_compromised_volume": args.ar_vr_headset_compromised_volume,
        "connected_car_compromised_volume": args.connected_car_compromised_volume,
        "industrial_iot_plc_compromised_volume": args.industrial_iot_plc_compromised_volume,
        "drone_compromised_volume": args.drone_compromised_volume,
        "smart_lock": args.smart_lock,
        "voice_assistant": args.voice_assistant,
        "asset_tracker": args.asset_tracker,
        "fwa_cpe_router": args.fwa_cpe_router,
        "smart_lock_compromised": args.smart_lock_compromised,
        "voice_assistant_compromised": args.voice_assistant_compromised,
        "asset_tracker_compromised": args.asset_tracker_compromised,
        "fwa_cpe_router_compromised": args.fwa_cpe_router_compromised,
        "smart_lock_compromised_volume": args.smart_lock_compromised_volume,
        "voice_assistant_compromised_volume": args.voice_assistant_compromised_volume,
        "asset_tracker_compromised_volume": args.asset_tracker_compromised_volume,
        "fwa_cpe_router_compromised_volume": args.fwa_cpe_router_compromised_volume,
    }

    rows = []
    seq = args.seq_start
    for profile_name, n in counts.items():
        prof = PROFILES[profile_name]
        slice_qos = SLICE_QOS[base_type_of(profile_name)]
        for i in range(n):
            supi = gen_imsi(args.mcc, args.mnc, seq)
            seq += 1
            if slice_qos["sd"] is not None:
                mount = iot_dir
            else:
                mount = single_dir if prof["mount"] == "single" else dual_dir
            rows.append(dict(
                supi=supi, key=rand_hex(16), opc=rand_hex(16), imei=gen_imei(),
                imeisv=gen_imeisv(), role=prof["role"], profile=profile_name,
                group_id=f"{profile_name}_{i}{args.group_suffix}", ip=next_ip(), mount_dir=mount,
                sd=slice_qos["sd"] or "", qos_index=slice_qos["qos_index"],
            ))

    fieldnames = ["supi", "key", "opc", "imei", "imeisv", "role", "profile", "group_id", "ip", "mount_dir",
                  "sd", "qos_index"]
    identities_csv = os.path.join(args.work_dir, "labels", "identities.csv")
    with open(identities_csv, "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=fieldnames)
        w.writeheader()
        w.writerows(rows)

    lines = [
        "#!/bin/bash",
        "set -e",
    ]
    db_uri = f"mongodb://{args.mongo_ip}/open5gs"
    for r in rows:
        lines.append(f"docker exec {args.dbctl_container} /open5gs/misc/db/open5gs-dbctl --db_uri={db_uri} remove {r['supi']} >/dev/null 2>&1 || true")
        lines.append(build_insert_cmd(r, args.dbctl_container, db_uri))
    add_subs_path = os.path.join(args.work_dir, "scripts", "add_subscribers.sh")
    with open(add_subs_path, "w") as f:
        f.write("\n".join(lines) + "\n")
    os.chmod(add_subs_path, 0o755)

    print(f"Wrote {len(rows)} identities -> {identities_csv}")
    print(f"Wrote {add_subs_path}")


if __name__ == "__main__":
    main()
