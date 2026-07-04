"""
Device-archetype behavioral schedules for UE fingerprinting: each profile is
a different *kind* of device (phone, IoT sensor, camera, smart meter), with
a distinct, realistic traffic signature -- not an "attack technique". The
goal is to learn what each device type's behavior normally looks like from
core-network-visible features, then detect a device whose behavior deviates
from its own claimed type's baseline.

Schedules are (delay_seconds, action) steps, same container-lifecycle-driven
mechanism validated in the prior identity-attribution project (live nr-cli
command injection hangs unrecoverably in this testbed). Two action kinds:
  - "restart" / "abrupt_restart": re-registration churn (graceful / abrupt)
  - ("ping_burst", count, interval_s): a burst of `count` ICMP packets at
    `interval_s` spacing over uesimtun0 -- the proxy for actual UE data
    traffic each device type's distinct (size, rate, periodicity) maps onto.
"""
import random


def phone_schedule(seed):
    """Phone: frequent re-registration (lock/unlock, app switches) +
    moderate, irregular bursts mimicking checking an app / loading a page."""
    rng = random.Random(seed)
    steps = []
    for _ in range(6):
        steps.append((rng.uniform(60, 300), "restart"))
        steps.append((rng.uniform(15, 45), ("ping_burst", rng.randint(20, 60), 0.05)))
    return steps


def sensor_schedule(seed):
    """IoT sensor: no re-registration churn, tiny periodic report at a long,
    fairly regular interval -- low variance is the signature."""
    rng = random.Random(seed)
    return [(rng.uniform(280, 320), ("ping_burst", 3, 1.0)) for _ in range(20)]


def camera_schedule(seed):
    """Camera: no re-registration churn, sustained high-rate streaming burst
    with only a short idle gap between bursts -- mostly active."""
    rng = random.Random(seed)
    return [(rng.uniform(25, 35), ("ping_burst", 2000, 0.01)) for _ in range(20)]


def smart_meter_schedule(seed):
    """Smart meter: no churn, tiny report at a very long, very regular
    interval -- the lowest-variance, lowest-volume signature of all."""
    rng = random.Random(seed)
    return [(rng.uniform(580, 620), ("ping_burst", 2, 2.0)) for _ in range(10)]


def sensor_compromised_schedule(seed):
    """Compromised sensor: KEEPS the normal sensor's tiny periodic report
    (still looks like a sensor on that axis) but ALSO injects rapid abrupt
    re-registration churn -- e.g. C2 beaconing / scanning -- which a sensor
    baseline never does. The deviation is additive, not a wholesale
    behavior swap, which is the harder and more realistic case."""
    rng = random.Random(seed)
    steps = []
    for _ in range(8):
        steps.append((rng.uniform(280, 320), ("ping_burst", 3, 1.0)))
        steps.append((rng.uniform(15, 25), "abrupt_restart"))
    return steps


def _compromised_schedule(seed, normal_schedule_fn, n_churn=8, churn_low=100, churn_high=150):
    """Shared shape for the other three compromised variants: take the
    device type's own normal schedule verbatim (so it still looks like that
    type on the data-plane axis) and interleave injected abrupt-restart churn
    after the first `n_churn` of its steps -- the same additive-deviation
    idea as sensor_compromised_schedule above, generalized. Churn interval is
    slowed to 100-150s (vs. that original's 15-25s) purely to keep total PDU
    re-establishments across the larger run2 population within the UPF's
    /24 tunnel-IP pool; it doesn't change the qualitative signature."""
    rng = random.Random(seed)
    normal_steps = normal_schedule_fn(seed)
    steps = []
    for i, step in enumerate(normal_steps):
        steps.append(step)
        if i < n_churn:
            steps.append((rng.uniform(churn_low, churn_high), "abrupt_restart"))
    return steps


def phone_compromised_schedule(seed):
    """Compromised phone: keeps the phone's own restart+app-burst pattern but
    additively injects EXTRA abrupt-restart churn beyond what a real phone's
    lock/unlock cycle produces."""
    return _compromised_schedule(seed, phone_schedule)


def camera_compromised_schedule(seed):
    """Compromised camera: keeps the camera's sustained high-rate streaming
    bursts (still looks like a camera on the data-plane axis) but additively
    injects abrupt-restart churn a real camera never does."""
    return _compromised_schedule(seed, camera_schedule)


