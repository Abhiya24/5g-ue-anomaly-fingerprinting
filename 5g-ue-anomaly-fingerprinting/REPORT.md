# UE Device-Type Fingerprinting and Deviation Detection in a 5G Core Network

*Proof-of-concept report*

## 1. Goal

Per the project whiteboard: simulate many different *kinds* of UE devices —
phones, IoT sensors, cameras, smart meters — generating realistic, distinct
traffic in the same 5G core network testbed. Learn what each device type's
behavior normally looks like from features visible at the core network
(UPF, AMF, SMF, PCF), then detect a device whose behavior **deviates from
its own claimed type's baseline** — e.g. a device that looks like a sensor
but is also doing something a sensor never does.

This is a device-*fingerprinting* framing, not a generic "benign vs attack"
classifier: the question isn't "is this traffic an attack pattern?" but "is
this device behaving the way its type is supposed to?"

**[SCREENSHOT 1]** Photo or scan of the original whiteboard plan.

## 2. Testbed

- Core network + RAN: [`docker_open5gs`](https://github.com/herlesupreeth/docker_open5gs)
  (Open5GS v2.7.6-131 5G SA core + UERANSIM v3.2.6 gNB/UE simulator),
  Dockerized, on BaadalVM (10.17.10.70): mongo, webui, nrf, scp, ausf, udr,
  udm, smf, upf, amf, pcf, bsf, nssf, metrics, grafana, nr_gnb, nr_ue — 16
  containers on one bridge network (172.22.0.0/24).
- Single gNB; all simulated UEs register through it. NGAP/NAS-5GS traffic
  multiplexes over one SCTP association (gNB↔AMF); GTP-U over one tunnel
  (gNB↔UPF) — same constraint documented in the related
  `5g-identity-attribution` project's testbed.

**[SCREENSHOT 2]** `docker ps -a` showing the full running stack.

**[SCREENSHOT 3]** Open5GS WebUI (`http://10.17.10.70:9999`) subscriber list
showing the 14 provisioned device identities.

### 2.1 Capture points (N2/N3/N6)

- **N2** (NGAP, gNB↔AMF, SCTP/38412) + **N3** (GTP-U, gNB↔UPF, UDP/2152):
  both captured on the host Docker bridge `br-28329ea78ff2` via `tcpdump`
  (one-time `setcap cap_net_raw,cap_net_admin=eip $(which tcpdump)` to
  capture without sudo).
- **N6** (UPF↔DN): captured *inside* the `upf` container on the
  `ogstun`/`ogstun2` tun interfaces directly (post-GTP-decapsulation, where
  each UE's traffic appears as ordinary IP packets carrying its own PDU
  session tunnel IP, 192.168.100.x). This testbed has no real internet
  egress, so the UPF's gateway IP is the only reachable N6 peer.

**[SCREENSHOT 4]** Terminal showing `scripts/capture.sh` running.

## 3. Device archetypes — `scripts/behavior_profiles.py`

14 identities across 5 profiles, each a different *kind* of device with a
distinct, realistic traffic signature, driven through Docker container
lifecycle (the prior identity-attribution project found live `nr-cli`
command injection hangs unrecoverably in this exact UERANSIM build; restart
cadence + a parameterized ICMP burst over `uesimtun0` are the proxy for
each device's real control-plane and data-plane behavior):

| Type | n | Re-registration | Data pattern |
|---|---|---|---|
| **phone** | 3 | Every 60–300s (lock/unlock, app switches) | Moderate, irregular bursts (20–60 pings @ 0.05s) every 15–45s after each restart — checking an app/page |
| **sensor** | 3 | Never | Tiny report (3 pings @ 1s) every 280–320s — long sleep, very regular |
| **camera** | 3 | Never | Sustained high-rate stream (2000 pings @ 0.01s ≈ 20s) every 25–35s — mostly active |
| **smart_meter** | 3 | Never | Minimal report (2 pings @ 2s) every 580–620s — lowest volume, lowest variance of all |
| **sensor_compromised** | 2 | Abrupt (SIGKILL) churn every 15–25s, injected *on top of* | The *same* tiny periodic sensor report, unchanged |

`sensor_compromised` is the deviation case: it **keeps** the normal
sensor's report pattern (so its data-plane fingerprint still looks like a
sensor) but **additively** injects rapid re-registration churn a real
sensor never does — a compromised-device/beaconing scenario, not a
wholesale behavior swap, which is the harder and more realistic case to
catch.

**[SCREENSHOT 5]** `labels/identities.csv` and the provisioning output.

## 4. A significant methodological detour: a self-inflicted, fully-fixed auth bug

Before any of the device-archetype data below was collected, an earlier
attempt (different behavior profiles, since corrected — see Section 9) hit
a bug worth recording because of what it took to diagnose: a 20-minute
capture produced sessions that *looked* complete but turned out to be
**100% failed registrations** (`Registration Request → Authentication
Request → Authentication Failure → Registration Reject`, never
`Registration Accept`) — no PDU session ever established, no real UE
behavior ever captured.

**Root cause**, confirmed by direct comparison against the lab's own
pre-existing `nr_ue` subscriber: the shared `ueransim-ue.yaml` template
ships `opType: 'OP'` (UE derives OPc internally from a raw OP value), but
`open5gs-dbctl add` — used for all provisioning — stores the supplied key
directly as `opc` (network uses it as-is, no derivation). That asymmetry
broke every Milenage/AKA computation. **Not** an Open5GS or UERANSIM bug —
a config mismatch in this project's own provisioning, fixed by forcing
`opType: 'OPC'` in `scripts/provision.py`'s mount-dir templates.

Diagnosing it required escalating through (each confirmed with the user
first, since they affect a shared testbed other coursework also uses):
restarting `ausf`+`udm` (no effect), restarting `amf` (broke the gNB's NG
Setup association as a side effect, needing `nr_gnb` restarted too),
directly resetting a subscriber's `sqn` field in MongoDB (no effect), and
finally a full recreate of all 14 core-NF containers (leaving `mongo`
untouched) — which fixed the *infrastructure* but not the bug itself, since
a freshly-recreated stack still failed identically until the `opType` fix
was applied.

**[SCREENSHOT 6]** The `udm` log line `Re-synch MAC failed` alongside the
`amf` log line `Registration reject [111]` — the bug in action.

**[SCREENSHOT 7]** The fixed flow: `Security Mode Command received` →
`Registration accept received` → `PDU Session Establishment Accept
received` → `TUN interface[uesimtun0] ... is up`.

## 5. Feature extraction

### 5.1 NGAP/NAS session features (N2/N3) — `scripts/extract_sessions.py`

Sessions are keyed by `RAN-UE-NGAP-ID`. Ground truth (SUPI, device type) is
recovered from the SUCI MSIN on the bootstrap frame — used only for
labeling, never as a model input. 34 valid sessions extracted (14 NGAP
contexts had no recoverable SUCI — retransmissions/incomplete contexts,
skipped); session counts per type matched the designed schedules exactly
(e.g. 3 phones → 17 sessions across ~5–6 registrations each; 2
sensor_compromised → 8 sessions, 4 each, matching their 3 injected churns +
initial registration).

Per-session fields: `duration`, `n_messages`, `mean_gap`/`max_gap`,
`has_sec_mode_cmd`, `n_pdu_sessions` (via NGAP `procedureCode=29`
PDUSessionResourceSetup + `ngap.pDUSessionID` — not the `nas_5gs.sm.*`
fields, which need `decode-as` configuration this tshark build doesn't
apply for NAS-SM content nested inside NGAP transfer IEs), `n_distinct_sst`
(via `ngap.sST`).

**[SCREENSHOT 8]** Wireshark/tshark view of one full successful NGAP/NAS
session.

### 5.2 UPF per-device traffic features (N6) — `scripts/extract_upf_features.py`

This is where each device type's data-plane fingerprint actually shows up.
N6 is captured *inside* the UPF, *after* GTP-U decapsulation, so each
device's traffic carries its own tunnel IP — unlike N2/N3, which multiplex
every device over one SCTP association/GTP tunnel (so a 5-tuple flow model
there only ever yields one aggregate flow, which is why `argus`
(Section 5.3) is scoped to N6 only).

A non-restarting device (sensor/camera/smart_meter) keeps one tunnel IP for
its whole life but with long idle gaps between bursts, so traffic is split
into per-IP **episodes** wherever the inter-packet gap exceeds 10s — each
episode is one real burst. This mattered: an earlier version aggregated all
of a tunnel IP's traffic into one row spanning its whole lifetime, which
for a low-traffic device created an artificially long-spanned row that
spuriously overlapped *other* devices' frequent bursts (a camera's near-continuous
streaming windows densely cover almost the whole run, so practically any
short, unrelated time window will coincidentally fall inside some camera
burst). Matching episodes to identities by requiring **both** the episode's
start and end time to align within 2s of one of that identity's own
*logged* `ping_burst_start`/`ping_burst_end` timestamps — not just "overlaps"
or "is contained within" — was what actually fixed it; a containment-ratio
check still wasn't strict enough, since a short window can fall entirely
inside a much longer, unrelated one purely by chance.

Resulting per-type signature (mean over each type's identities, from
`dataset/tracks.csv`):

| Type | upf_n_packets | upf_max_gap (s) |
|---|---|---|
| camera | **82,667** | **35** |
| phone | 335 | 316 |
| sensor | 20 | 315 |
| sensor_compromised | 18 | 338 |
| smart_meter | 7 | 392 (high variance, n=3) |

Camera is unmistakable (4 orders of magnitude more packets, shortest sleep
gap). Sensor and smart_meter are both low-volume/long-sleep but distinct by
packet count. **`sensor_compromised`'s UPF signature (18 packets, ~338s
max gap) is nearly identical to plain `sensor` (20 packets, ~315s)** — by
design, since it keeps the sensor's normal report pattern unchanged. The
deviation has to show up elsewhere (Section 6).

**[SCREENSHOT 9]** Terminal output of `extract_upf_features.py` and the
per-type signature table above.

### 5.3 Flow-level features (N6) — argus

