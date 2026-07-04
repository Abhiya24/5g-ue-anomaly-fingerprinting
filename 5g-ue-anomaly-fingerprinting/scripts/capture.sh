#!/bin/bash
# Capture N2 (NGAP, sctp/38412) + N3 (GTP-U, udp/2152) on the host docker bridge,
# and N6 (UPF internet/ims DNN egress) inside the upf container, for a fixed duration.
#
# Usage: ./capture.sh <label> <duration_seconds>
#   label: baseline | anomalous | fuzzer  (selects pcaps/<label>/ output dir)

set -euo pipefail

LABEL="${1:?usage: capture.sh <label> <duration_seconds>}"
DURATION="${2:?usage: capture.sh <label> <duration_seconds>}"
OUTDIR="$HOME/5g-ue-anomaly-fingerprinting/pcaps/${LABEL}"
TS="$(date +%Y%m%d_%H%M%S)"
BRIDGE="br-28329ea78ff2"

mkdir -p "$OUTDIR"

echo "[*] Capturing N2+N3 on host bridge ${BRIDGE} for ${DURATION}s -> ${OUTDIR}/n2_n3_${TS}.pcap"
timeout "$DURATION" tcpdump -i "$BRIDGE" \
  '(sctp and port 38412) or (udp and port 2152)' \
  -w "${OUTDIR}/n2_n3_${TS}.pcap" &
N2N3_PID=$!

echo "[*] Capturing N6 inside upf container (ogstun+ogstun2) for ${DURATION}s -> ${OUTDIR}/n6_${TS}.pcap"
# Captured on the named tun interfaces directly (link-type RAW), not "-i any"
# (link-type LINUX_SLL2): argus 3.0.8.2 predates SLL2 support and rejects
# those pcaps with "unsupported device type 276". No exclusion on the
# gateway IP: UE->gateway traffic is still post-GTP-decap N6-side traffic,
# and this testbed's UPF has no real internet egress anyway (BaadalVM has no
# outbound internet access), so the gateway IS the only reachable N6 peer
# for ping-burst-style UE traffic generation.
docker exec upf timeout "$DURATION" tcpdump -i ogstun -w "/tmp/n6_internet_${TS}.pcap" &
N6A_PID=$!
docker exec upf timeout "$DURATION" tcpdump -i ogstun2 -w "/tmp/n6_ims_${TS}.pcap" &
N6B_PID=$!

wait "$N2N3_PID" || true
wait "$N6A_PID" || true
wait "$N6B_PID" || true

docker cp "upf:/tmp/n6_internet_${TS}.pcap" "${OUTDIR}/n6_internet_${TS}.pcap"
docker cp "upf:/tmp/n6_ims_${TS}.pcap" "${OUTDIR}/n6_ims_${TS}.pcap"
docker exec upf rm -f "/tmp/n6_internet_${TS}.pcap" "/tmp/n6_ims_${TS}.pcap"

echo "[*] Done. Files:"
ls -la "${OUTDIR}"/*"${TS}"*