def smart_meter_compromised_schedule(seed):
    """Compromised smart meter: keeps the very low-volume, very regular
    report pattern but additively injects abrupt-restart churn -- the
    lowest-baseline-variance type, so even occasional churn is a large
    relative deviation."""
    return _compromised_schedule(seed, smart_meter_schedule)


def _volume_spike_schedule(seed, normal_schedule_fn, burst_multiplier=4, n_spikes=3, spike_low=20, spike_high=40):
    """Second, complementary deviation axis: unlike _compromised_schedule
    above (which injects control-plane churn while leaving the data pattern
    alone), this leaves the type's own registration/restart timing
    *completely* untouched -- mean_gap/std_gap/cv_gap stay indistinguishable
    from a real device of this type -- and instead injects extra abnormally
    large data bursts (the type's own burst size x `burst_multiplier`,
    e.g. a data-exfiltration-shaped deviation) interleaved after the first
    `n_spikes` steps. Tests whether the per-type baseline catches a
    deviation that the UPF features alone have to carry, since the gap
    features give it nothing."""
    rng = random.Random(seed)
    normal_steps = normal_schedule_fn(seed)
    base_count, base_interval = 50, 0.05
    for _, action in normal_steps:
        if isinstance(action, tuple) and action[0] == "ping_burst":
            base_count, base_interval = action[1], action[2]
            break
    spike_action = ("ping_burst", round(base_count * burst_multiplier), base_interval)
    steps = []
    for i, step in enumerate(normal_steps):
        steps.append(step)
        if i < n_spikes:
            steps.append((rng.uniform(spike_low, spike_high), spike_action))
    return steps


def _adaptive_volume_spike_schedule(seed, normal_schedule_fn, extra_packets_per_spike,
                                     n_spikes=3, spike_low=20, spike_high=40):
    """Phase-3 evasive attacker: same additive shape as _volume_spike_schedule
    (registration timing untouched, extra bursts injected), but the EXTRA
    packets per spike are an absolute count calibrated from the type's own
    MEASURED normal upf_n_packets distribution (run4, n=28, Section 14.4 --
    not a fixed 4x multiplier) so the identity's resulting total packet
    count lands at roughly mean + 1.5*std of normal. Simulates an attacker
    that has profiled typical traffic for this device type and tunes its
    footprint to minimize detectability, instead of just being loud.
    `extra_packets_per_spike` is rounded and floored at 1 -- for a very
    low-variance type (smart_meter) even 1 extra packet per spike can
    already exceed the 1.5-sigma target, a real constraint of calibrating
    a discrete packet count against a tiny-std feature, not a bug."""
    rng = random.Random(seed)
    normal_steps = normal_schedule_fn(seed)
    base_interval = 0.05
    for _, action in normal_steps:
        if isinstance(action, tuple) and action[0] == "ping_burst":
            base_interval = action[2]
            break
    spike_action = ("ping_burst", max(1, round(extra_packets_per_spike)), base_interval)
    steps = []
    for i, step in enumerate(normal_steps):
        steps.append(step)
        if i < n_spikes:
            steps.append((rng.uniform(spike_low, spike_high), spike_action))
    return steps


def phone_compromised_volume_schedule(seed):
    """Compromised phone, volume-spike variant: normal restart/app-burst
    timing untouched, but injects extra 4x-oversized data bursts -- looks
    like a normal phone on the control-plane axis entirely."""
    return _volume_spike_schedule(seed, phone_schedule)


def sensor_compromised_volume_schedule(seed):
    """Compromised sensor, volume-spike variant: never re-registers (same as
    a real sensor), but injects extra 4x-oversized reports -- a sensor
    suddenly sending far more data than its tiny normal report, without
    ever touching registration behavior."""
    return _volume_spike_schedule(seed, sensor_schedule)


def camera_compromised_volume_schedule(seed):
    """Compromised camera, volume-spike variant: normal streaming-burst
    cadence untouched, but injects extra 4x-oversized bursts -- already the
    highest-volume type, so this tests whether the baseline can still catch
    an even-higher-volume deviation on top of an already-high baseline."""
    return _volume_spike_schedule(seed, camera_schedule)