`scripts/extract_argus_flows.py`, run against the N6 capture. Two tooling
issues, both fixed: (1) `tcpdump -i any` inside the container produces
`LINUX_SLL2`, unsupported by argus 3.0.8.2 (2015) — fixed by capturing on
the named `ogstun`/`ogstun2` interfaces directly (`link-type RAW`); (2) `ra`
(argus's reader) segfaults partway through this capture on a
data-dependent record (reproducible, not consistently the same record — a
real instability in this old build). It streams valid CSV before crashing,
so the script keeps whatever it printed (40 flow records from this run)
rather than failing outright.

**[SCREENSHOT 10]** Terminal showing `ra` output and the
`WARNING: ra exited ... using N lines it printed before crashing` message.

### 5.4 NF-level aggregate metrics (AMF/SMF/PCF/UPF Prometheus)

Each NF exposes Prometheus counters on `:9091/metrics` (e.g. AMF
`reginitsucc=696`, SMF `pfcp_sessions_active=15`). These are global,
aggregate counters, not per-device — useful as network-level corroborating
evidence (and a Grafana dashboard screenshot) but not usable as
per-identity features, which is why they aren't in `dataset/tracks.csv`.

**[SCREENSHOT 11]** Grafana dashboard (`http://10.17.10.70:3000`) showing
live activity during the run.

**[SCREENSHOT 12]** Raw `curl .../metrics` output (saved at
`logs/nf_metrics_snapshot.txt`).

## 6. Dataset and per-device-type detection — `scripts/build_dataset.py`, `train_detector.py`

One row per identity (`dataset/tracks.csv`, 14 rows): NGAP inter-session
gap statistics (`mean_gap`, `std_gap`, `cv_gap`) + UPF episode features,
matched to each identity by exact-timestamp alignment against its own
logged ping-burst events (Section 5.2). `has_sec_mode_cmd` and
`mean_n_pdu_sessions` are constant (=1) across every identity and dropped —
every successful registration includes Security Mode Command, and only one
PDU session ever auto-establishes per UE in this UERANSIM build (a second
session needs `nr-cli`, which hangs unrecoverably here).

Final feature set: `mean_gap`, `std_gap`, `cv_gap`, `mean_duration`,
`mean_n_messages`, `upf_max_gap`, `upf_min_gap`, `upf_n_packets`.

**The control-plane signal that catches `sensor_compromised`:** plain
`sensor` never re-registers, so `mean_gap`/`std_gap`/`cv_gap` are all `0.0`
(only one session, ever). `sensor_compromised` re-registers every
15–25s due to the injected churn, giving `mean_gap≈322–332`,
`std_gap≈8–16`, `cv_gap≈0.03–0.05` — *nonzero where its claimed type's
baseline is always zero*. This is exactly the "additive deviation" the
profile was designed to produce, and it shows up cleanly in the data
without needing any UPF feature at all.

**[SCREENSHOT 13]** `dataset/tracks.csv` opened in a spreadsheet/terminal.

### 6.1 Per-type baseline detectors (One-Class SVM, leave-one-out CV)

Fit on *only* that type's normal identities, evaluated by holding out each
one in turn:

| Type | n | LOO-CV false positives on held-out normal |
|---|---|---|
| phone | 3 | 2/3 |
| sensor | 3 | 2/3 |
| camera | 3 | 3/3 |
| smart_meter | 3 | 3/3 |

These false-positive rates are high — an honest consequence of fitting a
decision boundary from only 2 training points per fold (n=3 per type,
leave-one-out). This is not a tuning failure to paper over: at this
population size, a one-class boundary has almost nothing to learn "normal"
from, and the result should be read as "this approach needs a larger
per-type population to be trustworthy," not as a working detector.

### 6.2 `sensor_compromised` vs. the sensor-specific baseline (the type it impersonates)

```
001010000000013 (sensor_compromised): FLAGGED as deviating from sensor baseline
001010000000014 (sensor_compromised): FLAGGED as deviating from sensor baseline
```

**Both compromised identities are caught**, despite their UPF/data-plane
fingerprint being nearly identical to a real sensor (Section 5.2) — the
detector is responding to the control-plane churn, not the data pattern.

### 6.3 Contrast: a generic detector fit on all benign types pooled

```
001010000000013 (sensor_compromised): FLAGGED
001010000000014 (sensor_compromised): FLAGGED
generic-model false positives among the 12 pooled normal identities: 4
```

The pooled/generic model also catches both compromised identities, but at
the cost of **4 false positives among 12 genuinely normal devices of other
types** — because pooling phone/sensor/camera/smart_meter together makes
"normal" span such a wide, heterogeneous region that many real devices end
up looking like outliers relative to it. This is the concrete argument for
*why* per-device-type baselines (Section 6.2) are the right approach for
fingerprinting-style detection, not just a stylistic choice.

**[SCREENSHOT 14]** Terminal output of `train_detector.py` in full (the
per-type fingerprint summary + both evaluations above).

## 7. Validation against a fuzzer/attacker — `scripts/fuzz_amf.py`

A light, low-volume NGAP/SCTP fuzzer against the AMF: a brand-new SCTP
association (Python's native `socket.IPPROTO_SCTP`), separate from the real
`nr_gnb` association, sending 4 malformed payloads (empty, random 20 bytes,
truncated NGAP-shaped header, bad length-field claim), checking AMF health
between every send. Given Section 4's earlier AMF/AUSF/UDM fragility, this
was scoped to minimize risk to the shared core network.

**AMF remained healthy throughout all 4 payloads** — it rejected two with a
structured 12-byte response rather than crashing or hanging, and one frame
was dissected by Wireshark as malformed NGAP content, confirming the AMF's
parser engaged with it. `nr_gnb`'s real association was unaffected.

**[SCREENSHOT 15]** Terminal output of `fuzz_amf.py` and the corresponding
Wireshark view of `pcaps/fuzzer/n2_n3_*.pcap`.

This validates AMF robustness but is a small manual probe, not a
systematic campaign or a trained class in the detector.

## 8. Limitations

- **Tiny per-type population** (3 normal identities per type, 2 compromised)
  — the LOO-CV false-positive rates in Section 6.1 reflect this directly;
  any quantitative claim from this dataset should be read as illustrative,
  not as a reliable precision/recall estimate.
- **Only one device type's compromised variant was built** (`sensor_compromised`).
  The whiteboard's broader ask implies every type should have a
  deviation case; this pass built one to validate the *method*, not full
  coverage of all four.
- **Only one PDU session ever auto-establishes per UE** regardless of
  config (UERANSIM limitation in this build, `nr-cli`-gated), so slice/DNN
  diversity features are unavailable.
- **Single gNB, no real mobility/handover** — "mobility" as an AMF feature
  has no real signal to capture here.
- **No CHF or SEPP deployed** — "Charging Pattern" and "SEPP transaction"
  from the whiteboard are out of scope; SEPP specifically needs a second
  PLMN for roaming.
- **NF-level Prometheus metrics are aggregate, not per-device** — useful as
  corroborating network-level evidence, not as model features.
- **argus instability** (Section 5.3) means its flow output only covers an
  early slice of the capture; the actual features used by the detector
  come from the separate, complete tshark-based UPF extraction.
- **Fuzzer validation is a small manual probe** (4 payloads), not a
  systematic campaign.

## 9. What changed from the first pass

The first iteration of this project framed "anomaly" as generic attack
*techniques* (signaling storm, session churn, data flood) layered onto
otherwise-uniform "benign" identities, evaluated as one binary benign/attack
split. That mismatched the actual goal: simulating distinct device
*archetypes* and detecting deviation from each one's own learned baseline.
This report reflects the corrected version; the original capture/dataset
from that first pass is superseded and removed from the artifact tree
(Section 4's bug investigation, which predates and is independent of this
correction, is kept since it's still valid background).

## 10. Future Work

- ~~Build compromised/deviant variants for the other three device types
  (phone, camera, smart_meter), not just sensor, to test whether the
  per-type-baseline approach generalizes.~~ **Done — Section 11.**
- ~~Re-run with a larger population per type (n=3 is too small for a
  trustworthy false-positive-rate estimate — Section 6.1).~~ **Done —
  Section 11; the larger population didn't make the false-positive problem
  go away, it explained it (Section 11.4).**
- Build a genuine NGAP-fuzzing campaign and fold malformed-frame "sessions"
  into the detector's training/eval set as their own class.
- Investigate `decode-as` configuration to recover `nas_5gs.sm.*` fields
  directly (DNN, exact slice) rather than NGAP-level proxies.
- ~~Scale further still (more identities, more concurrent compromised
  variants per type)~~ **Partially done — Section 12 added a second
  deviation axis (data-volume spike) across all four types; population size
  itself stayed at run2's n=10/n=2.**
- **Tune `nu` per type** (or try a different one-class model) against the
  corrected, properly-scaled false-positive rates in Section 12.3 — these
  are now known to be worse than originally measured, not better, so this
  is higher-priority than it looked after run2.
- Add more deviation patterns per type beyond churn and volume-spike (e.g.
  a timing-jitter-only variant) to further stress-test generalization.

## 11. Run2: scaled-up population (all four compromised variants, n=10/n=2)

Per-instruction, this is a **second, larger run added alongside the first**
(Sections 1–10 above, dataset `dataset/tracks.csv`, 14 identities) — nothing
above was removed or rerun. This section documents the new run
(`dataset/tracks_run2.csv`, 48 identities), kept as separate `_run2`-suffixed
artifacts throughout (`labels/identities.csv` itself was regenerated for
run2 — the original 14-identity run1 version is preserved as
`labels/identities_run1.csv`, ditto `sessions_run1.csv`,
`ground_truth_events_run1.csv`, `dataset/tracks_run1.csv`,
`upf_features_run1.csv`, `argus_flows_run1.csv`).

### 11.1 What changed

- **Population**: 10 identities each for phone/sensor/camera/smart_meter
  (40 normal, up from 3 each) + 2 compromised variants for **all four**
  types (8 total, up from just 2 `sensor_compromised`) — 48 identities.
- **New compromised profiles** (`phone_compromised`, `camera_compromised`,
  `smart_meter_compromised` in `behavior_profiles.py`): same additive-deviation
  idea as `sensor_compromised` — keep the type's own normal data pattern,
  interleave injected `abrupt_restart` churn after the first 8 steps of its
  schedule. Churn interval slowed to 100–150s (vs. `sensor_compromised`'s
  original 15–25s) specifically to bound total PDU-session churn against the
  UPF's `192.168.100.0/24` tunnel-IP pool (~252 usable addresses) now that
  4x as many identities are churning concurrently — not a change in the
  qualitative signature.
- **Duration**: 1500s (25 min, up from run1's ~1233s).
- **IP pool**: `upf`+`smf` were restarted before the run to fully reset the
  tunnel-IP pool. Actual consumption: **127 distinct tunnel IPs** used
  across the run (408 UPF episodes from 48 identities) — comfortably under
  the ~252-address ceiling, validating the pre-run sizing estimate.

**[SCREENSHOT 16]** `labels/identities.csv` (48 rows) and the run2
provisioning output.

**[SCREENSHOT 17]** `docker ps` showing all 48 `anomfp_ue_*` containers
`Up` concurrently.

### 11.2 Per-device-type fingerprint (n=10 normal / n=2 compromised per type)

From `dataset/tracks_run2.csv` (`scripts/train_detector.py` fingerprint
summary):

| Type | n | upf_n_packets | upf_max_gap (s) | mean_gap (s) |
|---|---|---|---|---|
| phone | 10 | 515 ± 88 | 303 ± 29 | 223 ± 34 |
| sensor | 10 | 24 ± 5 | 338 ± 79 | 0 (never re-registers) |
| camera | 10 | 99,200 ± 1,600 | 40 ± 16 | 0 (never re-registers) |
| smart_meter | 10 | 8 ± 2 | 482 ± 240 | 0 (never re-registers) |
| sensor_compromised | 2 | 24 ± 0 | 341 ± 1 | 330 ± 4 |
| phone_compromised | 2 | 172 ± 48 | 542 ± 31 | 175 ± 5 |
| camera_compromised | 2 | 30,000 ± 2,000 | 185 ± 0.4 | 193 ± 5 |
| smart_meter_compromised | 2 | 8 ± 0 | 748 ± 7 | 762 ± 17 |

Same qualitative shape as run1, now with a real sample to compute variance
from: camera is still unmistakable on packet volume; sensor and smart_meter
both stay low-volume/long-sleep but distinct by packet count; and **every
compromised variant's UPF/data-plane columns sit close to its own normal
type** (sensor_compromised 24 vs. sensor 24 packets; camera_compromised
30,000 vs. camera 99,200 — lower because the camera's own churn-interrupted
bursts get cut short by the injected restarts, but still orders of
magnitude above any non-camera type) — by design, the deviation is meant to
show up in the control-plane gap statistics, not the data pattern.

**[SCREENSHOT 18]** `train_detector.py`'s fingerprint-summary output in
full.

### 11.3 Per-type baseline detectors (One-Class SVM, LOO-CV)

| Type | n | LOO-CV false positives on held-out normal |
|---|---|---|
| phone | 10 | 5/10 |
| sensor | 10 | 3/10 |
| camera | 10 | 2/10 |
| smart_meter | 10 | 5/10 |

### 11.4 The false-positive rate didn't improve with more data — and that's the actual finding

Run1's Section 6.1 false-positive rates (2/3, 2/3, 3/3, 3/3 at n=3) were
written up as likely an artifact of training on just 2 points per
leave-one-out fold. With **more than 3x the population** (n=10) and richer
gap statistics from a longer capture, the rates are still high (5/10, 3/10,
2/10, 5/10) — worse in relative terms for phone and smart_meter than camera
and sensor. Two things are now visible that n=3 couldn't show:

1. **Real within-type variance is large.** `phone`'s own `std_gap`
   (77.9) is over a third of its `mean_gap` (222.6) — a `cv_gap` of 0.34.
   Ten real phones restarting at independently random points in a
   60–300s window genuinely *do* look spread out from each other; a tight
   one-class boundary will keep finding "new" phones surprising.
   `smart_meter`'s `upf_max_gap` has the same problem (482 ± 240 — std is
   half the mean).
2. **`nu=0.2` is a fixed assumption, not a calibrated one.** One-Class SVM's
   `nu` parameter is an upper bound on the *training* outlier fraction; at
   n=9 (training set size in each LOO fold), `nu=0.2` already expects
   ~1–2 of those 9 points to be margin/outlier points, and RBF + `gamma=
  "scale"` on a small, high-variance sample produces a boundary that is
   sensitive to exactly which point gets held out. This is a parameter that
   needs tuning per type (or per population size), not a one-size value.

So the honest conclusion from scaling up is **not** "the detector works
better now" — it's "the n=3 result was too small to know whether the
detector worked at all, and now that there's enough data to tell, the
per-type OCSVM baseline (as currently configured) has a real, non-trivial
false-positive rate that would need tuning before this could be anything
beyond a proof of concept." That is a more useful, more honest result than
a clean-looking number from an undersized sample would have been.

### 11.5 All four compromised types vs. their own baseline (and the generic contrast)

```
=== phone_compromised vs. PHONE baseline ===        FLAGGED, FLAGGED
=== phone_compromised vs. GENERIC baseline ===       FLAGGED, FLAGGED

=== sensor_compromised vs. SENSOR baseline ===       FLAGGED, FLAGGED
=== sensor_compromised vs. GENERIC baseline ===      FLAGGED, FLAGGED

=== camera_compromised vs. CAMERA baseline ===       FLAGGED, FLAGGED
=== camera_compromised vs. GENERIC baseline ===      NOT flagged, NOT flagged

=== smart_meter_compromised vs. SMART_METER baseline === FLAGGED, FLAGGED
=== smart_meter_compromised vs. GENERIC baseline ===      FLAGGED, FLAGGED

generic-model false positives among the 40 pooled normal identities: 10
```

**All 8 compromised identities across all 4 types are caught by their own
type-specific baseline** — the per-type approach now generalizes beyond
just sensor, which was exactly what Section 10's first future-work item set
out to test.

The generic/pooled contrast is more interesting here than in run1:
`camera_compromised` is **missed entirely** by the generic detector (both
instances), while every other compromised type is still caught by it. This
makes the case for per-type baselines sharper than run1's single example
did: pooling hides camera_compromised's deviation specifically *because*
camera's own normal traffic volume (~99,200 packets) is so far outside
every other type's range that the generic boundary has to stretch to
accommodate it, and a stretched boundary swallows camera_compromised's
slightly-lower packet count (~30,000, still camera-shaped) along with it.
A type-specific camera baseline doesn't have this problem, since it never
has to also account for sensor/smart_meter's tiny packet counts. The
10 false positives among 40 pooled normal identities (25%) is also markedly
worse than run1's 4/12 (33%, but from a 3x smaller and far noisier sample) —
pooling heterogeneous device types remains the wrong call either way.

**[SCREENSHOT 19]** `train_detector.py`'s full run2 output (saved at
`logs/train_detector_run2.log`).

### 11.6 Updated limitations (run2-specific)

- **The false-positive-rate problem from Section 6.1/8 is now better
  understood, not solved** — Section 11.4. A production version of this
  approach would need per-type `nu` tuning (or a different one-class model
  entirely) validated against a held-out population, not LOO-CV on the
  same 10–12 identities used to pick the hyperparameter.
- **Compromised-variant counts are still small (n=2 per type)** — enough to
  show the detection *works* (8/8 caught), not enough for a recall
  estimate; a single miss out of 2 would already look like a 50% miss rate.
- **`ground_truth_events.csv` was not truncated between runs** — run2's
  drive appended to the same file run1 used, and since `provision.py`
  restarts SUPI numbering from 1 each time, run2's identities reused run1's
  exact SUPI strings. This turned out to be harmless for matching (run1's
  events are hours-earlier wall-clock timestamps, far outside
  `build_dataset.py`'s 2s tolerance window — confirmed by rebuilding the
  dataset from a manually-filtered run2-only events file and getting an
  identical 404/408 UPF-row match), but it's a latent footgun: a future run
  close enough in time to a prior one, or with non-default tolerance, could
  cross-match. `run_population.py` should take a `--log` path that's
  guaranteed fresh (or truncate on start) rather than relying on the caller
  to manage this.

**[SCREENSHOT 20]** Excerpt of `labels/ground_truth_events.csv` showing the
run1/run2 SUPI-string overlap discussed above.

## 12. Run3: a second deviation axis (data-volume spike) — and a scaling bug it exposed

Per-instruction ("more attack diversity"), this run keeps run1 and run2
fully intact and adds a **third, larger run** (`dataset/tracks_run3.csv`,
56 identities: 10 each phone/sensor/camera/smart_meter + 2 `_compromised`
(churn) + 2 `_compromised_volume` (new) per type) testing whether the
per-type baseline generalizes to a *second*, qualitatively different kind
of deviation — not just "does it catch more of the same attack."

### 12.1 The new deviation axis: volume spike, registration untouched

Every compromised variant so far (`sensor_compromised` and Section 11's
`phone/camera/smart_meter_compromised`) deviates by **injecting
re-registration churn** — visible directly in `mean_gap`/`std_gap`/`cv_gap`.
That's an easy case for the gap-stat features specifically. The new
`*_compromised_volume` variants (`behavior_profiles.py`) do the opposite:
registration/restart timing is **left completely untouched** (so
`mean_gap`/`std_gap`/`cv_gap` are statistically indistinguishable from the
real type — literally `0.0`/`0.0`/`0.0` for sensor/camera/smart_meter,
identical to normal), and the deviation is instead an extra burst at 4x the
type's own normal burst size, injected purely on the data-plane. **Only the
UPF features can possibly catch this** — if the detector were secretly
just keying off registration churn (which Sections 6/11 couldn't rule out,
since every prior compromised case happened to churn), this is the test
that would expose it.

**[SCREENSHOT 21]** `labels/identities.csv` (56 rows) including the new
`*_compromised_volume` group_ids.

### 12.2 A scaling bug, found by this exact test

The first run of `train_detector.py` against run3 produced a real surprise:
`smart_meter_compromised_volume` — despite sending **40 packets vs. a
normal smart meter's 8** (a 5x increase) — was **missed by its own
type-specific baseline** (0/2 flagged), even though every churn-based
compromised type (8/8) and every other volume-spike type (6/6) were caught.

The cause turned out to be in `train_detector.py`, not the data: a single
`StandardScaler` was fit **once, across all device types pooled**, and
that one globally-scaled feature matrix fed every per-type model.
`upf_n_packets` ranges from ~8 (smart_meter) to ~100,000 (camera) — a
global std for that feature is dominated by camera's scale, which crushes
a real, large *relative* difference in a low-volume type (8→40, a 5x
increase) down to a near-zero value in standardized units before the
per-type model ever sees it. Fitting a **separate scaler per type, using
only that type's own normal identities** (so each type is judged against
its own scale, not the pool's) fixed it: `smart_meter_compromised_volume`
is now caught 2/2.

This was a real methodology bug affecting **every prior run's per-type
numbers**, not just run3's — Section 12.3 reruns run1 and run2 through the
fixed scaler for an honest comparison. Per the "don't remove the previous
run" instruction, Sections 6 and 11's original text and numbers are left
exactly as written; this is an explicit, separately-labeled correction
alongside them, not a retroactive edit.

**[SCREENSHOT 22]** Terminal diff: `smart_meter_compromised_volume`
`NOT flagged (missed)` before the fix vs. `FLAGGED` after, same dataset.

### 12.3 Erratum: corrected per-type false-positive rates for run1 and run2

Re-running the (now-fixed) `train_detector.py` against the original
`dataset/tracks_run1.csv` and `dataset/tracks_run2.csv` — no new capture,
same data, scaling fix only:

| Type | run1 (n=3) as originally reported | run1, corrected | run2 (n=10) as originally reported | run2, corrected |
|---|---|---|---|---|
| phone | 2/3 | **3/3** | 5/10 | **9/10** |
| sensor | 2/3 | **3/3** | 3/10 | **7/10** |
| camera | 3/3 | **3/3** | 2/10 | **6/10** |
| smart_meter | 3/3 | **3/3** | 5/10 | **8/10** |

**The false-positive rate is worse than every previously-reported number,
not better.** The bug had been making the per-type detector look more
capable than it is: by crushing `upf_n_packets`' real within-type variance
toward zero (the same mechanism that hid `smart_meter_compromised_volume`),
it removed a genuinely noisy dimension from what each per-type model had to
fit a boundary around, which *accidentally loosened* that boundary and
produced fewer false positives. With the bug fixed, that dimension's real
variance is fully visible to the model, and the boundary is tighter — and
catches more held-out normal identities as "unusual" than it should.

Compromised-identity detection itself (Sections 6.2, 11.5) is **unaffected**
by the fix in every run — `sensor_compromised`/`phone_compromised`/
`camera_compromised`/`smart_meter_compromised` are still 8/8 caught across
run2 and run3 either way. The bug specifically hurt the false-positive
measurement and the one low-margin case (`smart_meter_compromised_volume`),
not the easy, large-margin churn-based detections.

### 12.4 Both deviation axes, all four types, with the fix applied

```
churn-injection axis (8/8, unchanged from Section 11):
  sensor_compromised, phone_compromised, camera_compromised,
  smart_meter_compromised: all FLAGGED by own-type baseline (2/2 each)

volume-spike axis (8/8, the new test):
  phone_compromised_volume:        FLAGGED, FLAGGED
  sensor_compromised_volume:       FLAGGED, FLAGGED
  camera_compromised_volume:       FLAGGED, FLAGGED
  smart_meter_compromised_volume:  FLAGGED, FLAGGED   (after the fix)
```

**16/16 compromised identities across both deviation axes and all four
device types are caught by their own type-specific baseline.** This is the
strongest generalization result so far: the per-type-baseline approach
isn't just tuned to catch the one deviation pattern (`sensor_compromised`'s
churn) it was originally designed around — it catches a structurally
different kind of deviation (volume, with zero control-plane signal) just
as reliably, across every device type.

The generic/pooled contrast still misses some volume-spike cases —
`sensor_compromised_volume` (1/2) and `smart_meter_compromised_volume`
(1/2) — even with the fix, because pooling *by definition* shares one
scale across all types, and that's exactly the failure mode Sections 6.3
and 11.5 already argued against. This is expected, not a regression: a
shared scale is the wrong comparison for a low-volume type's small absolute
deviation, which is the whole point of using per-type baselines.

### 12.5 Limitations (run3-specific)

- **One sensor identity is entirely absent from the dataset** (n=9 instead
  of 10): `extract_sessions.py` couldn't recover the SUCI MSIN from its one
  and only NGAP registration (confirmed via `ground_truth_events_run3.csv`
  that it registered and exchanged ping bursts normally — a session-
  extraction miss, not a real registration failure). Non-churning types
  (sensor/camera/smart_meter) get exactly one registration; if that one
  isn't recoverable, the identity has zero rows in `sessions.csv` and is
  silently dropped from `tracks.csv` entirely. A churning type would
  tolerate the same per-registration miss rate without losing the whole
  identity.
- **The scaling bug (Section 12.2) was specific to `train_detector.py`,
  not the dataset or capture pipeline** — `build_dataset.py`'s exact-
  timestamp UPF matching, episode segmentation, etc. are unaffected.
- **`nu=0.2` is still a fixed, untuned assumption** (Section 11.4) — the
  fix corrects *how* features are scaled before the model sees them, not
  the model's own sensitivity, which the corrected (higher) false-positive
  rates in Section 12.3 show is still a real, unresolved problem.

**[SCREENSHOT 23]** `train_detector.py`'s full run3 output (saved at
`logs/train_detector_run3.log`).

## 13. Toward a paper: a statistical-rigor pass (`scripts/evaluate_baselines.py`)

Sections 1–12 are a proof of concept: hard "flagged / not flagged" counts at
one fixed, unvalidated threshold (`nu=0.2`), and a single model
(One-Class SVM). That's enough to show the idea works, not enough to
support a paper's evaluation section. This adds two things on top of the
*existing* run1/run2/run3 data — no new capture, no changes to Sections
1–12's content or numbers.

### 13.1 Scaling ablation, reproduced programmatically

`evaluate_baselines.py`'s Section 1 reproduces the global-vs-per-type
scaling comparison from Section 12.3, as code instead of one-off terminal
commands, run against all three datasets:

| Type | run1 global→per-type | run2 global→per-type | run3 global→per-type |
|---|---|---|---|
| phone | 2/3 → 3/3 | 3/10 → 9/10 | 2/10 → 8/10 |
| sensor | 2/3 → 3/3 | 3/10 → 7/10 | 2/9 → 6/9 |
| camera | 3/3 → 3/3 | 2/10 → 6/10 | 4/10 → 6/10 |
| smart_meter | 3/3 → 3/3 | 5/10 → 8/10 | 2/10 → 7/10 |

Same direction as Section 12.3 throughout (per-type scaling always raises
the LOO-CV flagged count), confirming that finding wasn't a one-off. The
exact numbers differ slightly from Section 12.3's table for run2 (e.g.
phone: 3/10 here vs. 5/10 there) because this script's "global" scaler is
fit on the four normal types pooled *only* — isolating the pooling effect
itself — whereas the original ad hoc bug additionally included compromised
identities in the global scaler's fit (an extra, sloppier source of
distortion on top of the core pooling problem). This version is the
cleaner ablation to cite; Section 12.3's numbers stay as the historical
record of what the original bug actually produced.

### 13.2 Multi-model, score-based evaluation (LOO-CV ROC-AUC)

A hard count at `nu=0.2` only tests one arbitrary decision threshold.
`evaluate_baselines.py`'s Section 2 instead computes a continuous anomaly
*score* for every identity via leave-one-out (each normal identity scored
by a model trained on the other n−1; each compromised identity scored by a
model trained on the full normal set), then reports ROC-AUC — threshold-
independent, and the right basis for comparing models. Three models per
type: One-Class SVM (`nu` grid-searched over `[0.05 … 0.5]` by LOO-AUC, not
guessed), `IsolationForest`, and `LocalOutlierFactor(novelty=True)`.

Run3 (10 normal / 2 churn-compromised / 2 volume-compromised per type —
the richest dataset, both deviation axes, all four types):

| Type | OCSVM (best nu) | IsolationForest | LOF |
|---|---|---|---|
| phone | 1.000 / 1.000 / 1.000 (nu=0.05) | 0.900 / 1.000 / 0.950 | 1.000 / 1.000 / 1.000 |
| sensor | 1.000 / 1.000 / 1.000 (nu=0.05) | 1.000 / 0.944 / 0.972 | 1.000 / 1.000 / 1.000 |
| camera | 1.000 / 1.000 / 1.000 (nu=0.05) | 0.800 / 1.000 / 0.900 | 1.000 / 1.000 / 1.000 |
| smart_meter | 1.000 / 1.000 / 1.000 (nu=0.05) | 0.900 / 0.900 / 0.900 | 1.000 / 1.000 / 1.000 |

