#!/usr/bin/env python3
"""
Light NGAP/SCTP fuzzer against the AMF, for the whiteboard's "detector vs
fuzzer/attacker" validation step. Opens its own one-to-one SCTP socket
(Python's native socket.IPPROTO_SCTP -- no scapy needed for SCTP) as a new,
independent association, separate from the real gNB's (nr_gnb) association,
so a malformed-payload failure here can't disturb the real gNB<->AMF link.

Sends a small, deliberately low-volume set of malformed payloads (empty,
random garbage, truncated real-looking NGAP header, bad length field) over
the SCTP connection, checking AMF health between each send and stopping
immediately on any sign of trouble.

Usage:
    python3 fuzz_amf.py --amf-ip 172.22.0.10 --amf-port 38412
"""
import argparse
import os
import random
import socket
import subprocess
import time

PAYLOADS = {
    "empty": b"",
    "random_garbage_20b": bytes(random.randint(0, 255) for _ in range(20)),
    "truncated_ngap_header": bytes.fromhex("0017"),  # plausible PER-encoded procedureCode prefix, cut short
    "bad_length_claim": bytes.fromhex("00") + (50000).to_bytes(2, "big") + b"\x01\x02\x03",
}


def amf_healthy(amf_ip):
    try:
        subprocess.run(["curl", "-s", "--max-time", "3", f"http://{amf_ip}:9091/metrics"],
                        stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, check=True)
        out = subprocess.run(["docker", "ps", "--filter", "name=amf", "--format", "{{.Status}}"],
                              capture_output=True, text=True).stdout
        return "Up" in out
    except subprocess.CalledProcessError:
        return False


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--amf-ip", default="172.22.0.10")
    ap.add_argument("--amf-port", type=int, default=38412)
    args = ap.parse_args()

    print(f"AMF healthy before fuzzing: {amf_healthy(args.amf_ip)}")

    for name, payload in PAYLOADS.items():
        print(f"\n--- sending payload '{name}' ({len(payload)} bytes) ---")
        try:
            sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM, socket.IPPROTO_SCTP)
            sock.settimeout(5)
            sock.connect((args.amf_ip, args.amf_port))
            print("SCTP association established")
            sock.send(payload)
            try:
                resp = sock.recv(4096)
                print(f"AMF response: {len(resp)} bytes: {resp[:64]!r}")
            except socket.timeout:
                print("no response within timeout (no reply, or association held open silently)")
            sock.close()
        except OSError as e:
            print(f"socket error: {e}")

        time.sleep(2)
        healthy = amf_healthy(args.amf_ip)
        print(f"AMF healthy after '{name}': {healthy}")
        if not healthy:
            print("STOPPING: AMF unhealthy, aborting remaining fuzz payloads")
            break

    print(f"\nFinal AMF health check: {amf_healthy(args.amf_ip)}")


if __name__ == "__main__":
    main()