def smart_meter_compromised_volume_schedule(seed):
    """Compromised smart meter, volume-spike variant: normal long-interval
    report timing untouched, but injects extra 4x-oversized reports -- the
    lowest-baseline-volume type, so even a modest absolute increase is a
    large relative deviation."""
    return _volume_spike_schedule(seed, smart_meter_schedule)


# Phase 3 closing pass (Section 22): Section 17.4 diagnosed two SEPARATE,
# now-fixed root causes for why sensor/smart_meter/camera's evasion test
# couldn't be cleanly read, rather than re-running the same mechanism at
# larger scale:
#   - camera: the spike's own pre-burst delay (spike_low/spike_high =
#     20-40s) cost real wall-clock time that competed with camera's own
#     tight 25-35s normal cadence for the fixed run-duration budget --
#     pushing the adaptive mean BELOW normal (Run7, Section 17.2), the
#     opposite of the intended direction. Fixed by cutting spike_low/
#     spike_high to 11-15s -- still a large relative cut from 20-40s, but
#     deliberately kept just above extract_upf_features.py's
#     EPISODE_GAP_S=10s threshold (Section 18.2's lesson: anything at or
#     under 10s risks merging the spike into the same UPF episode as the
#     preceding burst and breaking build_dataset.py's per-burst matching).
#     extra_packets_per_spike keeps run6/7's already-reasoned value (610)
#     -- that number was never the bug, the delay overhead was.
#   - sensor/smart_meter: Run7 found their within-run normal baseline has
#     EXACTLY ZERO measured variance at this population/duration -- so
#     "target mean + 1.5std" is undefined (dividing by zero), not just
#     hard to hit. Section 17.4's own recommendation: stop chasing a std
#     multiple and inject the smallest representable deviation instead
#     (n_spikes=1, a small fixed extra-packet count), then report
#     whatever magnitude that measures as, honestly, rather than
#     pretending a std-based target is meaningful here. The same
#     low-overhead spike_low/spike_high=11-15s fix is applied to shrink
#     (not eliminate -- 10s is a hard floor) the timing-variance side
#     effect Run7 also measured (sensor adaptive's huge 204.3 std, Section
#     17.2) from injecting spikes with a sizeable random delay early in a
#     long-period schedule.
def phone_compromised_adaptive_schedule(seed):
    """Evasive phone: unchanged from run6/7 -- phone's normal baseline has
    real, nonzero variance and was already the one type Run7 (Section 17.3)
    found a clean, interpretable evasion result for (AUC 0.70-0.76)."""
    return _adaptive_volume_spike_schedule(seed, phone_schedule, extra_packets_per_spike=18)


def sensor_compromised_adaptive_schedule(seed):
    """Evasive sensor, Section 22 fix: smallest-representable-deviation
    framing (n_spikes=1, extra_packets_per_spike=2, not a std-multiple
    target which Run7 found undefined for this type) + a much-shorter
    spike delay (11-15s, not 20-40s, still above the 10s episode-merge
    floor) so the spike perturbs how many of sensor's own ~300s-period
    normal reports fit in the run as little as the floor allows."""
    return _adaptive_volume_spike_schedule(seed, sensor_schedule, extra_packets_per_spike=2,
                                            n_spikes=1, spike_low=11, spike_high=15)


def camera_compromised_adaptive_schedule(seed):
    """Evasive camera, Section 22 fix: same extra_packets_per_spike=610 as
    run6/7 (that value wasn't the bug), but spike_low/spike_high cut from
    20-40s to 11-15s (still above the 10s episode-merge floor) -- shrinks
    the wall-clock-budget competition with camera's own 25-35s normal
    cadence that was pushing Run7's adaptive mean BELOW normal (Section
    17.2), the opposite of the intended direction."""
    return _adaptive_volume_spike_schedule(seed, camera_schedule, extra_packets_per_spike=610,
                                            spike_low=11, spike_high=15)


def smart_meter_compromised_adaptive_schedule(seed):
    """Evasive smart meter, Section 22 fix: same smallest-representable-
    deviation framing as sensor above (n_spikes=1, floor-bound
    extra_packets_per_spike=1, already correct from the run6 fix) + the
    same shorter spike delay (11-15s, not 20-40s)."""
    return _adaptive_volume_spike_schedule(seed, smart_meter_schedule, extra_packets_per_spike=1,
                                            n_spikes=1, spike_low=11, spike_high=15)