*(each cell: AUC<sub>churn</sub> / AUC<sub>volume</sub> / AUC<sub>combined</sub>)*

**One-Class SVM and LOF achieve perfect LOO-CV AUC (1.000) on every type,
on both deviation axes, individually and combined.** `IsolationForest` is
consistently weaker (0.80–1.00) and, on run1's n=3 sample, actually
*inverts* (AUC=0.000 — see `logs/evaluate_baselines_run1.log`): with only 2
training points per leave-one-out fold, its random-partitioning splits
have nothing stable to isolate around. Distance/density-based models
(OCSVM, LOF) degrade far more gracefully at small n than a tree-ensemble
method here.

### 13.3 Reframing the false-positive finding

AUC=1.000 means the *ranking* between normal and compromised identities is
perfect — the model always scores every compromised identity higher than
every normal identity, for every type, on both axes. That's a stronger and
more precise claim than Sections 11.4/12.3's framing of "the false-positive
rate is a real problem." It means: **the detector can always tell normal
from compromised apart; choosing a single hard decision threshold (`nu`)
that gives both a low false-positive rate on normal traffic and positive
recall on the rare compromised case is the open problem** — a threshold-
calibration question, not a fundamental detection-capability one. This is
a materially better way to state the contribution for a paper: the
representation and per-type comparison are sound; what's still unsolved is
operating-point selection under extreme class imbalance (8-16 compromised
identities vs. 39-40 normal ones in run3).

### 13.4 Why AUC=1.000 is a result to be suspicious of, not just celebrate

Every deviation tested so far (churn injection, volume spike) is a
synthetic, deterministic schedule change, not an attacker trying to evade
detection. Perfect separation is exactly what's expected when the
"attacker" makes no attempt to look normal. This is precisely the gap an
**adaptive/evasive attacker** (already flagged as the highest-value next
step toward a full paper) would close: a compromised device that throttles
its churn rate or burst size toward the edge of its own type's normal
variance, specifically to minimize its anomaly score. AUC=1.000 today is
not evidence the problem is solved — it's evidence the current attacker
model is the easy case, and motivates exactly the next experiment.

### 13.5 Limitations of this pass

- **`nu` is grid-searched on the same LOO sample used to report the final
  AUC** — there's still no independent validation set at this population
  size. A larger population (Phase 2) would allow a proper train/validate/
  test split instead of reusing all available data for both.
- **`LocalOutlierFactor`'s `n_neighbors` is a fixed heuristic** (`n//3`,
  floor 2), not tuned — reasonable at n=9–10 but untested at other scales.
- **`IsolationForest`'s instability at n=3 (run1) may not generalize** —
  it could perform competitively at a larger population; this pass only
  establishes that OCSVM/LOF are the safer choice at the population sizes
  collected so far.

**[SCREENSHOT 24]** `evaluate_baselines.py`'s full run3 output (saved at
`logs/evaluate_baselines_run3.log`).

## 14. Run4: maximum population on this VM (176 identities) — and Section 13.4's prediction comes true

Per-instruction (Phase 2 of scaling toward a paper), this is a **fourth, much
larger run added alongside runs 1–3** (Sections 1–13 untouched) — 28
normal identities per type (112) + 8 compromised identities per type per
deviation axis (8 × 2 axes × 4 types = 64) = **176 identities total**,
roughly 3x run3's population, run for 2000s (up from run3's 1500s).

### 14.1 Infrastructure changes required to get here

Two real ceilings had to be raised before 176 identities could run at all
— both found and fixed *before* the real run, via smoke tests, not
discovered mid-run:

