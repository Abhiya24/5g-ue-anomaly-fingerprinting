#!/usr/bin/env python3
"""
Launches one UE container per identity in labels/identities.csv and drives it
according to its behavior_profiles.PROFILES schedule for `duration` seconds.
Logs every lifecycle action to labels/ground_truth_events.csv with wall-clock
timestamps so it can be aligned to the pcaps captured concurrently by
scripts/capture.sh.
"""
import argparse
import csv
import threading
import time

import ue_docker_ctl as ctl
from behavior_profiles import PROFILES
from gt_log import log_event


UPF_GATEWAY_IP = "192.168.128.1"  # must match UE_IPV4_INTERNET's gateway in docker_open5gs's .env


def ping_burst(name, count=200, interval=0.005):
    # +60s of slack beyond the idealized count*interval duration -- +30 gave
    # fwa_cpe_router's 3000-packet burst (count*interval=30s) exactly 60.0s
    # total with zero margin, which a heavily-loaded host (e.g. many
    # concurrent high-duty-cycle identities competing for CPU) can exceed,
    # raising subprocess.TimeoutExpired (run12 batch-2: all 16 fwa_cpe_router
    # identities hit this and leaked containers -- see drive_ue's try/finally).
    timeout = count * interval + 60
    ctl.exec_in_ue(name, ["ping", "-I", "uesimtun0", "-c", str(count), "-i", str(interval), UPF_GATEWAY_IP],
                    timeout=timeout)


def drive_ue(identity, env_file, duration, log_path):
    name = ctl.start_ue(identity, identity["mount_dir"], env_file)
    log_event(log_path, time.time(), identity["supi"], identity["role"], identity["group_id"], "ue_start")
    time.sleep(8)  # let registration + PDU session establishment complete

    try:
        schedule_fn = PROFILES[identity["profile"]]["schedule_fn"]
        end = time.time() + duration
        seed = hash(identity["supi"]) & 0xFFFFFFFF
        while time.time() < end:
            for delay, action in schedule_fn(seed):
                remaining = end - time.time()
                if remaining <= 0:
                    break
                slept = min(delay, remaining)
                time.sleep(slept)
                if slept < delay:
                    continue  # window ended mid-wait; don't fire a truncated/synchronized action
                if action == "restart":
                    ctl.restart_ue(name)
                    log_event(log_path, time.time(), identity["supi"], identity["role"], identity["group_id"], "restart")
                elif action == "abrupt_restart":
                    ctl.abrupt_stop(name)
                    log_event(log_path, time.time(), identity["supi"], identity["role"], identity["group_id"], "abrupt_stop")
                    name = ctl.start_ue(identity, identity["mount_dir"], env_file)
                    log_event(log_path, time.time(), identity["supi"], identity["role"], identity["group_id"], "ue_restart")
                    time.sleep(6)
                elif isinstance(action, tuple) and action[0] == "ping_burst":
                    _, count, interval = action
                    log_event(log_path, time.time(), identity["supi"], identity["role"], identity["group_id"], f"ping_burst_start:{count}")
                    ping_burst(name, count=count, interval=interval)
                    log_event(log_path, time.time(), identity["supi"], identity["role"], identity["group_id"], f"ping_burst_end:{count}")
            seed += 1
    except Exception as e:
        # A container must never be leaked just because one scheduled action
        # raised (e.g. ping_burst's docker-exec timeout under heavy host
        # load) -- without this, the thread dies mid-loop and stop_ue below
        # never runs, exactly what happened to all 16 run12 fwa_cpe_router
        # identities before this fix.
        log_event(log_path, time.time(), identity["supi"], identity["role"], identity["group_id"], f"drive_error:{e}")
    finally:
        ctl.stop_ue(name)
        log_event(log_path, time.time(), identity["supi"], identity["role"], identity["group_id"], "ue_stop")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--identities-csv", default="labels/identities.csv")
    ap.add_argument("--env-file", required=True)
    ap.add_argument("--duration", type=int, default=600)
    ap.add_argument("--log", default="labels/ground_truth_events.csv")
    ap.add_argument("--profiles", default=None, help="comma-separated subset of profile names to run")
    args = ap.parse_args()

    with open(args.identities_csv) as f:
        rows = list(csv.DictReader(f))

    if args.profiles:
        wanted = set(args.profiles.split(","))
        rows = [r for r in rows if r["profile"] in wanted]

    print(f"Driving {len(rows)} identities for {args.duration}s")

    threads = []
    for r in rows:
        t = threading.Thread(target=drive_ue, args=(r, args.env_file, args.duration, args.log))
        t.start()
        threads.append(t)
        time.sleep(1.5)  # stagger startup so the gNB isn't hit with simultaneous registrations

    for t in threads:
        t.join()


if __name__ == "__main__":
    main()