# Device-diversity expansion: 4 new archetypes, each chosen to occupy a
# genuinely distinct corner of the (burst-size, regularity, reconnect-
# frequency) space the original 4 already span -- not just a variation on
# an existing type. Only the churn-axis compromised variant is added for
# each (mirroring the original project's own incremental scaling: run2
# generalized the churn axis across all 4 original types before run3 added
# a second axis) -- volume/adaptive axes can follow in a later round.
def ar_vr_headset_schedule(seed):
    """AR/VR headset: no re-registration churn (one continuous session),
    near-continuous low-latency streaming -- much shorter idle gaps and a
    smaller per-burst size than camera, but far more frequent, mimicking a
    steady XR video/sensor-fusion stream rather than camera's batched
    high-rate dumps. Delay is kept above extract_upf_features.py's
    EPISODE_GAP_S=10s threshold deliberately (run8 first tried 3-6s and
    every burst silently merged into one session-spanning episode that
    couldn't match any individual ping_burst window in build_dataset.py --
    discovered via a near-100% UPF-match-rate drop, not a smoke test that
    only checked schedule shape, not its interaction with the fixed
    episode-segmentation threshold)."""
    rng = random.Random(seed)
    return [(rng.uniform(12, 18), ("ping_burst", 150, 0.02)) for _ in range(150)]


def connected_car_schedule(seed):
    """Connected-car telematics: long, infrequent re-registration tied to
    ignition cycles (much rarer than phone's lock/unlock), with periodic
    GPS/diagnostics reports in between each cycle -- a hybrid of sensor's
    periodic report and phone's occasional churn, at a much slower churn
    rate than either."""
    rng = random.Random(seed)
    steps = []
    for _ in range(6):
        steps.append((rng.uniform(400, 700), "restart"))
        for _ in range(3):
            steps.append((rng.uniform(30, 60), ("ping_burst", rng.randint(10, 15), 0.1)))
    return steps


def industrial_iot_plc_schedule(seed):
    """Industrial IoT/PLC: no churn, very high-frequency, extremely regular
    small control-loop reports -- much faster cadence and far lower jitter
    than sensor, simulating a fixed-rate polling loop rather than an
    event-driven report. Delay kept above the 10s episode-segmentation
    threshold for the same reason as ar_vr_headset above (run8's original
    8-10s range sat right at the boundary and partially merged for ~70% of
    identities)."""
    rng = random.Random(seed)
    return [(rng.uniform(12, 15), ("ping_burst", 5, 0.1)) for _ in range(150)]


def drone_schedule(seed):
    """Drone/robot: frequent re-registration tied to short mission/battery
    cycles (more frequent than even phone's lock/unlock), with a sustained
    high-rate burst during each active mission -- camera-like volume, but
    chopped into short, churn-bounded missions rather than one continuous
    stream."""
    rng = random.Random(seed)
    steps = []
    for _ in range(10):
        steps.append((rng.uniform(20, 50), "abrupt_restart"))
        steps.append((rng.uniform(5, 10), ("ping_burst", 800, 0.01)))
    return steps


def ar_vr_headset_compromised_schedule(seed):
    """Compromised AR/VR headset: keeps the continuous streaming pattern
    (still looks like a headset on the data-plane axis) but additively
    injects abrupt-restart churn a real headset session never produces."""
    return _compromised_schedule(seed, ar_vr_headset_schedule)


def connected_car_compromised_schedule(seed):
    """Compromised connected car: keeps the ignition-cycle restart +
    periodic-report pattern, but additively injects EXTRA abrupt-restart
    churn beyond what a real ignition cycle produces."""
    return _compromised_schedule(seed, connected_car_schedule)


def industrial_iot_plc_compromised_schedule(seed):
    """Compromised industrial IoT/PLC: keeps the fast, regular polling
    pattern (still looks like a PLC on the data-plane axis) but additively
    injects abrupt-restart churn a real always-on industrial device never
    does."""
    return _compromised_schedule(seed, industrial_iot_plc_schedule)