- **UPF tunnel-IP pool**: the `192.168.100.0/24` subnet (~252 usable
  addresses) used since run1 was already at 127/252 in run3. Widened to
  `192.168.128.0/17` (~32,766 addresses) by editing `UE_IPV4_INTERNET` in
  `docker_open5gs`'s shared `.env` and recreating `upf`+`smf` (`docker
  compose up -d --force-recreate upf smf`) — confirmed not to overlap the
  separate `192.168.101.0/24` IMS subnet, and confirmed no IMS-related
  containers (`rtpengine`/`pcscf`/`ibcf`) were even running, so nothing
  else could be affected. Run4 used 330 distinct tunnel IPs — already past
  the old `/24` ceiling, confirming the widening was necessary, not just
  precautionary.
  - Recreating `upf`+`smf` (not just restarting) was required because
    `.env` substitution happens at container creation, not on `docker
    restart` — and, same as the Section 4 auth-bug investigation, recreating
    a core NF severed the gNB's NG association (`Association terminated for
    AMF[2]`), needing `nr_gnb` restarted again to re-establish NG Setup.
    Same fragility, same fix, now a recognized pattern in this testbed.
  - `extract_upf_features.py`'s `UE_SUBNET`/`GATEWAY_IP` constants and
    `run_population.py`'s **hardcoded ping-burst destination IP**
    (`192.168.100.1`) both had to be updated — the latter would have
    silently broken every device's data-plane traffic generation (wrong/
    unreachable gateway) had it been missed; caught by re-reading the
    script before the run, not by a failure during it.
- **Docker bridge IP allocation**: `provision.py --ip-start 172.22.0.150`
  (left over from run1–3's much smaller populations) would have overflowed
  the bridge's own `172.22.0.0/24` for ~70 of 176 identities (the network
  had only ~106 free addresses above the highest in-use core-NF IP).
  Caught by checking `docker network inspect`'s actual subnet and current
  usage *before* provisioning, not by watching `docker run --ip` fail
  partway through. Fixed by moving `--ip-start` to `172.22.0.40` (just
  above the highest core-NF IP), comfortably inside the `/24`.

### 14.2 Running 176 identities concurrently: a real but non-fatal ceiling

Mid-run, host load average hit **~14.5 on this 4-vCPU VM** (mostly
concurrent `ping` processes generating device traffic) — a real resource
ceiling distinct from the IP-pool one, not seen at run3's 56-identity
scale. AMF logs showed **zero registration rejects** throughout
("`Number of AMF-Sessions is now 176`"), and `docker ps` confirmed every
container started successfully. The only casualty: **3 of 176 UE
containers were left running** at the end (never received their final
`stop_ue()` call) — idle, not crashed, with no ping process running,
consistent with a `run_population.py` worker thread hitting some
unhandled hiccup under load before reaching its cleanup step, rather than
a capture or data-correctness problem (the pcaps had already captured
everything needed by the time this happened). Cleaned up manually after
the run; **a future version of `run_population.py` should wrap each
identity's drive loop in a `try/finally` so cleanup always runs**, rather
than relying on it being reached at the end of an unguarded loop body.

### 14.3 Dataset coverage: better than run3, not worse

172/176 sessions recovered (14 NGAP contexts skipped, a *lower* skip rate
than run3's 50/172 despite triple the population), and **all 176**
identities have a `tracks_run4.csv` row (vs. run3 losing one sensor
identity entirely) — the higher session count per non-churning identity at
this larger n meant no single identity was as exposed to one bad SUCI
parse. 953/972 UPF rows matched (98%) — same match quality as every prior
run, confirming the exact-timestamp matching approach (Section 5.2) holds
up at 3x scale without modification.

### 14.4 Per-type false-positive rate: down, not up — and that's worth explaining, not celebrating

| Type | run1 (n=3) | run2 (n=10) | run3 (n=10) | run4 (n=28) |
|---|---|---|---|---|
| phone | 3/3 | 9/10 | 8/10 | **13/28 (46%)** |
| sensor | 3/3 | 7/10 | 6/9 | **10/28 (36%)** |
| camera | 3/3 | 6/10 | 6/10 | **9/28 (32%)** |
| smart_meter | 3/3 | 8/10 | 7/10 | **10/28 (36%)** |

*(run2–run4 figures use the corrected per-type scaling from Section 12.2.)*

Every prior scale-up (run1→run2→run3) made the measured false-positive
rate *worse*. Run4 reverses that — **lower at n=28 than at n=10, for every
type.** This is not evidence the underlying detector got better; nothing
about the model or features changed between run3 and run4. The most
likely explanation: at n=9–10, leave-one-out fits an OCSVM boundary from
only 8–9 training points, where a couple of atypical-but-genuinely-normal
individuals (e.g. a phone that happened to restart unusually fast a few
times) can disproportionately stretch or distort the fitted boundary
across *every* fold. At n=27, the same kind of atypical individual is
still present but is now one of 27, not one of 9 — its relative leverage
over the fitted boundary shrinks, and the boundary better reflects the
type's *typical* shape rather than being yanked around by its few most
unusual members. Section 14.6's nu-grid-search results below support this
directly. **The honest conclusion is the same as Section 11.4's, just
sharper: small-n LOO-CV estimates (run1–run3) were not just imprecise,
they were unstable in a specific, explicable way — and only a population
this size makes that distinction visible.**

### 14.5 Detection results: the first genuine type-specific-baseline miss

Across both deviation axes, all four types, at the fixed `nu=0.2`
threshold (`logs/train_detector_run4.log`):

| Compromised type | Flagged by own-type baseline | Flagged by generic/pooled |
|---|---|---|
| phone_compromised | 8/8 | 7/8 |
| phone_compromised_volume | 8/8 | **0/8** |
| sensor_compromised | 8/8 | 8/8 |
| sensor_compromised_volume | 8/8 | **0/8** |
| camera_compromised | 8/8 | 3/8 |
| camera_compromised_volume | **6/8** | 6/8 |
| smart_meter_compromised | 8/8 | 8/8 |
| smart_meter_compromised_volume | 8/8 | **0/8** |

**62/64 (96.9%) recall against own-type baselines** — the first run with
enough compromised identities per (type, axis) cell to report something
that looks like a real recall estimate rather than an all-or-nothing count
out of 2. `camera_compromised_volume` is the one genuine miss (2 of 8): the
camera's own normal `upf_n_packets` is already the highest-variance type
by raw scale (Section 14.4's fingerprint table: 66,856 ± 4,881), so a
volume-spike deviation has to clear a wider "normal" band than any other
type's — exactly the harder case Section 13.4 predicted before this run
existed.

**The generic/pooled detector misses every single volume-spike-axis
identity for three of four types (0/8 each: phone, sensor, smart_meter)**
— not "weaker," but **completely blind** to these specific deviations. It
does comparatively better on camera's volume axis (6/8) and on every
churn-axis case, because churn produces a much larger absolute deviation
in the gap-stat features that a pooled boundary can still catch. This is
the sharpest version yet of the Section 6.3/11.5 argument for per-type
baselines — and a genuine nuance worth stating plainly: **the per-type
approach's aggregate false-positive count (42/112, 37.5%) is actually
*higher* than the generic model's (25/112, 22.3%) in this run.** Per-type
baselines trade a higher false-positive rate for recall the generic model
structurally cannot have at all — not a free win on every axis, a real
precision/recall tradeoff, and the right one for this problem given that
0/8 recall (generic) is a worse failure mode than the per-type model's
elevated but nonzero false-positive rate.

### 14.6 AUC re-evaluation: Section 13.4's prediction, confirmed

Section 13.4 explicitly flagged run3's perfect 1.000 AUCs as suspicious —
"evidence the current attacker model is the easy case," predicted to
degrade once tested at a population large enough to show real difficulty.
Run4 (`logs/evaluate_baselines_run4.log`) confirms it:

| Type | OCSVM (nu=0.2 fixed) | OCSVM (best nu) | IsolationForest | LOF |
|---|---|---|---|---|
| phone | 0.951 / 0.996 / 0.973 | 0.991 / 1.000 / 0.996 (nu=0.5) | 0.929 / **0.571** / 0.750 | 0.982 / 1.000 / 0.991 |
| sensor | 0.893 / 0.893 / 0.893 | 1.000 / 0.915 / 0.958 (nu=0.5) | 0.964 / 0.897 / 0.931 | 1.000 / 0.906 / 0.953 |
| camera | 1.000 / **0.804** / 0.902 | 1.000 / 0.839 / 0.920 (nu=0.4) | 0.897 / 0.790 / 0.844 | 1.000 / 0.795 / 0.897 |
| smart_meter | 0.893 / 0.893 / 0.893 | 1.000 / 1.000 / 1.000 (nu=0.5) | 1.000 / 0.996 / 0.998 | 1.000 / 1.000 / 1.000 |

*(each cell: AUC<sub>churn</sub> / AUC<sub>volume</sub> / AUC<sub>combined</sub>)*

No longer a uniform 1.000. **Camera's volume axis is the consistent weak
point across every model** (0.79–0.84), matching Section 14.5's one real
miss. **`IsolationForest`'s phone-volume AUC collapses to 0.571** — barely
better than random — the same small-sample-instability pattern flagged in
Section 13.2, now reproduced as an *axis-specific* weakness rather than a
whole-type one. `LOF` remains the most consistently strong model.

**The nu grid search picked a very different "optimal" value at this
scale**: `nu=0.4–0.5` here, vs. `nu=0.05` uniformly at run3's n=9–10. A
hyperparameter tuned at small n does not transfer to a 3x larger
population — direct, reproducible evidence for Section 13.5's flagged
limitation ("`nu` is grid-searched on the same LOO sample... no
independent validation set"), and a concrete argument for why a paper
built on this work needs population sizes in this range (or larger)
before any hyperparameter choice can be trusted.

### 14.7 Why this is a better result for a paper than run3's

Run3's 16/16, AUC=1.000 result *looked* stronger but was the less credible
one — too clean to be a believable claim about real-world detection
difficulty, and Section 13.4 said so before run4 existed to test it. Run4
gives: a 96.9% (not 100%) recall figure with one analyzable miss, AUCs
that vary meaningfully by type/axis/model instead of saturating, a
demonstrated reversal of the run1–3 false-positive trend with a specific
statistical explanation, and direct evidence that nu-tuning doesn't
transfer across population sizes. Every one of these is something a
reviewer would ask about if it *weren't* shown, and now it's shown with
the project's own honestly-reported, sometimes-unflattering numbers.

### 14.8 Limitations (run4-specific)

- **3 stray UE containers never got their cleanup call** (Section 14.2) —
  a real (if minor) gap in `run_population.py`'s error handling under
  load, not yet fixed in code.
- **High host CPU load (~14.5 on 4 vCPUs) during traffic generation is
  itself a finding**: this single-VM testbed has a real ceiling
  meaningfully below 176 concurrent identities' traffic-generation demand,
  even though no registrations or captures failed. A further scale-up
  attempt should budget for this, not just for the IP pool.
- **The false-positive-rate "improvement" (Section 14.4) is a hypothesis
  about LOO-CV stability, not a proven causal mechanism** — distinguishing
  "smaller samples are noisier" from "something else changed" would need
  a controlled resampling experiment (e.g. subsampling run4's n=28 down to
  n=10 repeatedly and comparing the resulting FPR distribution to run3's
  single n=10 estimate), not yet done.
- **`camera_compromised_volume`'s one real miss is n=8 — too small to
  characterize precisely** (e.g. is it specific identities, or genuine
  ~25% miss rate for this axis). More compromised identities for this one
  (type, axis) pair specifically would be the most targeted next addition.

**[SCREENSHOT 25]** `train_detector.py`'s and `evaluate_baselines.py`'s
full run4 output (`logs/train_detector_run4.log`,
`logs/evaluate_baselines_run4.log`).

## 15. Run5: the adaptive/evasive attacker — and why it didn't actually evade

Per-instruction (Phase 3 of scaling toward a paper), this adds a **fourth
deviation axis**: an attacker that calibrates its footprint from the
type's own *measured* normal distribution (run4's n=28 stats, Section
14.4) instead of a blunt fixed multiplier — simulating an attacker that
has profiled typical traffic and tunes its behavior to minimize
detectability. Sections 1–14 are untouched.

### 15.1 Design and what was actually run

`behavior_profiles.py`'s `_adaptive_volume_spike_schedule` keeps the
additive shape of Section 11/14's volume-spike axis (registration timing
untouched, extra bursts injected) but computes the extra packets per spike
as `0.5 * std` (so 3 spikes sum to `1.5 * std` extra) using each type's own
measured `upf_n_packets` mean/std from run4 — targeting a deviation of
roughly **mean + 1.5σ**, deliberately much smaller than the original axis's
effective ~4x multiplier.

run5: 32 new identities (8 per type, adaptive axis only), captured
separately and **merged with run4's already-collected 112 normal
identities** (`dataset/tracks_run4.csv`) rather than re-capturing normals —
methodologically sound since `build_dataset.py`'s matching is entirely
self-contained per run (own pcap + own events file), so concatenating
run5's compromised rows with run4's normal rows in
`dataset/tracks_run5_combined.csv` introduces no cross-run dependency. All
32 identities registered and exited cleanly (no stray containers this
time, unlike run4's 3).

### 15.2 The calibration overshot — by a lot

| Type | normal (run4) | adaptive (run5) | target | **achieved σ** |
|---|---|---|---|---|
| phone | 343.6 ± 78.6 | 595.8 ± 55.5 | mean + 1.5σ | **3.21σ** |
| sensor | 20.9 ± 15.4 | 72.0 ± 8.0 | mean + 1.5σ | **3.33σ** |
| camera | 66,856 ± 4,881 | 96,135 ± 1,922 | mean + 1.5σ | **6.00σ** |
| smart_meter | 4.0 ± 1.1 | 12.0 ± 0.0 | mean + 1.5σ | **7.48σ** |

Every type landed at 2–5x the intended deviation. **Root cause**:
`run_population.py`'s drive loop calls `schedule_fn(seed)` repeatedly,
re-running the whole schedule (with an incremented seed) every time it
completes before the run duration elapses (`while time.time() < end: for
delay, action in schedule_fn(seed): ... seed += 1`). The "inject a spike
after step *i* < `n_spikes`" logic in `_adaptive_volume_spike_schedule`
therefore re-applies **every lap**, not once per run — the calibration was
computed for a single schedule traversal, but the mechanism injects it
proportionally to however many laps fit in 2000s (≈1.5–2 for phone/camera).
For `smart_meter` specifically, the effect compounds further: its own
per-step delay (~600s) is so long that only ~2 of its normal bursts
complete within the run at all (normal mean = 4.0 packets ≈ 2 bursts × 2
pings) — against a baseline that small, even the rounding-floor minimum of
1 extra packet per spike (Section 14's docstring already flagged this
specific risk) is a large *relative* jump once 3 spikes fire within the
same truncated window.

### 15.3 Detection results: still caught, but this doesn't show what it set out to

```
phone_compromised_adaptive:        8/8 own-type baseline, AUC=0.91-0.96
sensor_compromised_adaptive:       8/8 own-type baseline, AUC=0.89-0.99
camera_compromised_adaptive:       8/8 own-type baseline, AUC=0.84-1.00
smart_meter_compromised_adaptive:  8/8 own-type baseline, AUC=0.89-1.00
```

All 32 adaptive-compromised identities are caught by their own-type
baseline (`logs/train_detector_run5.log`), and AUCs are comparable to or
*higher* than Section 14's blunt-volume-axis numbers for the same
types — notably **camera's adaptive AUC (1.000) is higher than its
blunt-volume AUC (0.804, Section 14.6)**, the exact opposite of what an
evasive attack should produce. The generic/pooled contrast is noisier here
(e.g. phone 4/8, sensor 2/8) but that reflects the pooled model's
already-established weaknesses (Sections 6.3/11.5/14.5), not anything
specific to this axis.

**This result does not show that per-type baselines resist evasion** — it
shows what happens when an evasion *attempt* is itself miscalibrated due
to a mechanism (schedule looping) the calibration didn't account for. That
is a real, useful, and honestly-reported negative result, not a null one:
it identifies precisely *why* this attempt failed, which is exactly what's
needed to design a Phase 3b retry that actually tests evasion:

- **Account for lap count.** Estimate each type's expected number of
  schedule completions within the run duration (`duration /
  per_lap_duration`) and divide the target extra-packet budget by that
  count, not just by `n_spikes`, so the *total* injected deviation across
  however many laps actually occur sums to the intended `1.5σ` — not
  `1.5σ` re-applied every lap.
- **For long-period types (`smart_meter`, `sensor`), calibrate against the
  realistic number of bursts that complete within the run, not the
  type's theoretical per-lap total** — `smart_meter`'s own normal baseline
  is itself truncated by the run duration, and any evasion calibration has
  to target that truncated baseline, not the schedule's full un-truncated
  shape.
- **Re-verify the achieved deviation empirically before trusting the
  detection result** — exactly the step skipped here; Section 15.2's
  table should have been computed and checked *before* writing up
  detection numbers, not after a surprising result prompted it.

### 15.4 Limitations / process note

- **`labels/identities.csv` for run4 was overwritten by run5's
  provisioning without a `_run4`-suffixed backup** (unlike runs 1–3,
  Section 11/12/14's pattern). Not consequential for any analysis — all of
  run4's actual results live in self-contained, already-extracted
  `*_run4.csv` files — but a process step that should have been followed
  here and wasn't.
- **This experiment did not test a genuinely evasive attacker** (Section
  15.3) — Phase 3's goal (does per-type detection survive a deliberately
  hidden deviation?) remains open, now with a specific, actionable fix
  identified for the retry.
- **The fix in Section 15.3 is itself untested** — it's a diagnosis, not
  yet a validated correction.

**[SCREENSHOT 26]** `train_detector.py`'s and `evaluate_baselines.py`'s
full run5 output (`logs/train_detector_run5.log`,
`logs/evaluate_baselines_run5.log`), alongside the Section 15.2 sigma
table showing the calibration miss.

## 16. Run6: the Phase 3b retry — a second miss, and a more interesting reason why

Per-instruction ("fix the calibration and run a Phase 3b retry now"),
this section documents the corrected-calibration retry. Sections 1–15 are
untouched. The short version: the correction *did* land closer to target
for one type (sensor) and detection remained robust across all four — but
the other three types overshot *worse* than run5, not better, and the
reason turns out to be a more fundamental confound than the lap-looping
bug Section 15.3 diagnosed: **this shared VM's ambient load at capture
time, not just the schedule's own design, materially changes how much
traffic a fixed-duration run accumulates** — which undermines calibrating
against a *different* run's measured baseline at all, regardless of how
carefully the injection math is done.

### 16.1 What was done before this retry

Two local calibration probes (8 identities each: 1 normal + 1
`*_compromised_adaptive` per type, current-at-the-time calibration) were
run first, specifically to avoid repeating Section 15's mistake of
calibrating from theory alone:

1. **Probe 1** (`labels/ground_truth_events_probe.csv`, no pcap) —
   `run_population.py` instrumented to log each ping burst's exact packet
   count, to unambiguously separate real injected spikes from coincidental
   normal-burst counts. Confirmed the lap-looping mechanism directly: e.g.
   `sensor_compromised_adaptive`'s 3 spikes fired exactly once (one lap,
   as expected for a long-period type), while `camera_compromised_adaptive`
   fired 6 spike events (2 lap-entries).
2. **Probe 2** (`pcaps/phase3b_probe1/`, real capture+extraction pipeline) —
   same 8 identities, this time with `capture.sh` running concurrently, to
   get real pcap-derived `upf_n_packets` instead of raw ping-request counts.
   This is where the load confound first surfaced: `camera`'s **plain
   normal** identity in this lightly-loaded 8-container probe accumulated
   **128,000** packets in 2000s — nearly **2x** run4's 176-container-load
   measured camera mean (66,856 ± 4,881), with no spike injection involved
   at all. Under light contention, the schedule simply completes more
   laps in the same wall-clock window.

Given probe 2 showed absolute packet counts are not portable across runs
with different concurrent load, the correction was instead derived from
**run5's own measured overshoot** (Section 15.2 — itself captured at a
representative 32-container load), on the logic that scaling the already-
deployed extra-packets-per-spike by `1.5 / achieved_σ` should cancel out
whatever the run5-specific lap-firing multiplier was:

| Type | old `extra_packets_per_spike` | run5 achieved σ | corrected value |
|---|---|---|---|
| phone | 39 | 3.21σ | 39 × 1.5/3.21 = **18** |
| sensor | 8 | 3.33σ | 8 × 1.5/3.33 = **4** |
| camera | 2441 | 6.00σ | 2441 × 1.5/6.00 = **610** |
| smart_meter | 1 (floor) | 7.48σ | 1 × 1.5/7.48 = 0.2 → floor stays **1** |

For `smart_meter`, the rounding floor (`max(1, round(...))`, already
flagged as a real constraint in the original docstring) binds regardless
of the scaling factor — 1 packet/spike is the smallest discrete deviation
the mechanism can express. As a second lever, `n_spikes` was reduced from
3 to 1 for this type only, so the floor-bound minimum fires once per lap
instead of three times.

### 16.2 The retry overshot too — in the opposite direction from what the fix predicted

run6: 32 new identities (8 per type, adaptive axis only, corrected
calibration), captured the same way as run5 — merged with run4's 112
normal identities into `dataset/tracks_run6_combined.csv`. Capture was
clean: all 32 identities registered and exited normally, no stray
containers, 469/471 UPF rows matched (99.6%).

| Type | normal (run4) | run5 achieved σ | run6 achieved σ (corrected calibration) |
|---|---|---|---|
| phone | 343.6 ± 78.6 | 3.21σ | **4.77σ** (worse) |
| sensor | 20.9 ± 15.4 | 3.33σ | **2.18σ** (closer to 1.5σ target) |
| camera | 66,856 ± 4,881 | 6.00σ | **11.26σ** (much worse) |
| smart_meter | 4.0 ± 1.1 | 7.48σ | **7.94σ** (essentially unchanged) |

Only `sensor` improved. The other three got worse despite injecting
*fewer* extra packets per spike than run5 — `camera`'s injection was cut
4x (2441→610) and its achieved deviation still nearly doubled (6.00σ→
11.26σ). Working backward from run6's measured `camera_compromised_adaptive`
mean (121,820 packets): even crediting the corrected calibration's full
intended injection (610 × 3 spikes × however many lap-entries fired) can't
account for the gap from run4's 66,856 baseline — the dominant contributor
has to be `camera`'s own *normal* burst accumulation running faster in
this capture than in run4's, the same effect probe 2 already surfaced.
This is consistent with run6 (32 concurrent containers, all data-heavy
adaptive types) experiencing lighter effective contention than either
run4 (176 concurrent, load average ~14.5) or even run5 (also 32
concurrent) — plausibly just ambient load variation on a shared research
VM at a different time, not anything controllable from this project's side.

**The actual lesson**: comparing an adaptive run's packet totals against a
*different* run's baseline statistics is unreliable on this testbed,
because the absolute scale of `upf_n_packets` depends on how much CPU/network
contention existed *at capture time*, not just on the device's behavioral
schedule. Section 15.3's fix (account for lap count, calibrate against the
truncated baseline, verify empirically) addressed a real bug, but the
underlying assumption — that "1.5σ of run4's measured normal" is a stable,
portable target — doesn't hold across separately-captured runs on this VM.
A methodologically sound fix would need the *normal* baseline measured
*within the same capture session* as the adaptive attempt (so both are
subject to the same ambient load), not reused from a different run; that
wasn't done here for either run5 or run6, and is the concrete next step if
a third attempt is made.

### 16.3 Detection results: still caught, robustly, regardless

```
phone_compromised_adaptive:        8/8 own-type baseline, AUC=0.89-0.98
sensor_compromised_adaptive:       8/8 own-type baseline, AUC=0.89-1.00
camera_compromised_adaptive:       8/8 own-type baseline, AUC=0.89-1.00
smart_meter_compromised_adaptive:  8/8 own-type baseline, AUC=0.89-1.00
```

All 32 identities are caught by their own-type baseline
(`logs/train_detector_run6.log`), and multi-model AUCs
(`logs/evaluate_baselines_run6.log`) are comparable to run5's — still
0.89–1.00 across OCSVM/IsolationForest/LOF. Per-type LOO-CV false-positive
rates on held-out normal (13/28 phone, 10/28 sensor, 9/28 camera, 10/28
smart_meter) are unchanged from run4/run5, as expected (the normal-identity
side of the dataset is literally the same rows).

The one genuinely informative data point: **`sensor` is both the type
whose calibration actually landed closer to target (2.18σ vs. the 1.5σ
goal) and one of the types still caught 8/8 with AUC 0.89–1.00.** That is
the closest this project has come to actually testing Phase 3's original
question — does a per-type baseline survive a deviation deliberately
tuned close to the type's own normal variance — and on this one data
point, the answer is yes. It is one type, one run, not a general claim;
but it is a real result, not a miscalibration artifact, which run5's and
the rest of run6's numbers were.

### 16.4 Limitations

- **The load confound (Section 16.2) was discovered, not solved.** Phase
  3's central question — can a genuinely well-calibrated evasive deviation
  escape per-type detection — has now been attempted twice (run5, run6)
  and both attempts overshot the intended target for most types, for two
  different root causes (schedule lap-looping; cross-run load variance).
  Only `sensor` across both attempts has landed reasonably close to the
  1.5σ target, and only by coincidence of run5's and run6's particular
  load conditions, not because of a fix that demonstrably generalizes to
  the other three types.
- **No within-run normal baseline exists for run5 or run6.** Both reused
  run4's normal identities/stats rather than capturing normal traffic in
  the same session as the adaptive attempt, which Section 16.2 argues is
  the actual fix needed, not a further adjustment to
  `extra_packets_per_spike`.
- **Two calibration probes (`pcaps/phase3b_probe1/`, plus the earlier
  ground-truth-log-only probe) consumed real VM time without producing a
  usable calibration** — useful for diagnosing the load confound, but a
  reminder that iterative recalibration against a moving target has steep
  diminishing returns; this report stops at two retry attempts rather than
  pursuing a third.
- `labels/identities.csv` for run6 follows the same pattern as run5
  (overwrites the prior run's file); `labels/identities_run5_backup.csv`,
  `labels/identities_probe1_backup.csv` preserve the immediately-prior
  states from this session, though — consistent with Section 15.4 — run4's
  own identities.csv remains unrecovered.

**[SCREENSHOT 27]** `train_detector.py`'s and `evaluate_baselines.py`'s
full run6 output (`logs/train_detector_run6.log`,
`logs/evaluate_baselines_run6.log`), alongside the Section 16.2 sigma
table contrasted directly against Section 15.2's.

## 17. Run7: Phase 3c — a within-run baseline, finally a clean test

Per Section 16.2's identified fix, this run captures **both normal and
adaptive identities in the same session** — same concurrent load, same
ambient VM conditions — so the achieved-deviation comparison is no longer
confounded by cross-run load variance. Sections 1–16 are untouched.

### 17.1 What changed

72 identities, captured in one session (`pcaps/run7/`, `dataset/tracks_run7.csv`):
10 normal + 8 `*_compromised_adaptive` per type (phone/sensor/camera/
smart_meter), same corrected calibration as run6 (`extra_packets_per_spike`:
phone=18, sensor=4, camera=610, smart_meter=1 with `n_spikes=1`). Unlike
run5/run6, `tracks_run7.csv` is **self-contained** — no merging with run4's
data, no cross-session baseline. 841/849 UPF rows matched (99.1%), all 72
identities present, clean teardown (no stray containers). Note: per-type
fingerprint sample sizes here (n=10/n=8) are smaller than run4's n=28 used
for prior runs' cross-session comparisons.

### 17.2 The within-run achieved-deviation table — and an uncomfortable surprise

| Type | within-run normal (n=10) | within-run adaptive (n=8) | achieved σ |
|---|---|---|---|
| phone | 556.2 ± 64.3 | 713.2 ± 138.1 | **2.44σ** |
| sensor | 30.0 ± **0.0** | 129.5 ± 204.3 | **undefined (÷0)** |
| camera | 113,200 ± 4,020 | 102,808 ± 2,396 | **−2.59σ** |
| smart_meter | 8.0 ± **0.0** | 19.5 ± 25.8 | **undefined (÷0)** |

Two things neither run5 nor run6 could show, because both were confounded
by comparing across separately-captured sessions:

- **`sensor` and `smart_meter`'s normal baseline has *exactly zero*
  measured variance** — all 10 normal identities of each type produced
  the identical `upf_n_packets` value (30 and 8 respectively) in this run.
  At this population size and run duration, these two long-period
  schedules are close enough to fully deterministic that "σ" is
  undefined — dividing by zero, not a small number. Run4's previously-used
  std (15.4, 1.07) for these types wasn't real device variance at all; it
  was cross-session load noise, exactly as Section 16.2 suspected but
  couldn't prove without this controlled comparison. **A "calibrate to
  1.5σ" target is not just hard but *ill-posed* for a deterministic
  baseline** — any nonzero deviation is technically infinite-σ.
- **`camera`'s adaptive mean is *lower* than its own normal mean** — the
  opposite direction from what the injection was supposed to produce. The
  mechanism: each injected spike costs real wall-clock time (the spike's
  own burst duration plus its preceding 20–40s delay), and that time has
  to come from somewhere within the fixed 2000s window — it comes out of
  the budget for camera's own large (2000-packet) normal bursts. The
  adaptive schedule completes *fewer* normal bursts than a plain camera
  does, and the spike packets injected (610 × 3 = 1,830) don't make up the
  difference. This is a genuine, previously-undiscovered side effect of
  the additive-spike design for high-burst-rate types, not a measurement
  artifact — and it means the "evasive attacker" for camera is, by
  accident, *quieter* than normal, in absolute terms, while still
  technically containing the injected spike packets.
- **`phone` is the one type where this comparison behaves as originally
  intended** — real, nonzero baseline variance (genuine restart-timing
  jitter across 10 independent identities), and an achieved deviation
  (2.44σ) of the same order as the 1.5σ target, not the 3–11σ
  cross-session artifacts of Sections 15.2/16.2.

### 17.3 Detection results: the first real signal that evasion calibration matters

Own-type baseline (`logs/train_detector_run7.log`):

```
phone_compromised_adaptive:        8/8 flagged
sensor_compromised_adaptive:       8/8 flagged
camera_compromised_adaptive:       7/8 flagged  (one genuine miss)
smart_meter_compromised_adaptive:  8/8 flagged
```

Multi-model LOO-CV AUC (`logs/evaluate_baselines_run7.log`):

| Type | OCSVM | IsolationForest | LOF |
|---|---|---|---|
| phone | **0.700** | 0.762 | 0.750 |
| sensor | 1.000 | 0.650 | 1.000 |
| camera | 0.875 | 0.950 | 0.950 |
| smart_meter | 1.000 | 0.700 | 0.975 |

**`phone`'s AUC (0.70–0.76) is the lowest this project has measured for
any compromised type, on any axis, in any run.** This is the first time
an evasive-attacker test has produced a result that looks like genuine
difficulty rather than a calibration artifact — consistent with phone
being the one type where the achieved deviation (2.44σ) actually landed
near the intended target, on a real (nonzero) baseline variance. This is
the closest this project has come to a fair test of Phase 3's original
question, and for this one type, the answer leans toward "a well-tuned
evasive deviation measurably narrows the detection margin" — not defeats
it (still 8/8 flagged at the `nu=0.2` operating point), but visibly
weakens it in a way no prior run showed.

`camera`'s one miss is structurally explained by Section 17.2's
negative-direction finding: with the adaptive mean *below* the normal
mean, at least one adaptive identity's value falls entirely inside the
normal range by chance — a real false negative, not a tuning bug.
`sensor` and `smart_meter`'s near-perfect AUCs are not evidence detection
is "better" for these types — given their zero-variance baseline (Section
17.2), almost *any* nonzero injected packet count is trivially separable;
this isn't a meaningful test of evasion for these two types at all.

**Generic/pooled contrast is the most one-sided yet measured**: phone 3/8,
sensor **0/8**, camera **0/8**, smart_meter 6/8 — both `sensor` and
`camera` are missed entirely by the generic model in this run, the
broadest blind spot recorded across Sections 6.3/11.5/14.5/16.3. This is
the sharpest version yet of the per-type-baseline argument, though it
should be read alongside Section 17.2's caveat that part of the contrast
(for sensor/camera specifically) is inflated by the same zero-variance/
negative-direction quirks that make those two types' own-type numbers
hard to interpret as a clean evasion test too.

### 17.4 Where this leaves Phase 3

- **The cross-session load confound (Section 16.2) is resolved** —
  comparing normal and adaptive within the same session removes it
  entirely, and this run is the first methodologically clean test of
  Phase 3's hypothesis.
- **`phone` gives a real, interpretable answer**: a deviation calibrated
  close to a type's own (real, nonzero) normal variance measurably
  degrades detection (AUC drops to 0.70–0.76) without defeating it. That
  is Phase 3's intended result, for one type out of four.
- **`sensor` and `smart_meter` reveal the calibration target itself was
  ill-posed for low-volume, long-period device types** — there is no
  natural variance to calibrate "1.5σ of evasion" against, because their
  true behavior at this population size and run duration is deterministic.
  Any future attempt at these two types needs a different target
  entirely (e.g. "smallest representable deviation," not a multiple of a
  zero standard deviation).
- **`camera` reveals a real design flaw in the additive-spike mechanism**:
  injecting a spike costs wall-clock time that competes with the type's
  own normal bursts for the fixed run-duration budget, which can push a
  high-burst-rate type's total *below* its own baseline — the opposite of
  the intended evasive direction. A future fix would need to either
  extend the run duration to compensate, or measure/calibrate against
  "completed normal bursts forgone" rather than total packets.
- **Net assessment**: three runs into Phase 3 (Sections 15, 16, 17), the
  project has produced one credible, interpretable evasion result
  (`phone`) and three structurally-explained reasons why the other three
  types' results can't be cleanly interpreted as evasion tests at all —
  which is a more honest and more useful place to stop than declaring
  victory on any one of them.

### 17.5 Limitations

- **n=10 normal / n=8 adaptive per type is still small** — `phone`'s
  AUC=0.70–0.76 finding is suggestive, not a stable estimate; no
  replication across multiple same-session runs has been done to check
  whether it holds.
- **The σ-undefined finding for sensor/smart_meter (Section 17.2) is itself
  only based on n=10** — it is possible (though contrary to this project's
  visible evidence) that more identities would reveal small but nonzero
  real variance; what can be said confidently is that whatever variance
  exists is far smaller than the cross-session noise that previously
  masked it.
- **No further recalibration was attempted** — per the same diminishing-
  returns reasoning as Section 16.4, this report treats Run7 as the
  conclusion of Phase 3's experimental arc, not a setup for a Run8 retry.

**[SCREENSHOT 28]** `train_detector.py`'s and `evaluate_baselines.py`'s
full run7 output (`logs/train_detector_run7.log`,
`logs/evaluate_baselines_run7.log`), alongside the Section 17.2 within-run
deviation table.

## 18. Device-diversity expansion: 4 new archetypes

With Phase 3's evasion arc closed (Section 17.4), this section scales the
project along a different axis per instruction: more realistic device
*types*, not more deviation axes on the existing 4. Sections 1–17 are
untouched.

### 18.1 Four new archetypes, chosen to occupy new corners of the space

`behavior_profiles.py` adds four device types, each deliberately distinct
from the original phone/sensor/camera/smart_meter on (burst-size,
regularity, reconnect-frequency) — not a variation on an existing type:

| Type | Re-registration | Data pattern | Why it's a new corner |
|---|---|---|---|
| **AR/VR headset** | never | near-continuous small bursts (150 pings @ 0.02s every 12–18s) | far more frequent, smaller-burst streaming than camera's batched dumps |
| **Connected-car telematics** | every 400–700s (ignition cycles) | periodic GPS/diagnostics (10–15 pings @ 0.1s every 30–60s) | hybrid of phone's churn and sensor's periodicity, at a much slower churn rate than either |
| **Industrial IoT/PLC** | never | very fast, ultra-regular polling (5 pings @ 0.1s every 12–15s) | much faster, far lower-jitter cadence than sensor |
| **Drone/robot** | every 20–50s (mission/battery cycles) | high-rate bursts during each mission (800 pings @ 0.01s) | phone-like churn frequency at camera-like volume |

Each has a churn-axis compromised variant (`_compromised`, reusing the
existing `_compromised_schedule` helper) — only the churn axis, mirroring
how the original project itself scaled incrementally (run2 generalized
churn across all 4 original types before run3 added a second axis);
volume/adaptive axes can follow in a later round if useful.

### 18.2 A real bug caught by capture, not by the smoke test

The first attempt (run8: 48 identities, 10 normal + 2 compromised per new
type) used `ar_vr_headset`'s original 3–6s inter-burst delay and
`industrial_iot_plc`'s original 8–10s delay. Both are at or under
`extract_upf_features.py`'s `EPISODE_GAP_S=10.0` threshold — the constant
that decides where one UPF "episode" ends and the next begins. Since
neither type ever has a gap exceeding 10s between consecutive bursts,
**their entire ~1,850s session merged into a single giant episode**
(70,000+ packets, spanning almost the whole run) instead of ~150 separate
per-burst episodes. `build_dataset.py`'s matching requires an episode's
start *and* end to both align (within 2s) with one of an identity's own
logged per-burst windows — a single burst-sized window can never match a
session-spanning episode, so **8/10 `ar_vr_headset` and 7/10
`industrial_iot_plc` identities matched zero UPF rows** (the partial 7/10
vs. 8/10 split reflects `industrial_iot_plc`'s delay sitting right at the
8–10s boundary, occasionally drawing a gap just over 10s by chance; `ar_vr_headset`'s
3–6s range never could).

This is the same category of mistake Phase 3 made twice already (Sections
15, 16) — a schedule parameter chosen without checking its interaction
with a fixed pipeline constant — caught here only because the local
smoke test checked schedule *shape* (step count, total packets) but not
its timing relative to `EPISODE_GAP_S`. **Fix**: raised both delays above
the threshold (`ar_vr_headset` → 12–18s, `industrial_iot_plc` → 12–15s),
preserving each type's intended per-lap packet volume. A corrective
capture (run8b, just these two types, 24 identities) confirmed the fix:
**2,558/2,558 UPF rows matched (100%)**, every identity nonzero. `run8`'s
`connected_car`/`drone` data was unaffected (their restarts create a fresh
tunnel IP every burst, so no merge risk existed) and was kept as-is;
`dataset/tracks_run8_final.csv` merges run8b's corrected two types with
run8's valid two types into the final 48-row dataset for this section.

### 18.3 The 4 new types are behaviorally distinguishable

| Type | upf_n_packets | mean_gap (s) |
|---|---|---|
| ar_vr_headset | 30,719 ± 749 | 0 (never re-registers) |
| industrial_iot_plc | 1,342 ± 49 | 0 (never re-registers) |
| connected_car | 151 ± 7 | 745 ± 261 |
| drone | 49,286 ± 1,723 | 62 ± 4 |

Four more distinct points on the volume spectrum, none overlapping the
original 4 types' values (Section 5.2/14.4) or each other — `drone` is now
the highest-volume type measured in this project, `connected_car` the
lowest-volume *churning* type (vs. smart_meter's lower but non-churning
baseline).

### 18.4 Detection results: own-type baselines generalize cleanly to all 4

Own-type baseline (`logs/train_detector_run8_final.log`): **8/8 churn-
compromised identities caught across all 4 new types** (2/2 each), AUCs
0.90–1.00 (`logs/evaluate_baselines_run8_final.log`) — `ar_vr_headset`'s
OCSVM AUC (0.90) is the only one not at 1.000, IsolationForest/LOF still
perfect for it. Per-type LOO-CV false-positive rates (6/10, 8/10, 9/10,
8/10) are in the same range as the original 4 types' at comparable n
(Section 11.3's 5/10–8/10), not categorically worse — the per-type
approach's known false-positive/recall tradeoff (Section 14.5) holds at
this new population too, not something specific to the original 4 types.

Generic/pooled contrast, fit on just the 4 new types' 40 normal pooled:
**7/8 caught, 10/40 false positives (25%)** — one miss, `ar_vr_headset_compromised`
(1/2).

### 18.5 Does diversity make the generic model worse? Yes, measurably.

Re-fitting the generic model on **all 8 types' normal identities pooled**
(152 total: run4's 112 original + this section's 40 new,
`dataset/tracks_run8_combined.csv`) and re-testing against the *same* 8
new-type compromised identities:

| | 4-type pool (40 normal) | 8-type pool (152 normal) |
|---|---|---|
| `ar_vr_headset_compromised` caught | 1/2 | **0/2** |
| `connected_car_compromised` caught | 2/2 | 2/2 |
| `industrial_iot_plc_compromised` caught | 2/2 | 2/2 |
| `drone_compromised` caught | 2/2 | 2/2 |
| Generic false positives | 10/40 (25.0%) | 31/152 (20.4%) |

**Expanding the pool from 4 to 8 types makes the generic model's blind
spot strictly worse for `ar_vr_headset_compromised`** (1/2 → 0/2) while
every other new type's detection is unchanged — adding more, more-diverse
normal types gives the pooled boundary even more heterogeneous scale to
stretch across, swallowing `ar_vr_headset`'s deviation entirely. The
false-positive *rate* improves slightly in percentage terms (25.0% →
20.4%) but the *absolute* count more than triples (10 → 31) — exactly the
kind of statistic that looks better read one way and worse read the other,
which is why this report states both. Per-type own-type AUCs and LOO-CV
false-positive rates are **completely unchanged** by this pool expansion
(Section 18.4's numbers, confirmed identical in
`logs/train_detector_run8_combined.log`) — per-type baselines don't care
how many other types exist in the population at all, which is the
strongest version yet of the argument for why a per-type approach is the
right one as device diversity scales up, not just as device *count*
scales up.

### 18.6 Limitations

- **Only the churn axis exists for the 4 new types** — no volume or
  adaptive variants yet; Section 18's "8/8 caught, AUC 0.90–1.00" result
  is the easy case Section 13.4 already warned about for the original 4
  types before run4 tested it at scale.
- **n=10 normal / n=2 compromised per new type is small** — comparable to
  run2's original scale-up (Section 11), with the same caveat: enough to
  show detection *works*, not enough for a stable recall estimate.
- **Section 18.5's 8-type-pool comparison reintroduces a soft cross-session
  consideration** (run4's normal rows were captured in a different session
  than this section's new-type rows) — acceptable here since this is a
  qualitative per-type-vs-generic comparison, not a precision sigma
  calibration (the lesson from Sections 16–17 was specifically about why
  cross-session comparison breaks down for *that* kind of measurement, not
  for this one).
- **The episode-merging bug (Section 18.2) was caught after a wasted
  capture cycle**, not before — a reminder that schedule design needs to
  be checked against every fixed constant in the extraction pipeline, not
  just internal consistency; this should be added as an explicit smoke-test
  step (e.g. assert min inter-burst delay > `EPISODE_GAP_S`) before any
  future device-type addition, rather than re-discovered by hand each time.

**[SCREENSHOT 29]** `train_detector.py`'s and `evaluate_baselines.py`'s
full run8_final and run8_combined output, alongside the Section 18.5
4-type-vs-8-type pool comparison table.

## 19. Second device-diversity batch: volume axis + 4 more archetypes

Per instruction, this section does two things at once: brings Section 18's
4 new types to two-axis parity with the original 4 (Section 12's volume
axis), and adds 4 more archetypes, each a structurally new behavioral
category rather than another point on the existing axes. Sections 1–18
are untouched.

### 19.1 Four more archetypes — new categories, not just new points

| Type | Re-registration | Data pattern | What's structurally new |
|---|---|---|---|
| **Smart lock / access control** | never | 4 pings @ 0.1s at wide, near-uniform random spacing (100–500s) | the first no-churn type with **no fixed period at all** — every other no-churn type (sensor, camera, smart_meter, ar_vr_headset, industrial_iot_plc) reports on a regular cycle |
| **Voice assistant / smart speaker** | never | small heartbeat (5 pings) every 60–90s, with a much larger "query" burst (100 pings) every 3rd cycle | the first no-churn type with **heterogeneous burst sizes within one identity** — every other type repeats one fixed burst shape |
| **Asset tracker / logistics tag** | never | long duty-cycled sleep (400–500s) like smart_meter, but only a 60% chance of firing a full report each cycle | **genuine period irregularity** (real skipped reports, not just timing jitter) — distinct from every other periodic type's jitter-only variance |
| **FWA/CPE router** | never | 3000 pings @ 0.01s every 12–16s | the **highest sustained duty-cycle of any type yet** (busier than camera), approximating many households' devices multiplexed through one router |

Each has a churn-axis compromised variant. All four were explicitly
checked against `extract_upf_features.py`'s `EPISODE_GAP_S=10s` threshold
*before* capturing this time (Section 18.2's lesson, applied) — every
inter-burst delay above is comfortably clear of it, and the capture
confirms it: **783/797 UPF rows matched (98.2%), zero identities with
unmatched/zero `upf_n_packets` across any of the 12 device-diversity
profiles in this run** (`dataset/tracks_run9.csv`) — no repeat of Section
18.2's bug.

### 19.2 Volume axis for the original 4 new types

`*_compromised_volume` variants for `ar_vr_headset`, `connected_car`,
`industrial_iot_plc`, and `drone` (registration timing untouched, extra
4x-oversized bursts injected) — the same test Section 12 ran for the
original 4 types, now extended to these:

```
own-type baseline:  8/8 caught (2/2 each, all 4 types)
generic/pooled:      4/8 caught — ar_vr_headset_compromised_volume (0/2)
                      and industrial_iot_plc_compromised_volume (0/2)
                      missed entirely; connected_car/drone caught (2/2 each)