def drone_compromised_schedule(seed):
    """Compromised drone: keeps the mission-cycle restart + high-rate-burst
    pattern, but additively injects EXTRA abrupt-restart churn beyond what
    a real mission/battery cycle produces."""
    return _compromised_schedule(seed, drone_schedule)


# Volume axis for the 4 device-diversity types (Section 18), bringing them
# to parity with the original 4 types' two-axis coverage (Section 12).
def ar_vr_headset_compromised_volume_schedule(seed):
    """Compromised AR/VR headset, volume-spike variant: continuous-stream
    timing untouched, but injects extra 4x-oversized bursts -- already a
    high-frequency type, tests whether the baseline catches a louder spike
    layered on an already-busy stream."""
    return _volume_spike_schedule(seed, ar_vr_headset_schedule)


def connected_car_compromised_volume_schedule(seed):
    """Compromised connected car, volume-spike variant: ignition-cycle
    restart timing untouched, but injects extra 4x-oversized
    GPS/diagnostics bursts -- looks like a normal car on the control-plane
    axis entirely."""
    return _volume_spike_schedule(seed, connected_car_schedule)


def industrial_iot_plc_compromised_volume_schedule(seed):
    """Compromised industrial IoT/PLC, volume-spike variant: polling-loop
    timing untouched, but injects extra 4x-oversized reports -- a PLC
    suddenly sending far more data than its tiny normal poll, without ever
    touching registration behavior (it has none)."""
    return _volume_spike_schedule(seed, industrial_iot_plc_schedule)


def drone_compromised_volume_schedule(seed):
    """Compromised drone, volume-spike variant: mission-cycle restart
    timing untouched, but injects extra 4x-oversized mission bursts --
    already the highest-volume new type, testing the same "harder case"
    Section 14.5 found for camera_compromised_volume."""
    return _volume_spike_schedule(seed, drone_schedule)


# Second device-diversity batch: 4 more archetypes, each a structurally
# new behavioral category, not just a new point on the existing
# (burst-size, regularity, reconnect-frequency) axes:
#   - smart_lock: irregular, event-triggered, no fixed period at all
#   - voice_assistant: bimodal -- small heartbeat + occasional large burst
#   - asset_tracker: probabilistically SKIPPED periodic reports (genuine
#     period irregularity, not just timing jitter)
#   - fwa_cpe_router: highest sustained duty-cycle of any type (busier
#     than camera)
# All inter-burst delays are checked against extract_upf_features.py's
# EPISODE_GAP_S=10s threshold up front this time (Section 18.2's lesson)
# -- every value below is comfortably above it.
def smart_lock_schedule(seed):
    """Smart lock / access control: no churn, but unlike every other
    no-churn type so far, NO fixed period either -- wide, near-uniform
    random spacing between small access-event bursts, simulating
    unpredictable real-world usage (someone unlocking a door) rather than
    a machine-driven polling/report loop."""
    rng = random.Random(seed)
    return [(rng.uniform(100, 500), ("ping_burst", 4, 0.1)) for _ in range(20)]


def voice_assistant_schedule(seed):
    """Voice assistant / smart speaker: no churn, periodic small heartbeat
    like a sensor, but every 3rd cycle additionally fires a much larger
    "voice query" burst -- the first no-churn type with within-identity
    heterogeneous burst sizes, not a single fixed burst size repeated."""
    rng = random.Random(seed)
    steps = []
    for i in range(60):
        steps.append((rng.uniform(60, 90), ("ping_burst", 5, 0.1)))
        if i % 3 == 2:
            steps.append((rng.uniform(20, 40), ("ping_burst", 100, 0.02)))
    return steps


def asset_tracker_schedule(seed):
    """Asset tracker / logistics tag: no churn, long duty-cycled sleep
    like smart_meter, but each wake cycle only has a 60% chance of
    actually firing a GPS-ping report -- a stationary asset skips
    reporting -- producing genuinely irregular (not just jittered) gaps
    between reports, unlike every other periodic no-churn type."""
    rng = random.Random(seed)
    steps = []
    for _ in range(15):
        delay = rng.uniform(400, 500)
        if rng.random() < 0.6:
            steps.append((delay, ("ping_burst", 3, 1.0)))
        else:
            steps.append((delay, ("ping_burst", 1, 1.0)))
    return steps


def fwa_cpe_router_schedule(seed):
    """Fixed-wireless-access / home broadband CPE: no churn, the highest
    sustained duty-cycle of any type -- short idle gaps (just above the
    episode-segmentation threshold) between large bursts approximating
    many household devices' aggregate traffic multiplexed through one
    router, busier than camera's already-high-rate stream."""
    rng = random.Random(seed)
    return [(rng.uniform(12, 16), ("ping_burst", 3000, 0.01)) for _ in range(60)]


def smart_lock_compromised_schedule(seed):
    """Compromised smart lock: keeps the irregular access-event pattern
    but additively injects abrupt-restart churn a real lock controller
    never produces."""
    return _compromised_schedule(seed, smart_lock_schedule)


def voice_assistant_compromised_schedule(seed):
    """Compromised voice assistant: keeps the heartbeat+query pattern but
    additively injects abrupt-restart churn -- e.g. a compromised speaker
    beaconing to a C2 server between otherwise-normal voice queries."""
    return _compromised_schedule(seed, voice_assistant_schedule)


def asset_tracker_compromised_schedule(seed):
    """Compromised asset tracker: keeps the duty-cycled, probabilistically
    skipped report pattern but additively injects abrupt-restart churn."""
    return _compromised_schedule(seed, asset_tracker_schedule)


def fwa_cpe_router_compromised_schedule(seed):
    """Compromised FWA/CPE router: keeps the high-duty-cycle traffic
    pattern but additively injects abrupt-restart churn a real always-on
    router never does."""
    return _compromised_schedule(seed, fwa_cpe_router_schedule)


# Volume axis for the second device-diversity batch (Section 22), closing
# the coverage gap Section 19.6 flagged -- these 4 types previously only
# had the churn axis. Same _volume_spike_schedule helper as every other
# type's volume axis: registration/restart timing left completely
# untouched, extra 4x-oversized bursts injected.
def smart_lock_compromised_volume_schedule(seed):
    """Compromised smart lock, volume-spike variant: irregular access-event
    timing untouched, but injects extra 4x-oversized bursts -- looks like a
    normal lock on the control-plane axis (the only axis it has, since it
    never re-registers) entirely."""
    return _volume_spike_schedule(seed, smart_lock_schedule)


def voice_assistant_compromised_volume_schedule(seed):
    """Compromised voice assistant, volume-spike variant: heartbeat+query
    timing untouched, but injects extra 4x-oversized bursts on top of an
    already-heterogeneous (small heartbeat / larger query) burst-size
    pattern -- tests whether the baseline still catches a spike layered on
    a type that already has two legitimately different burst sizes."""
    return _volume_spike_schedule(seed, voice_assistant_schedule)


def asset_tracker_compromised_volume_schedule(seed):
    """Compromised asset tracker, volume-spike variant: duty-cycled,
    probabilistically-skipped report timing untouched, but injects extra
    4x-oversized reports -- a low-volume type, so even a modest absolute
    increase is a large relative deviation, the same kind of case
    smart_meter_compromised_volume tests for the original 4 types."""
    return _volume_spike_schedule(seed, asset_tracker_schedule)


def fwa_cpe_router_compromised_volume_schedule(seed):
    """Compromised FWA/CPE router, volume-spike variant: already the
    highest-duty-cycle type measured in this project, so this tests
    whether the baseline still catches an even-higher-volume spike on top
    of an already-saturated normal pattern -- the same "harder case"
    Section 14.5/18 found for camera/drone's volume axis."""
    return _volume_spike_schedule(seed, fwa_cpe_router_schedule)