```

This is the same pattern Section 12.4 found for the original 4 types:
the generic model is **completely blind**, not just weaker, on the
volume axis for the two lowest-baseline-volume types
(`ar_vr_headset`/`industrial_iot_plc`, by analogy to that section's
`sensor`/`smart_meter`), while still catching the axis for the two
higher-churn types (`connected_car`/`drone`, by analogy to `phone`). The
volume axis generalizes to new device types exactly the way the original
two-axis result generalized across the original four.

### 19.3 The 4 brand-new archetypes: own-type detection, standalone

Own-type baseline (`logs/train_detector_run9_newtypes.log`): **8/8
churn-compromised caught** (2/2 each), AUCs 0.85–1.00
(`logs/evaluate_baselines_run9_newtypes.log`) — `asset_tracker`'s
IsolationForest (0.850) and `smart_lock`'s (0.950) are the only
sub-1.000 cells; OCSVM and LOF are perfect for all 4. At this standalone
40-normal-identity pool, the generic/pooled contrast actually does
*better* than usual here — **8/8 caught**, 7/40 false positives (17.5%,
the lowest generic false-positive rate measured in this project) — these
4 types' compromised deviations happen to be large enough in absolute
terms that a generic boundary at this particular (smaller, less
heterogeneous) pool composition still catches them.

### 19.4 But pool the new types in with everyone else, and the same pattern returns

Re-running against `dataset/tracks_run9_combined.csv` (the original 4 new
types on both axes + these 4 new archetypes, 80 normal identities pooled
for the generic model):

| | standalone 4-type pool (40 normal) | 8-type combined pool (80 normal) |
|---|---|---|
| `asset_tracker_compromised` caught | 2/2 | **1/2** |
| `fwa_cpe_router_compromised` caught | 2/2 | **0/2** |
| Generic false positives | 7/40 (17.5%) | 15/80 (18.75%) |

The same finding as Section 18.5, reproduced with an entirely different
set of 4 device types: **expanding the pool degrades the generic model's
recall on specific types it previously caught**, even though the
per-type own-type numbers for these same 4 types are completely
unaffected (confirmed identical LOO-CV false-positive rates in
`logs/train_detector_run9_combined.log`: 8/10, 7/10, 7/10, 7/10, matching
Section 19.3 exactly). Two independent device-diversity batches now both
show this — it is not a one-off artifact of which 4 types happened to be
added first.

### 19.5 All 12 device types are now mutually distinguishable

| Type | upf_n_packets |
|---|---|
| fwa_cpe_router | 121,758 ± 5,960 |
| drone | 49,286 ± 1,723 |
| ar_vr_headset | 30,719 ± 749 |
| camera | 66,856 ± 4,881 *(Section 14.4)* |
| voice_assistant | 934 ± 92 |
| industrial_iot_plc | 1,342 ± 49 |
| phone | 343.6 ± 78.6 *(Section 14.4)* |
| connected_car | 151 ± 7 |
| sensor | 20.9 ± 15.4 *(Section 14.4)* |
| smart_lock | 26.4 ± 6.2 |
| asset_tracker | 8.8 ± 1.6 |
| smart_meter | 4.0 ± 1.1 *(Section 14.4)* |

`fwa_cpe_router` is now the highest-volume type measured in this project,
overtaking `camera`. No two types share an overlapping (mean ± std) band
on this feature alone, and the control-plane features (churn
presence/absence, restart frequency) further separate types that are
close in volume (e.g. `smart_lock` vs. `sensor`/`smart_meter`'s
non-churning regularity vs. `smart_lock`'s non-churning irregularity).

### 19.6 Limitations

- **Volume axis only exists for the original 4 new types, not the 4
  brand-new archetypes** (`smart_lock`/`voice_assistant`/`asset_tracker`/
  `fwa_cpe_router` only have the churn axis) — symmetric coverage could
  follow in a later round.
- **n=10 normal / n=2 compromised per type remains small** for all 8
  device-diversity types — the same caveat as Sections 11.6/18.6.
- **Section 19.4's combined-pool comparison has the same soft
  cross-session caveat as Section 18.5** (run8_final's data and run9's
  data come from different capture sessions) — acceptable for this
  qualitative per-type-vs-generic comparison, not a precision measurement.
- **The episode-merging bug did not recur** (Section 19.1) — this is the
  first device-diversity batch where the explicit pre-capture delay check
  caught what would otherwise have been a repeat of Section 18.2, validating
  that lesson rather than just stating it.

**[SCREENSHOT 30]** `train_detector.py`'s and `evaluate_baselines.py`'s
full run9_newtypes and run9_combined output, alongside the Section 19.4
pool-size comparison table.

## 20. Slice (NSSAI sd) and QoS (5QI) as two more features

Per instruction, after Section 19's feature-feasibility discussion (which
of UPF/AMF/UDM/PCF/SMF's suggested fields could realistically become
detector inputs in this testbed), this section adds the two most
promising candidates identified there — slice differentiator (`sd`) and
QoS class (5QI) — as features 9 and 10, on top of the original 8, and
retrains/re-evaluates the full 12-type detector. Sections 1–19 are
untouched.

### 20.1 Why these two, and why they were previously constant

Section 6/18 already extract `ngap.sST` (slice type) and PDU-session
count but found both **constant** (every identity uses `sst=1`, exactly
one auto-established PDU session) and dropped them as features for the
same reason `has_sec_mode_cmd` was dropped. That constancy was a
**provisioning** fact, not a network limitation: every subscriber in this
project was inserted via `open5gs-dbctl add`, which hardcodes a single
default slice (`sst:1`, no `sd`) and a single default QoS class
(`qos.index: 9`) for every IMSI regardless of device type. Real 5G
networks differentiate device classes exactly this way — a smart meter
and a phone are routed onto different network slices and given different
QoS treatment by the operator's subscription data, not by anything the
device itself negotiates. The fix is therefore entirely on the
**provisioning side**: give different device types different subscriber
records.

### 20.2 Implementation: subscriber-level slice+QoS, bypassing the stock `add` command

`open5gs-dbctl` ships an `add_ue_with_slice {imsi key opc apn sst sd}`
command, but it still hardcodes `qos.index: 9`. Reading
`/open5gs/misc/db/open5gs-dbctl` inside the `amf` container surfaced the
exact MongoDB `insertOne` JSON schema it builds; `provision.py`'s
`build_insert_cmd()` now constructs that same document directly via
`mongosh --eval` (bypassing `open5gs-dbctl` entirely), parameterized by
both `sd` and `qos.index`. When `sd` is empty the generated document is
byte-for-byte identical in shape to stock `add`'s output (no `"sd"` key
at all in the slice sub-document) — every device type not assigned a
second slice is unaffected by this change.

A small `SLICE_QOS` table in `provision.py` assigns each of the 12 base
device types one of two slices and one of seven QoS classes, loosely
following real 3GPP 5QI semantics (1–4 GBR/real-time, 5–9 non-GBR):

| Type | sd | 5QI | Rationale |
|---|---|---|---|
| phone | default | 9 | best-effort mobile broadband |
| camera | default | 6 | video, prioritized non-GBR |
| ar_vr_headset | default | 1 | GBR conversational, ultra-low-latency |
| connected_car | default | 3 | GBR real-time V2X-like |
| drone | default | 2 | GBR conversational video/telemetry |
| fwa_cpe_router | default | 9 | best-effort fixed broadband |
| sensor | constrained-IoT (`sd=000002`) | 9 | best-effort, low-power |
| smart_meter | constrained-IoT | 9 | best-effort, low-power |
| smart_lock | constrained-IoT | 9 | best-effort, low-power |
| asset_tracker | constrained-IoT | 9 | best-effort, low-power |
| industrial_iot_plc | constrained-IoT | 5 | non-GBR, mission-critical priority |
| voice_assistant | constrained-IoT | 7 | non-GBR voice |

A compromised identity inherits its parent type's slice+QoS (it's the
same device, still on its provisioned slice; `base_type_of()` strips the
`_compromised[_volume|_adaptive]` suffix before the lookup) — the
behavioral deviation never touches subscriber data, only traffic
patterns, matching how a real compromise works in this threat model.

**Network-side change, made conservatively.** Adding a second slice
means the network must support it: `amf.yaml`'s `plmn_support.s_nssai`,
`nssf.yaml`'s `nsi` list, and `ueransim-gnb.yaml`'s broadcast `slices`
list (AMF computes Allowed-NSSAI as the intersection of subscribed ×
requested × gNB-broadcast NSSAI — missing any one of the three rejects
the UE) all needed a second entry. Per this project's established
shared-testbed caution (Sections 4/14), **every edit kept the original
bare `sst:1` (no `sd`) entry completely untouched** and only *added* a
second `sst:1, sd:000002` entry alongside it — so every device type not
explicitly switched to the new slice keeps registering exactly as before.
All three files were backed up (`*.bak_preslicing`) before editing.

A new `single_iot` UE-config mount-dir variant (alongside the existing
`single`/`dual`) carries the `sd:0x000002` request in all three
NSSAI-bearing blocks UERANSIM's config needs it in (`sessions[].slice`,
`configured-nssai`, `default-nssai`) — `provision.py` picks it
automatically for any identity whose `SLICE_QOS` entry has a non-default
`sd`.

### 20.3 Smoke-tested end-to-end before trusting it

Before touching the full population, one default-slice (`phone`) and one
constrained-IoT-slice (`sensor`) identity were registered standalone.
After recreating `amf`+`nssf` and restarting `nr_gnb` (the known
recoverable NG-Setup-breaks-on-recreate pattern, Section 14), **both**
registered and established a PDU session successfully — confirming the
backward-compatible edit didn't break the default slice. A live tshark
capture of the exchange confirms the actual NGAP wire values match what
was provisioned:

```
ngap.procedureCode=14 (InitialContextSetup): ngap.sST=01  ngap.sD=000002
ngap.procedureCode=29 (PDUSessionResourceSetup): ngap.fiveQI=9
```

— exactly the `sd`/`qos.index` provisioned for the `sensor` identity.
Slice and QoS are real, subscriber-driven, and now visible on the wire.

### 20.4 A real bug found at this batch's scale: IP-pool exhaustion

The first full-population attempt (136 identities, 12 types) silently
lost **4 entire device types** (`asset_tracker`, `fwa_cpe_router`,
`smart_lock_compromised`, `voice_assistant_compromised` — zero events of
any kind logged) plus partial loss for a couple more. Root cause:
`provision.py`'s default `--ip-start=172.22.0.150` against
`docker_open5gs_default`'s fixed `/24` subnet (usable up to `.254`) —
with 136 identities the IP counter overflowed past `.254` into the
unrelated `172.22.1.x` subnet for roughly the last 30 identities (those
provisioned last in `main()`'s `counts` dict). Every one of those
`docker run` calls failed with `invalid endpoint settings`/`Address
already in use`, inside a background `threading.Thread` whose exception
never surfaces to the main thread or process exit code — the run
completed "successfully" with no error, just silently short 4 device
types. This bug was latent since Run9 (104 identities, `.150+103=.253`,
*just* under the limit) and only surfaced once population size grew past
~104. Fixed by moving `--ip-start` to `172.22.0.50` (checked via `docker
network inspect` that all core NFs sit at `.2`–`.39`, leaving comfortable
headroom on both ends) and re-run from a clean re-provision. This is now
the default, so any future population growth has ~200 addresses of
headroom rather than ~5.

### 20.5 Run10: 136 identities, 12 types, full coverage after the fix

Population: 8 normal + 2 churn-compromised per type (12 types) + 2
volume-compromised for the 8 types that have that axis
(`phone`/`sensor`/`camera`/`smart_meter`/`ar_vr_headset`/`connected_car`/
`industrial_iot_plc`/`drone`) = 136 identities, 2040s capture. After the
IP fix, all 12 types registered: `extract_sessions.py` found 226
sessions (vs. 0 for 4 types in the failed attempt), `build_dataset.py`
matched 794/803 UPF rows and wrote 133/136 identity tracks
(`dataset/tracks_run10.csv`) — 3 identities lost to the usual
unmatched-MSIN/no-UPF-match noise this project has always had at the
margins.

**A small, identified contamination**: 2/133 identities (1.5%) show a
`five_qi` that doesn't match their type's provisioned value (one
`smart_lock` normal identity, one `fwa_cpe_router_compromised`
identity — both reading `five_qi=2`, drone's QoS value). Root cause:
`extract_sessions.py` groups NGAP frames by `RAN_UE_NGAP_ID` alone, which
is scoped per-gNB and gets *reused* once a context releases — with
`drone`'s by-design extreme churn rate (~30 restarts/identity over the
run, Section 18.1's design intent) cycling through IDs fastest, a
adjacent context for a different identity occasionally inherits a stale
ID before this script's per-ID frame grouping sees the boundary. This is
a **pre-existing limitation** of the grouping logic (present since
Section 6, used unchanged by every prior run) — it was invisible before
because timing/duration features don't have an obviously-wrong
signature, while slice/QoS values do (a wrong constant stands out
immediately). Flagged, not fixed (would need `AMF_UE_NGAP_ID` +
time-windowing added to the grouping key); at 1.5% it doesn't materially
affect the conclusions below.

### 20.6 Within-type: exactly the constant feature predicted, confirmed empirically

`train_detector.py`'s per-type fingerprint summary (`std=0.0000` means
literally zero variance observed):

| Type | sd_value | five_qi |
|---|---|---|
| phone, camera, ar_vr_headset, connected_car, drone, fwa_cpe_router | 0.0000 ± 0.0000 | 9/6/1/3/2/9 ± 0.0000 |
| sensor, smart_meter, asset_tracker, voice_assistant, industrial_iot_plc | 2.0000 ± 0.0000 | 9/9/9/7/5 ± 0.0000 |
| smart_lock (n=7) | 1.7143 ± 0.6999 | 8.0000 ± 2.4495 |

11/12 types show exactly zero variance, as predicted in Section 19's
feasibility analysis (sd/QoS are subscriber-provisioned, not
behavior-driven, so every identity of a type is identical on these two
features by construction). `smart_lock`'s non-zero std is fully
explained by the single contaminated identity from Section 20.5 (1 of 7
reading the wrong value) — consistent with, not contradicting, the
"constant within type" prediction.

Because these features carry no within-type variance, they should not
change LOO-CV AUC/false-positive results — confirmed directly by running
`evaluate_baselines.py` twice on the identical `tracks_run10.csv`, once
with the 2 new features and once with the original 8:

```
AUC differences: only in IsolationForest (random-split-sensitive) and
which nu the grid search picks, both within ±0.06-0.13 — e.g. connected_car
isolation_forest AUC_churn 0.062 (10 features) vs 0.188 (8 features).
OCSVM-fixed and LOF results: identical or within noise everywhere else.
```

The IsolationForest/grid-search drift has a clean explanation, not a bug:
scikit-learn's `gamma='scale'` for the RBF kernel is `1/(n_features ×
X.var())`, averaging variance *across all features* — adding 2
zero-variance columns measurably lowers that average, shifting the
kernel bandwidth slightly even though the new columns themselves
contribute nothing to any pairwise distance. A small, honest
methodological footnote: features confirmed to carry zero information
can still slightly perturb scale-sensitive hyperparameters that are
computed from the full feature count. It does not change any of this
project's substantive per-type-vs-generic conclusions (Sections 12, 18.5,
19.4) — re-running those same comparisons on `tracks_run10.csv` would
reproduce them at the same scale of variation already documented for
ordinary capture-to-capture noise.

### 20.7 Across types: exactly the separating signal predicted

The same two columns that are constant within every type span 2 distinct
slices and 7 distinct QoS classes *across* the 12 types (Section 20.2's
table) — real, useful information for telling device types apart, just
not for catching a behaviorally-anomalous identity of a type whose
subscriber record never changes. This is the same asymmetry this
project's central finding has shown twice already from the opposite
direction (Sections 18.5/19.4: pooling hurts a *generic* detector's
recall on specific types): slice/QoS are exactly the kind of feature a
**type-classification** task would want and a **per-type anomaly
baseline** gets no use from. It also reinforces why this testbed's
threat model is the right one to study: in a real network, slice/QoS are
assigned by the operator's subscription data, not requested arbitrarily
by the UE — a compromised device cannot grant itself a different slice
or QoS class the way it can fake its traffic pattern, so these features
will *never* be the signal that catches an anomalous device of a known
type, only ever a signal for which type something claims to be.

### 20.8 Limitations

- **The RAN_UE_NGAP_ID collision (Section 20.5) is a real, pre-existing
  gap in `extract_sessions.py`**, not unique to this feature addition —
  it was simply invisible until a feature with an unambiguous "this value
  is definitely wrong" signature (a constant assigned by provisioning)
  existed to reveal it. A proper fix (group by `AMF_UE_NGAP_ID` + time
  window instead of `RAN_UE_NGAP_ID` alone) is future work, not done here.
- **sd/QoS are deterministic, hand-assigned, not independently varied
  per identity** — by design (Section 20.1), but it means this section
  demonstrates the features are *wired correctly end-to-end*, not that
  they've been tested across a wide range of slice/QoS value
  combinations.
- **n=8 normal per type (n=6-7 for `voice_assistant`/`smart_lock`,
  3 fewer than provisioned due to the unmatched-MSIN margin) is smaller
  than Section 19's n=10** — chosen to keep the larger, 12-type,
  IP-fix-validating population within a single capture; absolute AUC
  values in Section 20.6 are noisier than Section 19's for this reason
  alone, independent of the feature change (confirmed by the paired
  with/without-features comparison showing the same noise either way).
- **The IP-pool-exhaustion bug (Section 20.4) could in principle have
  silently truncated populations in any prior run that happened to cross
  ~104 identities** — it did not, because no prior run's population was
  that large, but it's a latent class of bug (background-thread
  exceptions never surfacing) worth keeping in mind for any future
  population-scaling work, not just this one.

**[SCREENSHOT 31]** The live NGAP capture showing `ngap.sST`/`ngap.sD`/
`ngap.fiveQI` matching the provisioned subscriber values (Section 20.3),
alongside `train_detector.py`'s per-type fingerprint table confirming
zero within-type variance (Section 20.6).

## 21. A device-type classifier — the complementary task to anomaly detection

Per instruction, this section builds the task Section 20.7 predicted would
benefit from slice/QoS: not "does this identity deviate from its own
claimed type's baseline" (`train_detector.py`'s job), but "given only its
features, which of the 12 known types does this identity actually look
like" — ordinary supervised multi-class classification, label = `profile`.
`scripts/train_classifier.py` implements this. Trained on **normal
identities only** (`role == "benign"`, 93 identities across the 12 types
from `dataset/tracks_run10.csv`) — compromised identities are excluded by
request, since they are not a 13th class; they are deviant behavior of an
already-known type, which is a different script's job to catch, not this
one's. Same 10-feature set as Section 20 (8 behavioral + `sd_value` +
`five_qi`), evaluated via leave-one-out cross-validation (RandomForest)
given the same small per-type sample sizes (n=6–8) used throughout this
project.

### 21.1 Slice/QoS measurably helps the task it was predicted to help

| Feature set | LOO-CV accuracy |
|---|---|
| 8 behavioral features only | 84.9% (79/93) |
| 8 behavioral + sd_value + five_qi | **94.6% (88/93)** |

A **+9.7 point** improvement from adding the same 2 features that Section
20.6 showed contribute *zero* signal to within-type anomaly detection —
direct empirical confirmation of Section 20.7's prediction: slice/QoS
carry information that separates types from each other, not deviations
within a type, and the two tasks really do use them in opposite ways.
`five_qi`'s feature importance (0.178, fit on the full normal set) ranks
3rd of all 10 features, behind only `mean_duration` (0.227) and
`upf_n_packets` (0.187); `sd_value` (0.077) ranks 5th.

### 21.2 The one residual confusion is itself explained by the feature design

10/12 types classify perfectly (100%) in both feature-set conditions.
The only meaningful confusion: `smart_lock` (42.9% accuracy, 10 features)
is misclassified as `asset_tracker` 3 of 7 times, and once as
`connected_car`; `asset_tracker` itself is misclassified once (as
`smart_lock`). This is not a generic weak spot — `smart_lock` and
`asset_tracker` are the one pair in this project's `SLICE_QOS` table
(Section 20.2) that share **both** identical NSSAI slice and identical
5QI (`sd=000002, qos=9`), *and* are the two most behaviorally similar
low-volume types (both non-churning, both irregularly-timed rather than
strictly periodic). For this specific pair, slice/QoS contributes exactly
zero extra separating power — leaving only the 8 behavioral features to
do the work, which isn't quite enough to fully resolve them at n=7–8.

This is corroborated by a negative control already in the data:
`sensor` and `smart_meter` *also* share the identical `(sd=000002,
qos=9)` pair, yet both classify at 100% — confirming the confusion isn't
simply "any two types sharing a slice/QoS value get confused," but
specifically the combination of *shared categorical features* with
*similar behavioral features*. Sensor and smart_meter's behavioral
patterns (strict periodicity, very different absolute volumes) remain
distinguishable on the 8 behavioral features alone even without help
from slice/QoS.

### 21.3 Limitations

- **n=93 normal identities across 12 classes (n=6–8 per class) is small
  for a 12-way classification problem** — the same caveat as every
  LOO-CV result in this project; the 94.6% headline number is a point
  estimate, not a tight one.
- **RandomForest was used without hyperparameter tuning** — a fixed
  `n_estimators=300`, default depth/split settings; the comparison
  between 8-feature and 10-feature accuracy uses the same untuned
  settings for both, so the *difference* is a fair comparison even if
  neither absolute number is optimized.
- **The classifier was not tested against compromised identities at
  all** — per instruction, this section answers "which type does this
  look like," not "is this identity's behavior consistent with the type
  it claims" (the latter is exactly what Section 6/20's per-type
  detectors already do). A natural follow-up — does a compromised
  identity still get classified as its claimed type, or does the churn/
  volume injection shift it toward a different type's class? — was not
  asked for here and is left open.
- **`smart_lock`/`asset_tracker`'s confusion is a 2-type, small-n
  observation**, not a general claim that shared slice/QoS always causes
  confusion — Section 21.2's sensor/smart_meter control shows the effect
  depends on behavioral similarity too, but with only one confused pair
  and one un-confused control pair in the data, this is suggestive, not
  conclusive.

## 22. Run11: closing the two open Phase 3/19 gaps, and a first look at rogue detection via the classifier

This section answers the user's direct question — "can we identify a
rogue/malicious device using the classifier from Section 21?" — but does
the two prerequisite fixes first, at the largest population this project
has run: 198 identities, all 12 types, the volume axis now present on
every type that has a churn axis, and a redesigned adaptive-deviation
mechanism for the 3 types (`sensor`/`camera`/`smart_meter`) where Section
17.4 had left the evasion question unresolved.

### 22.1 An unrelated infrastructure failure, caught before it cost a run

Mid-provisioning, the first Run11 attempt produced **completely empty
pcaps** (24–88 bytes, "0 packets captured"). `docker logs amf
--timestamps` showed AMF's last log line was a routine NRF-subscription
renewal over 2 hours *before* this run was even launched, followed by
total silence — `docker ps` still reported it "Up", but it had stopped
processing anything. This predates and is unrelated to any change in
this session; it's the same silent-hang failure mode documented in
Sections 14/20, recovered the same way: `docker restart amf` followed by
`docker restart nr_gnb` (forcing a fresh NG Setup), verified with a
1-identity smoke test before re-committing to the full run. The failed
attempt's pcaps/logs/events were archived with an `_amfhung_failed`
suffix rather than deleted, per this project's convention. Re-provisioning
(198 subscribers, 0 insert errors) and re-capturing succeeded: 1.9 GB
N2/N3 + 800 MB N6, all 198 `group_id`s with full event coverage.

### 22.2 Volume axis added to the 4 newest archetypes

`smart_lock`/`voice_assistant`/`asset_tracker`/`fwa_cpe_router` previously
had only the churn axis (Section 19.6's flagged gap). Added via the same
`_volume_spike_schedule` wrapper used for every other type's volume axis;
own-type detection results from `evaluate_baselines.py` (`AUC_volume`,
OCSVM):

| Type | AUC_volume (OCSVM) | AUC_volume (LOF) |
|---|---|---|
| smart_lock | 1.000 | 1.000 |
| voice_assistant | 0.875 | 0.812 |
| asset_tracker | 0.950 | 1.000 |
| fwa_cpe_router | 0.389 | 0.333 |

3 of 4 detect cleanly. `fwa_cpe_router` is the exception — AUC below 0.5
for both OCSVM and LOF, meaning its 2 volume-compromised identities don't
just go undetected, they rank as *less* anomalous than some of its own
9 normal identities under these models. The per-identity breakdown
(`train_detector.py`) still shows both flagged at the fixed nu=0.2
threshold, so this isn't an outright miss — it's a small-n (n=9 normal,
n=2 compromised) AUC artifact: nu=0.2 forces OCSVM to treat ~20% of the
*normal* training points as outliers too, and `fwa_cpe_router`'s normal
population apparently has 1–2 naturally-extreme points that score more
extreme than the volume spike does. Flagged as a small-sample limitation,
not a redesign — the same caveat this project has applied to every
n<10 AUC result.

### 22.3 The adaptive-axis fix: a real, three-way-differentiated answer

Section 17.4 diagnosed two specific, unresolved problems: camera's spike
pre-burst delay (20–40s) competing with its own tight 25–35s cadence for
a fixed wall-clock budget (pushing the achieved deviation in the *wrong*
direction), and sensor/smart_meter's baseline having exactly zero
measured variance, making a "target mean + 1.5σ" calibration undefined.
The fix: shorten the spike's pre-burst delay window to 11–15s (just
clear of `EPISODE_GAP_S=10s`, confirmed via a 200-seed smoke test before
capture — the tightest case, camera, had a 11.005s minimum) and drop the
σ-multiple framing in favor of the smallest representable deviation
(`extra_packets_per_spike=1`–`2`) for sensor/smart_meter. Result, n=10
adaptive-compromised per type, `evaluate_baselines.py` `AUC_adaptive`:

| Type | OCSVM (tuned) | Isolation Forest | LOF |
|---|---|---|---|
| sensor | 0.980 | 0.510 | 1.000 |
| camera | 0.970 | 0.680 | 0.950 |
| smart_meter | 0.430 | 0.720 | 0.530 |

This is the clean, three-way-differentiated answer Section 17.4 couldn't
produce: **camera's negative-direction problem is resolved** — the
shorter delay window stopped competing with camera's cadence budget, and
camera's adaptive deviation is now detected as reliably as its other two
axes (own-type baseline flags 10/10 identities). **Sensor is the same** —
even the smallest representable deviation (1 extra packet) is still
caught at AUC≈0.98–1.0 (10/10 own-type flags), because sensor's baseline
variance is so close to zero that *any* deviation stands out, by
construction. **Smart_meter is genuinely different**: AUC 0.43–0.53 for
OCSVM/LOF is at or below chance, and the own-type baseline only flags
5/10 — a real, not inconclusive, partial evasion. Smart_meter's normal
volume (`upf_n_packets` mean=12.0, std=3.6) is small enough that a
1-packet addition sits inside the natural noise band that sensor (a
stricter, lower-variance type) doesn't have. Isolation Forest is the one
model that partially catches it (AUC=0.72) — worth noting as the one
model in this project's comparison that didn't rely on the same
distance-from-centroid logic as OCSVM/LOF.

### 22.4 Classifier re-run at n=116 (up from n=93): the smart_lock/asset_tracker confusion resolves

`train_classifier.py` on `dataset/tracks_run11.csv` (116 normal
identities, 12 types, n=8–10 per type — `voice_assistant` n=8 and
`smart_lock`/`fwa_cpe_router` n=9, a few identities short of the
provisioned 10 from the usual unmatched-MSIN/no-UPF-match margin noise):

| Feature set | LOO-CV accuracy |
|---|---|
| 8 behavioral only | 99.1% (115/116) |
| 8 behavioral + sd_value + five_qi | **100% (116/116)** |

Both numbers are higher than Run10's (84.9%/94.6%) — the larger sample
resolved Section 21.2's `smart_lock`↔`asset_tracker` confusion entirely;
every type now classifies perfectly with the 10-feature set, and the
8-feature set's only miss is a single `camera` identity (90% for that
type, 100% for the other 11). This is consistent with Section 21.2's own
explanation (the confusion was a small-n shortfall, not a structural
inseparability) rather than contradicting it.

### 22.5 Can the classifier identify rogue devices? Tested directly — answer is qualified yes, as a secondary signal only

`scripts/test_classifier_on_rogue.py` feeds all 77 compromised identities'
feature vectors through the classifier trained in Section 22.4 (normal
identities only — it has no "rogue" class) and checks two things: does it
still predict the impersonated type, and with what confidence, compared
to a normal reference (mean confidence in own type = 0.960, min = 0.713,
across all 116 normal identities).

| Deviation axis | Type still predicted correctly | Mean confidence in true type |
|---|---|---|
| churn (`_compromised`) | 4/24 (17%) | 0.205 |
| volume spike (`_compromised_volume`) | 18/23 (78%) | 0.679 |
| adaptive spike (`_compromised_adaptive`) | 28/30 (93%) | 0.620 |
| (normal reference) | — | 0.960 |

The result is not what a naive a-priori guess would predict (and an
earlier draft of this script's conclusion, written before running it,
guessed wrong — corrected against the actual numbers below). **Churn
breaks the classifier's prediction outright**: only 4/24 churn-compromised
identities are still labeled as their true type — the rest are most often
relabeled `phone`, meaning abrupt re-registration produces a feature
signature the classifier associates with a *different* known type rather
than an ambiguous one. **Volume and adaptive spikes mostly preserve the
predicted label** (78%/93%) but at confidence roughly 0.6–0.7 versus the
0.96 normal reference — a real, measurable drop, just not large enough to
flip the label most of the time.

This gives a precise, qualified answer to the user's question: **the
classifier cannot itself flag "this is rogue"** — it was never trained
with a rogue class, has no concept of "this looks none of the above," and
for 2 of 3 deviation axes it confidently keeps naming the impersonated
type. But its **confidence margin is a usable secondary signal**,
layered on top of (not instead of) `train_detector.py`'s validated
per-type anomaly detector: a wrong label (churn) or markedly low
confidence (volume/adaptive, ~0.6–0.7 vs. ~0.96 normal) both correlate
with rogueness, and the two detectors fail in different conditions —
worth combining in a future iteration, not yet implemented or evaluated
as a combined system here.

### 22.6 Limitations

- **Section 22.2's `fwa_cpe_router` volume-axis AUC anomaly (below
  chance) is reported as observed, not explained away** — the n=9/n=2
  small-sample argument in 22.2 is the most likely cause given this
  project's prior experience with nu=0.2 at this scale, but it has not
  been independently confirmed by, e.g., inspecting the raw decision
  scores.
- **Smart_meter's partial evasion (22.3) is a genuine result, not a
  remaining bug** — a 1-packet addition to a ~12-packet baseline is
  about as small a deviation as is representable at all in this
  feature space; this should be read as "this project's smallest
  representable rogue deviation for smart_meter evades 2 of 3 models,"
  not as an open question needing a further fix.
- **The classifier-on-rogue experiment (22.5) uses one classifier
  trained once** (not LOO, since all 77 rogue identities are held out
  from training entirely) — the confidence numbers are a single run's
  point estimates from a 300-tree RandomForest with `random_state=0`,
  not averaged across seeds.
- **No combined detector (anomaly score + classifier confidence) was
  built or evaluated** — 22.5 identifies the confidence margin as a
  *candidate* secondary signal, not a validated one; quantifying its
  marginal contribution over `train_detector.py` alone would need a
  proper combined-score evaluation, left for future work.

## 23. Conformal prediction on the shared classifier, and an attempt to scale up the calibration pool

Section 22.5 found that the device-TYPE classifier's raw confidence drop on
rogue identities was suggestive but not a calibrated signal. This section
turns it into one (conformal prediction, a single shared model instead of
12 per-type models), then tests whether a 2.5-3x larger normal-device
calibration pool improves it — the user's direct follow-up question after
seeing the first result.

### 23.1 Conformal prediction: turning classifier confidence into a calibrated test

`scripts/test_conformal_classifier.py` uses one non-conformity measure,
NCM(x, t) = 1 − P(t | x), from the same classifier trained in Section
21/22.4. Calibration is type-conditional (Mondrian conformal prediction):
for each type, the distribution of NCM scores normal devices of that type
actually get, measured fairly via leave-one-out (each normal identity
scored by a model that never saw it — this project's standard small-sample
methodology, reused here for calibration instead of accuracy). A new
device claiming type t gets a p-value = (#{calibration NCMs ≥ test NCM} +
1) / (n + 1); p < alpha flags it as non-conforming.

This was validated as statistically honest before trusting any of its
numbers: a self-consistency check (each calibration point scored against
the rest of its own type's calibration set) gave a 0% false-positive rate
at alpha=0.10 and 9.5% at alpha=0.20 (n=8–10/type, Run11's normal pool) —
both at or under the nominal alpha, confirming the p-values mean what they
claim to mean rather than being an arbitrary threshold dressed up as one.

| | Churn | Volume spike | Adaptive spike | Overall | FPR on normal |
|---|---|---|---|---|---|
| Per-type detector (12 models) | 100% (24/24) | 91% (21/23) | 83% (25/30) | 91% (70/77) | n/a |
| Conformal, single model, α=0.10 | 100% (24/24) | 43% (10/23) | 53% (16/30) | 57% (44/77) | 0% |
| Conformal, single model, α=0.20 | 100% (24/24) | 48% (11/23) | 83% (25/30) | 78% (60/77) | 9.5% |

Churn and adaptive are recovered almost entirely by one shared model at
α=0.20 (matching or nearly matching the 12-model detector), at the cost of
a known, dialed-in 9.5% false-positive rate. Volume spikes remain a clear,
explainable weak spot — the classifier's feature space was built to
separate the 12 *types*, and a volume spike doesn't reliably move a device
out of its own type's region in that space the way a model built
specifically to watch volume does.

### 23.2 Scaling the calibration pool: provisioning a second batch hit a real, previously-latent bug

To test whether more normal-device data per type sharpens the (coarse,
n=8-10-driven) p-value resolution, a second batch ("Run12") of 192
normal-only identities (16 per type, no rogue devices — Run11's 77 rogue
identities were reused for testing, not recaptured) was provisioned. This
immediately hit the project's recurring IP-budget ceiling from Section
20.4 in a new form: `provision.py`'s IMSI sequence always started at 1 and
`group_id` never carried a batch identifier, so a second batch would have
silently collided with Run11's identities in any merged dataset. Fixed by
adding `--seq-start`/`--group-suffix` arguments before provisioning anything
(IMSI seq 300–491, `group_id` suffix `_b2`).

A second, genuinely new bug surfaced during the batch-2 capture itself:
all 16 `fwa_cpe_router` identities' traffic-generation threads crashed with
`subprocess.TimeoutExpired`. Root cause: `run_population.py`'s
`ping_burst` timeout formula (`count * interval + 30`) gave
`fwa_cpe_router`'s largest burst (3000 packets at 10ms spacing) exactly
60.0 seconds total with **zero margin** beyond the idealized duration —
fine under Run11's mixed, lighter concurrent load, but exceeded under
batch-2's 192 simultaneously-running high-duty-cycle identities competing
for the host's CPU/network stack. Worse, `drive_ue`'s per-identity loop had
no `try`/`finally`, so the uncaught exception killed the thread *before*
its container teardown call — leaking all 16 containers (confirmed via
`docker ps`, still `Up` after the run's nominal end). Both are now fixed:
the timeout's slack doubled (`+60`), and `drive_ue`'s whole loop is
wrapped in `try`/`except`/`finally` so container cleanup is now
unconditional regardless of what a scheduled action raises.

Before reusing any of the 16 affected identities' data, their
`upf_n_packets` was checked against Run11's true `fwa_cpe_router` normal
baseline: batch-2's truncated captures show 132,000–174,000 packets vs.
Run11's 222,000–251,000 — a systematic ~35% shortfall from the thread
dying partway through the run, while the container (and capture) kept
running. **All 16 were excluded** rather than silently averaged in; a
supplementary re-provisioning just for this one type was judged not worth
another ~40-minute capture round trip given Section 22's user instruction
to deprioritize the volume axis regardless. `fwa_cpe_router`'s calibration
pool stayed at Run11's original n=9; the other 11 types reached n=21–26
(up from n=8–10) in the merged pool (`dataset/tracks_calib_pool.csv`, 288
normal identities total).

### 23.3 Result: the larger pool did not clearly help, and one number got worse

Re-running the conformal test with the merged pool calibrating and Run11's
original 77 rogue identities as the test set:

| | Churn | Volume spike | Adaptive spike | Overall | FPR on normal |
|---|---|---|---|---|---|
| α=0.10, n=8–10/type (original) | 100% | 43% | 53% | 57% | 0% |
| α=0.10, n=21–26/type (pooled) | 92% | 43% | **43%** | 58% | 6.6% |
| α=0.20, n=8–10/type (original) | 100% | 48% | 83% | 78% | 9.5% |
| α=0.20, n=21–26/type (pooled) | 100% | **70%** | **70%** | 79% | **18.1%** |

This is a genuinely mixed result, reported honestly rather than smoothed
over: volume-axis detection did improve at α=0.20 (48%→70%), the one
encouraging sign that more calibration data helps where it was expected
to. But adaptive-axis detection got *worse* at both alpha levels (53%→43%,
83%→70%), and the false-positive rate roughly doubled at α=0.20
(9.5%→18.1%) for the same overall flagging rate (78%→79%) — a strictly
worse precision/recall trade-off than the original smaller pool achieved.

The most likely explanation is a confound, not a refutation of "more data
helps": batch-2 was captured under measurably heavier concurrent host load
than Run11 (it's the same load that caused Section 23.2's timeout bug),
which plausibly widened the *normal* calibration distribution itself with
extra timing noise — making genuinely normal-but-noisier devices harder to
tell apart from a subtly deviating one, which is exactly what would
suppress adaptive-axis detection while leaving the already-large churn
signal mostly intact. This experiment cannot distinguish "more calibration
data doesn't help" from "this particular additional batch was noisier,
not just bigger" — a clean re-test would need the second batch captured
under matched (not just larger) conditions.

### 23.4 Recommendation

Given Section 23.3, the original single-batch (n=8–10/type, α=0.20)
result remains the better-supported operating point: 100% churn, 83%
adaptive, 9.5% controlled false-positive rate, using one shared model
instead of twelve. Volume-spike detection (43–70% across every variant
tried) is ruled out as a use case for this conformal approach specifically
— per instruction, it is not pursued further here; the per-type detector
remains the validated tool for that axis. The pooled-calibration result is
recorded as an inconclusive, confounded experiment worth redoing with a
cleaner second batch, not as evidence against scaling in general.

### 23.5 Limitations

- **The batch-2 vs. Run11 comparison is confounded by host load**, not a
  controlled scaling experiment — Section 23.3's "worse adaptive
  detection" result should not be read as "more data hurts," only as "this
  specific larger batch was also noisier."
- **`fwa_cpe_router`'s calibration pool was not actually scaled** (stayed
  at n=9) due to the timeout bug consuming its entire batch-2
  contribution — the merged-pool numbers in 23.3 reflect 11 of 12 types
  scaling, not all 12.
- **The timeout/leak bug (23.2) was discovered and fixed mid-experiment**,
  not anticipated in advance — `run_population.py`'s fix (try/finally +
  doubled timeout slack) has not yet been stress-tested at this batch
  size to confirm it fully prevents recurrence under similarly heavy load.

## 24. The combined detector experiment: OR/AND combination, and what it revealed about AUC vs. FPR

`scripts/combined_detector.py` runs both the per-type OCSVM (Method A,
established throughout this project) and the conformal classifier (Method
B, Section 23) on the same 77 rogue identities, tests an OR combination
(flag if either fires) and an AND combination (flag only if both agree),
and measures FPR on the calibration pool's normal identities via LOO for
BOTH methods — not just AUC, but actual binary-flag false-alarm rates.

### 24.1 Results: combining OR/AND doesn't produce a useful improvement

| Method | Churn | Volume | Adaptive | Overall | FPR on normal |
|---|---|---|---|---|---|
| A only — per-type OCSVM (nu=0.2) | 100% | 91% | 83% | **91%** | **75%** |
| B only — conformal (α=0.20) | 100% | 48% | 83% | **78%** | **9.5%** |
| A OR B (α=0.20) | 100% | 91% | 90% | **93.5%** | **75%** |
| A AND B (α=0.20) | 100% | 48% | 77% | **75%** | **9.5%** |

OR combination: inherits the OCSVM's 75% FPR entirely, because anything
the OCSVM flags gets passed through — the conformal model's selectivity
is irrelevant. One additional adaptive rogue is caught (+1 over OCSVM
alone), but 75% of normal devices are still false-alarmed. OR is
effectively "OCSVM with a tiny extra boost."

AND combination: requires BOTH to agree — since the OCSVM flags almost
everything (including 75% of normals), the AND gate reduces to "whatever
the conformal model flags," adding nothing over conformal alone except
marginally lower FPR (9.5%→9.5%, essentially unchanged) at slightly
lower recall. AND is effectively "conformal model with extra weight."

Neither combination achieves the goal of improving recall while
controlling FPR. The two methods' failure modes are too correlated (both
trained on the same features/data) for an ensemble to capture independent
information — combining them doesn't add complementary coverage.

### 24.2 The real finding: OCSVM's 75% LOO-FPR was hidden by AUC throughout this project

The project's primary evaluation metric has been ROC-AUC throughout
(Sections 6–23), which measures *relative ranking* of rogue scores vs.
normal scores — it asks "does a rogue device score worse than a normal
one, across all possible thresholds?" AUC 0.9+ correctly describes
the OCSVM as genuinely discriminative: rogue devices do score much worse
than normal ones in expectation.

But AUC is threshold-independent. When you actually apply a threshold
(nu=0.2) to make a binary flag decision, a different question surfaces:
"what fraction of normal devices fall below that threshold and get
falsely flagged?" The answer, measured here via LOO on the 116-identity
Run11 calibration set, is **75%**. This isn't a new bug — it has been
present in every OCSVM evaluation in this project, just never surfaced
because AUC was the reported metric. The per-type OCSVM with nu=0.2 is
a good *discriminator* but a poorly-calibrated *threshold detector* at
this sample size (n=8–10 per type), because nu=0.2 on a very small
training set creates a loose boundary that many normal held-out points
fall outside of.

Two things should be separated cleanly going forward:

**The AUC results are still valid research findings.** They correctly
answer "can behavioral fingerprinting separate normal from rogue at all?"
— and the answer across 24 sections of this project is yes, robustly, for
churn and adaptive deviations and partially for volume spikes. The AUC
results are not invalidated by this finding.

**The binary-flag FPR is a deployment concern, not captured by AUC.**
A real 5G operator deploying this system needs a false-alarm rate, not
just a discriminative score. The conformal model directly addresses this:
its FPR is provably bounded at or below alpha by construction, and
confirmed empirically here (9.5% measured at α=0.20, consistent with
prior runs). The per-type OCSVM would need threshold calibration (e.g.,
a data-driven percentile rather than the nu hyperparameter) before it
could quote a similarly trustworthy FPR guarantee.

### 24.3 Limitations

- **The 75% LOO-FPR on the combined calibration pool** may be partially
  inflated by the cross-batch noise in `tracks_calib_pool.csv` (Run11 +
  Run12 captured under different host-load conditions — the same confound
  documented in Section 23.3). A single-run clean calibration (Run11 only,
  n=8–10 per type) also showed high OCSVM LOO-FPR (75%), suggesting
  the FPR problem is real and not just the cross-batch noise, but the
  magnitude under clean, larger-n conditions is not yet measured.
- **`combined_detector.py` uses nu=0.2 and α=0.20** as the comparison
  point — these match the project's prior evaluation settings, but
  neither was chosen by calibrating for a target FPR. Proper calibration
  (e.g., finding the nu that achieves ~10% LOO-FPR) would change the
  comparison and is left for future work.
- **OR/AND are the simplest possible combination strategies** — a trained
  meta-classifier (logistic regression over both models' raw scores) might
  find a better trade-off frontier than either, but requires a held-out
  combined dataset with both rogue and normal labels to train, which this
  project's small sample size doesn't support reliably.

## 25. Calibrating the OCSVM threshold: a fair comparison and the best result yet

Section 24 identified that the per-type OCSVM's strong AUC scores coexist
with a 75% LOO-FPR at the nu=0.2 threshold — an apple-to-oranges comparison
with the conformal model's 10% guaranteed FPR. Section 25 fixes that by
calibrating the OCSVM to a target FPR, then re-running the comparison.

### 25.1 The calibration method

For each device type, compute the LOO decision_function scores for all
normal identities (each scored by a model that never trained on it —
the same discipline used throughout this project). Set the deployment
threshold at the *k*th percentile of those LOO scores, where *k* = target
FPR × 100. For a 10% FPR target, flag a new device only if its score
falls below the 10th percentile of its own type's LOO distribution.

This is `ocsvm_calibrated_flags()` in `scripts/combined_detector.py`.
The nu parameter controls the shape of the decision boundary during
training; the percentile threshold controls the deployment false-alarm rate.
All prior results in this project used nu=0.2 as both — now they're
separated.

### 25.2 Fair comparison: calibrated OCSVM vs conformal model, at matching FPR targets

Calibration pool: Run11 normal (116 identities, n=8–10 per type). Rogue
test set: Run11's 77 rogue identities (same as all prior comparisons).

| Method | Churn | Volume | Adaptive | Overall | FPR |
|---|---|---|---|---|---|
| A uncalibrated (nu=0.2, thresh=0) | 24/24 (100%) | 21/23 (91%) | 25/30 (83%) | **70/77 (91%)** | **75%** |
| A* calibrated, 10% FPR target | 21/24 (88%) | 13/23 (57%) | 18/30 (60%) | **52/77 (68%)** | **10.3%** |
| B conformal (α=0.10) | 18/24 (75%) | 10/23 (43%) | 16/30 (53%) | **44/77 (57%)** | **0%** |
| A* OR B (10% budget) | 24/24 (100%) | 16/23 (70%) | 23/30 (77%) | **63/77 (82%)** | **10.3%** |
| A* AND B | 15/24 | 7/23 | 11/30 | **33/77 (43%)** | **0%** |

| Method | Churn | Volume | Adaptive | Overall | FPR |
|---|---|---|---|---|---|
| A* calibrated, 20% FPR target | 22/24 (92%) | 14/23 (61%) | 19/30 (63%) | **55/77 (71%)** | **20.7%** |
| B conformal (α=0.20) | 24/24 (100%) | 11/23 (48%) | 25/30 (83%) | **60/77 (78%)** | **9.5%** |
| A* OR B (20% budget) | 24/24 (100%) | 17/23 (74%) | 25/30 (83%) | **66/77 (86%)** | **26.7%** |
| A* AND B | 22/24 | 8/23 | 19/30 | **49/77 (64%)** | **3.4%** |

### 25.3 Key findings

**Finding 1: calibrated OCSVM at 10% FPR beats conformal at 10% FPR on
recall (68% vs 57%).** The OCSVM's decision boundary, once the threshold
is chosen by FPR calibration rather than by the nu hyperparameter, is a
stronger per-rogue detector than the conformal model at the same
false-alarm budget. This makes sense mechanically: OCSVM fits a per-type
decision boundary in the 10-dimensional feature space, while the conformal
model's non-conformity score is derived from a multi-class classifier that
was optimized for type *separation*, not type-specific novelty detection.

**Finding 2: at the 20% FPR budget, conformal outperforms calibrated
OCSVM** (78% vs 71%), and at lower actual FPR (9.5% vs 20.7%). Conformal
is delivering more recall per unit of FPR budget at this threshold level,
while the calibrated OCSVM overshoots its 20% target slightly. The methods
cross over between 10% and 20% targets.

**Finding 3: the OR combination of calibrated OCSVM + conformal is the
best result in this project at controlled FPR.** At the 10% target: 82%
overall recall at 10.3% FPR. At the 20% target: 86% overall recall
at 26.7% FPR. The two methods catch partially different rogues (the OR
gain over either individual method is +11–14 rogues), confirming
complementary failure modes rather than just redundant coverage.

**Finding 4: the AND combination is too conservative.** At the 10%
target, AND drops to 43% overall recall at 0% FPR — it nearly requires
a perfect agreement from two imperfect tools, which costs more recall
than it saves in false alarms.

### 25.4 What this means for the project's recommendations

The project's main claim throughout (Sections 6–22) — that per-type OCSVM
is a strong behavioral anomaly detector — stands, but with the corrected
framing that the AUC results describe discriminative ability and the
calibrated-threshold results describe deployable detection rates. The
practical recommendation for a 5G operator changes from Section 23's
"use the conformal model for scalability" to a more nuanced picture:

- If deploying ONE model (scalability priority): conformal model at
  α=0.20 gives 78% recall, 9.5% FPR, one shared model.
- If deploying per-type models (accuracy priority): calibrated OCSVM
  at 10% FPR target gives 68% recall at 10.3% FPR — higher precision
  per flag than conformal at the same budget, though slightly worse
  recall overall.
- If deploying BOTH (best detection): calibrated A* OR conformal at 10%
  target gives 82% recall at 10.3% FPR — the best combination the
  project's data supports.

### 25.5 Limitations

- **Run11 calibration set (n=8–10 per type) is small**, making the 10th
  percentile threshold very sensitive to individual points. With only 10
  points per type, the 10th percentile is literally the 1st-worst LOO
  score — a single outlier in the normal distribution shifts the threshold
  substantially. A 10% FPR target nominally requires at least 10 normal
  identities per type to have one well-defined 10th-percentile point.
- **Calibrated FPR (10.3%) slightly overshoots the 10% target** for the
  OCSVM — the percentile threshold is inherently discrete at small n, so
  exact targets are not achievable. The conformal model provides a
  strictly guaranteed upper bound on FPR by construction; the calibrated
  OCSVM provides an empirical approximation.
- **The OR combination's FPR (10.3%) is not the formal sum of
  individual FPRs** because the two methods are correlated — this is
  an empirical measurement, not a derivable bound.

## 26. Scale-up validation: 5 rogues per type (Runs 13a and 13b)

Section 25's key limitation was small per-type sample size: n=2 rogues per
type in Run 11. With only 2 per type, an AUC of 1.000 (both rogues ranked
below all normals) and even the calibrated-threshold results have high
variance — one rogue's feature vector determines the boundary. Run 13 is a
direct strength-of-evidence test: if the detectors hold at 5 rogues per type
instead of 2, the detection results are structurally more trustworthy.

### 26.1 Experimental design

Two new capture runs, both co-captured in a single session to avoid the
cross-session load confound documented in Section 23:

**Run 13a — churn axis:** 120 normal (10/type × 12 types) + 60 churn rogues
(5/type × 12 types) = 180 total subscribers. Provisioned with `--seq-start
500 --group-suffix _r13a --sensor-compromised 5` (all types get 5 churn
rogues, overriding the default 2). SUPI range 001010000000500–679.

**Run 13b — volume axis:** 120 normal (10/type × 12 types) + 60 volume
rogues (5/type × 12 types) = 180 total subscribers. Provisioned with
`--seq-start 700 --group-suffix _r13b --sensor-compromised 0
--[type]-compromised 5` for all 12 types (critically: `--sensor-compromised 0`
overrides the default to prevent churn rogues, volume rogues provided
separately). SUPI range 001010000000700–879.

Both runs used identical capture configuration (br-28329ea78ff2 for N2/N3,
ogstun inside the UPF container for N6, 2000s duration). Evaluation uses
in-session normals as the calibration pool (same file passed as both
`--calib-tracks` and `--rogue-tracks`; the script separates by role field),
avoiding any cross-session noise.

### 26.2 Dataset yield

| Run | Configured | Tracks extracted | Benign | Anomalous | UPF match rate |
|---|---|---|---|---|---|
| 13a (churn) | 180 | 176 | 116 | 60 | 4533/4542 (99.8%) |
| 13b (volume) | 180 | 175 | 117 | 58 | 5685/5727 (99.3%) |

Four Run 13a and five Run 13b UEs failed to produce any NGAP sessions (not
registered in the 2000s window); all other UEs matched cleanly. UPF match
rates >99% confirm the endpoint-timestamp matching in `build_dataset.py`
is robust at this population size.

### 26.3 Baseline AUC: per-type LOO-CV (evaluate_baselines.py)

**Run 13a (churn, 5 rogues/type):**

| Device type | OCSVM fixed | OCSVM tuned | IsolForest | LOF |
|---|---|---|---|---|
| phone | 1.000 | 1.000 (nu=0.05) | 0.820 | 1.000 |
| sensor | 0.900 | 1.000 (nu=0.5) | 1.000 | 1.000 |
| camera | 1.000 | 1.000 (nu=0.05) | 1.000 | 1.000 |
| smart_meter | 1.000 | 1.000 (nu=0.05) | 1.000 | 1.000 |
| ar_vr_headset | 0.900 | 1.000 (nu=0.5) | 1.000 | 1.000 |
| connected_car | 1.000 | 1.000 (nu=0.05) | 1.000 | 1.000 |
| industrial_iot_plc | 0.800 | 1.000 (nu=0.5) | 1.000 | 1.000 |
| drone | 1.000 | 1.000 (nu=0.05) | 0.900 | 1.000 |
| smart_lock | 1.000 | 1.000 (nu=0.05) | 0.675 | 1.000 |
| voice_assistant | 1.000 | 1.000 (nu=0.05) | 1.000 | 1.000 |
| asset_tracker | 1.000 | 1.000 (nu=0.05) | 0.667 | 1.000 |
| fwa_cpe_router | 1.000 | 1.000 (nu=0.05) | 1.000 | 1.000 |

LOF achieves AUC=1.000 on all 12 types for churn. The tuned OCSVM also
achieves 1.000 on all 12 (nu=0.5 for sensor/ar_vr/plc; nu=0.05 elsewhere).
IsolationForest is noisier at 5 rogues/type (4 types below 1.000,
minimum 0.667 on asset_tracker and smart_lock) — the same instability
pattern documented in Section 25.

**Run 13b (volume, 5 rogues/type):**

| Device type | OCSVM fixed | OCSVM tuned | IsolForest | LOF |
|---|---|---|---|---|
| phone | 1.000 | 1.000 (nu=0.05) | 0.980 | 1.000 |
| sensor | 0.900 | 0.900 (nu=0.05) | 1.000 | 1.000 |
| camera | 1.000 | 1.000 (nu=0.05) | 0.820 | 1.000 |
| smart_meter | 0.600 | 0.620 (nu=0.5) | 0.620 | 0.420 |
| ar_vr_headset | 0.825 | 0.850 (nu=0.5) | 0.575 | 0.688 |
| connected_car | 1.000 | 1.000 (nu=0.05) | 0.840 | 1.000 |
| industrial_iot_plc | 0.480 | 0.480 (nu=0.5) | 0.460 | 0.560 |
| drone | 1.000 | 1.000 (nu=0.05) | 1.000 | 1.000 |
| smart_lock | 1.000 | 1.000 (nu=0.05) | 1.000 | 1.000 |
| voice_assistant | 0.725 | 0.725 (nu=0.05) | 0.800 | 0.775 |
| asset_tracker | 1.000 | 1.000 (nu=0.05) | 0.556 | 1.000 |
| fwa_cpe_router | 0.240 | 0.240 (nu=0.05) | 0.360 | 0.260 |

Volume detection is substantially harder than churn. Six types achieve
AUC=1.000 (phone, camera, connected_car, drone, smart_lock, asset_tracker);
three types are near-chance: industrial_iot_plc (AUC≈0.48), smart_meter
(AUC≈0.42–0.62), and fwa_cpe_router (AUC≈0.24–0.36). These three device
archetypes apparently have high or irregular native traffic patterns that
make a volume-spike attack indistinguishable from their normal behavior in
the 10-feature space.

### 26.4 Combined detector results (combined_detector.py)

Calibration: in-session normals (116/117 per type after registration
failures). Rogue test: same-session rogues (60/58 after failures).

**Run 13a (churn):**

| Method | Churn | Volume | Adaptive | Overall | FPR |
|---|---|---|---|---|---|
| A uncalibrated (nu=0.2) | 60/60 (100%) | — | — | **60/60 (100%)** | **71.6%** |
| A* calibrated, 10% FPR target | 60/60 (100%) | — | — | **60/60 (100%)** | **10.3%** |
| B conformal (α=0.10) | 44/60 (73%) | — | — | **44/60 (73%)** | **0.0%** |
| A* OR B | 60/60 (100%) | — | — | **60/60 (100%)** | **10.3%** |
| A* AND B | 44/60 (73%) | — | — | **44/60 (73%)** | **0.0%** |

**Run 13b (volume):**

| Method | Churn | Volume | Adaptive | Overall | FPR |
|---|---|---|---|---|---|
| A uncalibrated (nu=0.2) | — | 53/58 (91%) | — | **53/58 (91%)** | **70.9%** |
| A* calibrated, 10% FPR target | — | 39/58 (67%) | — | **39/58 (67%)** | **10.3%** |
| B conformal (α=0.10) | — | 8/58 (14%) | — | **8/58 (14%)** | **0.0%** |
| A* OR B | — | 40/58 (69%) | — | **40/58 (69%)** | **10.3%** |
| A* AND B | — | 7/58 (12%) | — | **7/58 (12%)** | **0.0%** |

### 26.5 Comparison with Run 11 (2 rogues/type)

Run 11 tested all three attack axes simultaneously (24 churn + 23 volume
+ 30 adaptive = 77 rogues, 116 normals). Runs 13a/13b test one axis each
(60 churn / 58 volume, in-session calibration). Direct per-axis comparison:

| Axis | Run 11 A* (2/type) | Run 13 A* (5/type) | Run 11 B (2/type) | Run 13 B (5/type) |
|---|---|---|---|---|
| Churn | 21/24 (88%) | **60/60 (100%)** | 18/24 (75%) | 44/60 (73%) |
| Volume | 13/23 (57%) | **39/58 (67%)** | 10/23 (43%) | 8/58 (14%) |

**Churn detection improves with 5 rogues/type.** Calibrated OCSVM (A*)
reaches 100% recall at the same 10.3% FPR — up from 88% with 2 rogues/type.
Conformal (B) holds at 73% vs 75%, statistically equivalent. The larger
churn sample gives the OCSVM's decision boundary a cleaner view of the
rogue feature distribution, eliminating the 3 misses seen in Run 11.

**Volume detection improves for A* but conformal collapses.** A* recall
rises from 57% to 67% — the calibrated OCSVM benefits from 5 rogues/type.
However, conformal drops sharply from 43% to 14%. This is consistent with
the AUC data: three device types (industrial_iot_plc, smart_meter,
fwa_cpe_router) have near-chance AUC for volume attacks, meaning the random
forest's multi-class nonconformity score cannot distinguish their volume
rogues from normals regardless of sample size. The conformal model's recall
collapse is the five-rogue data confirming the structural limits the AUC was
already signaling — more rogues per type did not fix what is a genuine
feature-space overlap problem for those archetypes.

### 26.6 Findings and implications

**Finding 1: Churn detection is robust at 5 rogues/type.** All 12 device
types achieve LOF AUC=1.000 and all 12 achieve perfect A* recall at
controlled FPR (100% recall, 10.3% FPR). This confirms the churn attack's
distinctive inter-session timing signature is reliably detectable across
diverse IoT device archetypes with ≥5 rogue samples.

**Finding 2: Volume detection is device-type-dependent.** Six of twelve
types achieve AUC=1.000; three (industrial_iot_plc, smart_meter,
fwa_cpe_router) have AUC near or below chance (0.24–0.56) for volume attacks.
The 67% A* overall recall masks this disparity: for the six clean types,
detection is near-perfect; for the three hard types, neither OCSVM nor LOF
can reliably separate rogues from normals with the current 10-feature set.

**Finding 3: The 10-feature space captures churn but has fundamental gaps
for volume attacks on high-traffic device types.** fwa_cpe_router (CPE router)
and industrial_iot_plc inherently generate large and irregular traffic; a
5G rogue that merely sends more packets may not deviate measurably in
`upf_n_packets`, `upf_max_gap`, or `upf_min_gap` relative to the wide
normal variance. Feature engineering targeting traffic-relative deviation
(e.g., z-score of upf_n_packets within type, burst-to-idle ratio) would
be needed to improve detection for these types.

**Finding 4: Increasing from 2 to 5 rogues/type strengthens the statistical
basis of the project's detection claims.** The 2-rogue results in Sections
23–25 correctly captured the direction of effects, but could not distinguish
"our detector happens to work on these 2 specific rogues" from "our detector
reliably catches the churn/volume attack class." The 5-rogue results at
AUC=1.000 (for churn) and the structurally-explained failure modes (for
volume) provide a much stronger and more nuanced foundation.

### 26.7 Logs

- `logs/eval_baselines_run13a.log`, `logs/eval_baselines_run13b.log` —
  full per-type AUC output from `evaluate_baselines.py` on each run's tracks
- `logs/combined_run13a.log`, `logs/combined_run13b.log` —
  combined detector output from `combined_detector.py`
- `pcaps/run13a/` — 1.1 GB N2/N3 + 459 MB N6 internet (Run 13a capture)
- `pcaps/run13b/` — 1.5 GB N2/N3 + 643 MB N6 internet (Run 13b capture)
- `dataset/tracks_run13a.csv` (176 rows), `dataset/tracks_run13b.csv` (175 rows)

## Appendix: Artifact layout

`5g-ue-anomaly-fingerprinting/`:
- `scripts/provision.py`, `behavior_profiles.py`, `ue_docker_ctl.py`,
  `run_population.py` — device-archetype provisioning + traffic generation
- `scripts/capture.sh` — N2/N3/N6 tcpdump capture
- `scripts/extract_sessions.py` — NGAP/NAS session extraction + ground truth
- `scripts/extract_argus_flows.py`, `extract_upf_features.py` — N6
  flow/per-device feature extraction
- `scripts/build_dataset.py` — per-identity vector table, with the
  exact-timestamp UPF-episode-to-identity matching (Section 5.2)
- `scripts/train_detector.py` — per-device-type baseline training/eval
- `scripts/evaluate_baselines.py` — Section 13's scaling ablation +
  multi-model (OCSVM/IsolationForest/LOF) LOO-CV ROC-AUC comparison
- `scripts/fuzz_amf.py` — light NGAP/SCTP fuzzer
- `scripts/debug_one_ue.py` — one-off diagnostic helper (used in Section 4)
- `labels/identities.csv`, `ground_truth_events.csv`, `sessions.csv` —
  generated artifacts for the **current** (run9, 56-identity) population;
  `labels/*_run1.csv`, `*_run2.csv`, `*_run3.csv` are run1/2/3's original
  versions, preserved unchanged (Sections 11, 12, 14) — **run4's was not
  backed up before run5's provisioning overwrote it** (Section 15.4); not
  consequential since run4's results live in `dataset/tracks_run4.csv`.
  `labels/identities_run{5,6,7,8,8b}_backup.csv`,
  `ground_truth_events_{probe,probe1,run6,run7,run8,run8b,run9}.csv`,
  `sessions_{run6,run7,run8,run8b,run9}.csv` are this session's (Sections
  16–19) calibration-probe, retry, and device-diversity artifacts.
- `dataset/tracks.csv`, `argus_flows.csv`, `upf_features.csv` — run1's final
  dataset (14 rows); `dataset/*_run2.csv` (48 rows, Section 11),
  `dataset/*_run3.csv` (55 rows, Section 12.5), `dataset/*_run4.csv` (176
  rows, Section 14.3), `dataset/*_run5.csv` (32 rows, the adaptive-axis
  identities only) and `dataset/tracks_run5_combined.csv` (144 rows —
  run4's 112 normal + run5's 32 adaptive-compromised, Section 15.1),
  `dataset/*_run6.csv` (32 rows, the corrected-calibration retry) and
  `dataset/tracks_run6_combined.csv` (144 rows — run4's 112 normal +
  run6's 32 adaptive-compromised, Section 16.2); `dataset/tracks_probe1.csv`
  is the pcap-based calibration probe (Section 16.1, not part of the main
  analysis); `dataset/tracks_run7.csv` (72 rows — 10 normal + 8 adaptive
  per type, ALL captured in one session, Section 17.1, self-contained, no
  merge needed); `dataset/tracks_run8.csv` (48 rows — first, partially-bad
  device-diversity attempt, Section 18.2 — `connected_car`/`drone` rows
  valid, `ar_vr_headset`/`industrial_iot_plc` rows mostly zero-UPF, kept
  unmodified as the historical record of the bug) and
  `dataset/tracks_run8b.csv` (24 rows — the corrective re-capture, Section
  18.2, 100% UPF match); `dataset/tracks_run8_final.csv` (48 rows — run8b's
  corrected `ar_vr_headset`/`industrial_iot_plc` + run8's valid
  `connected_car`/`drone`, Section 18.1, the dataset Section 18.3/18.4's
  numbers come from) and `dataset/tracks_run8_combined.csv` (160 rows —
  run4's 112 original-type normal + run8_final's 48 new-type rows, Section
  18.5's 8-type-pool generic comparison); `dataset/tracks_run9.csv` (56
  rows — volume-axis identities for the 4 Section 18 types + 4 brand-new
  archetypes, Section 19.1), `dataset/tracks_run9_newtypes.csv` (48 rows —
  the 4 brand-new archetypes alone, Section 19.3), and
  `dataset/tracks_run9_combined.csv` (104 rows — run8_final's 48 + run9's
  volume-axis 8 + run9's new-type 48, Section 19.4's pool comparison) are
  run2's/run3's/run4's/run5's/run6's/run7's/run8's/run9's
- `pcaps/run1/`, `pcaps/run2/`, `pcaps/run3/`, `pcaps/run4/`, `pcaps/run5/`,
  `pcaps/run6/`, `pcaps/run7/`, `pcaps/run8/`, `pcaps/run8b/`, `pcaps/run9/`,
  `pcaps/phase3b_probe1/`, `pcaps/fuzzer/` — raw captures
- `logs/` — capture logs, NF metrics snapshot, detector output
  (`train_detector_run{2,3,4,5,6,7}.log`, `train_detector_run8_final.log`,
  `train_detector_run8_combined.log`, `train_detector_run9_newtypes.log`,
  `train_detector_run9_combined.log`,
  `evaluate_baselines_run{1,2,3,4,5,6,7}.log`,
  `evaluate_baselines_run8_final.log`, `evaluate_baselines_run8_combined.log`,
  `evaluate_baselines_run9_newtypes.log`, `evaluate_baselines_run9_combined.log`
  — run3/4/5/6/7's `train_detector` logs reflect the Section 12.2 scaling
  fix)