PROFILES = {
    "phone": dict(schedule_fn=phone_schedule, mount="single", role="benign"),
    "sensor": dict(schedule_fn=sensor_schedule, mount="single", role="benign"),
    "camera": dict(schedule_fn=camera_schedule, mount="single", role="benign"),
    "smart_meter": dict(schedule_fn=smart_meter_schedule, mount="single", role="benign"),
    "sensor_compromised": dict(schedule_fn=sensor_compromised_schedule, mount="single", role="anomalous"),
    "phone_compromised": dict(schedule_fn=phone_compromised_schedule, mount="single", role="anomalous"),
    "camera_compromised": dict(schedule_fn=camera_compromised_schedule, mount="single", role="anomalous"),
    "smart_meter_compromised": dict(schedule_fn=smart_meter_compromised_schedule, mount="single", role="anomalous"),
    "phone_compromised_volume": dict(schedule_fn=phone_compromised_volume_schedule, mount="single", role="anomalous"),
    "sensor_compromised_volume": dict(schedule_fn=sensor_compromised_volume_schedule, mount="single", role="anomalous"),
    "camera_compromised_volume": dict(schedule_fn=camera_compromised_volume_schedule, mount="single", role="anomalous"),
    "smart_meter_compromised_volume": dict(schedule_fn=smart_meter_compromised_volume_schedule, mount="single", role="anomalous"),
    "phone_compromised_adaptive": dict(schedule_fn=phone_compromised_adaptive_schedule, mount="single", role="anomalous"),
    "sensor_compromised_adaptive": dict(schedule_fn=sensor_compromised_adaptive_schedule, mount="single", role="anomalous"),
    "camera_compromised_adaptive": dict(schedule_fn=camera_compromised_adaptive_schedule, mount="single", role="anomalous"),
    "smart_meter_compromised_adaptive": dict(schedule_fn=smart_meter_compromised_adaptive_schedule, mount="single", role="anomalous"),
    "ar_vr_headset": dict(schedule_fn=ar_vr_headset_schedule, mount="single", role="benign"),
    "connected_car": dict(schedule_fn=connected_car_schedule, mount="single", role="benign"),
    "industrial_iot_plc": dict(schedule_fn=industrial_iot_plc_schedule, mount="single", role="benign"),
    "drone": dict(schedule_fn=drone_schedule, mount="single", role="benign"),
    "ar_vr_headset_compromised": dict(schedule_fn=ar_vr_headset_compromised_schedule, mount="single", role="anomalous"),
    "connected_car_compromised": dict(schedule_fn=connected_car_compromised_schedule, mount="single", role="anomalous"),
    "industrial_iot_plc_compromised": dict(schedule_fn=industrial_iot_plc_compromised_schedule, mount="single", role="anomalous"),
    "drone_compromised": dict(schedule_fn=drone_compromised_schedule, mount="single", role="anomalous"),
    "ar_vr_headset_compromised_volume": dict(schedule_fn=ar_vr_headset_compromised_volume_schedule, mount="single", role="anomalous"),
    "connected_car_compromised_volume": dict(schedule_fn=connected_car_compromised_volume_schedule, mount="single", role="anomalous"),
    "industrial_iot_plc_compromised_volume": dict(schedule_fn=industrial_iot_plc_compromised_volume_schedule, mount="single", role="anomalous"),
    "drone_compromised_volume": dict(schedule_fn=drone_compromised_volume_schedule, mount="single", role="anomalous"),
    "smart_lock": dict(schedule_fn=smart_lock_schedule, mount="single", role="benign"),
    "voice_assistant": dict(schedule_fn=voice_assistant_schedule, mount="single", role="benign"),
    "asset_tracker": dict(schedule_fn=asset_tracker_schedule, mount="single", role="benign"),
    "fwa_cpe_router": dict(schedule_fn=fwa_cpe_router_schedule, mount="single", role="benign"),
    "smart_lock_compromised": dict(schedule_fn=smart_lock_compromised_schedule, mount="single", role="anomalous"),
    "voice_assistant_compromised": dict(schedule_fn=voice_assistant_compromised_schedule, mount="single", role="anomalous"),
    "asset_tracker_compromised": dict(schedule_fn=asset_tracker_compromised_schedule, mount="single", role="anomalous"),
    "fwa_cpe_router_compromised": dict(schedule_fn=fwa_cpe_router_compromised_schedule, mount="single", role="anomalous"),
    "smart_lock_compromised_volume": dict(schedule_fn=smart_lock_compromised_volume_schedule, mount="single", role="anomalous"),
    "voice_assistant_compromised_volume": dict(schedule_fn=voice_assistant_compromised_volume_schedule, mount="single", role="anomalous"),
    "asset_tracker_compromised_volume": dict(schedule_fn=asset_tracker_compromised_volume_schedule, mount="single", role="anomalous"),
    "fwa_cpe_router_compromised_volume": dict(schedule_fn=fwa_cpe_router_compromised_volume_schedule, mount="single", role="anomalous"),
}
