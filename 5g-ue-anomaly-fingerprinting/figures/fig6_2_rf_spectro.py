#!/usr/bin/env python3
"""Fig 6.2 – Raw vs channel-independent spectrogram (synthetic illustration)."""
import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

rng = np.random.default_rng(42)
T, F = 300, 180   # time bins, frequency bins

# Raw: channel gain overlaid (bright horizontal bands = channel fading)
raw = rng.normal(0, 1, (F, T)) ** 2
for band in [30, 60, 100, 140]:
    raw[band-8:band+8, :] *= rng.uniform(4, 8, T)
raw = np.log1p(raw)

# Channel-independent: ratio of successive spectra suppresses channel, reveals device structure
Z = rng.normal(0, 0.5, (F, T+1)) ** 2
Z[:, T//3:2*T//3] += rng.normal(0, 1.5, (F, T//3)) ** 2  # device-specific burst
ci = np.abs(Z[:, 1:]) / (np.abs(Z[:, :-1]) + 1e-6)
ci = np.clip(ci, 0, 6)

fig, axes = plt.subplots(1, 2, figsize=(11, 4.2), sharey=True)
im0 = axes[0].imshow(raw, aspect="auto", origin="lower", cmap="inferno",
                      extent=[0, 3000, 0, 180])
axes[0].set_title("Raw Spectrogram (Channel-Affected)", fontsize=11, pad=8)
axes[0].set_xlabel("Time"); axes[0].set_ylabel("Frequency")
fig.colorbar(im0, ax=axes[0], fraction=0.046, pad=0.04)

im1 = axes[1].imshow(ci, aspect="auto", origin="lower", cmap="inferno",
                      extent=[0, 3000, 0, 180])
axes[1].set_title("Channel-Independent Spectrogram\n"
                  r"$S_i = |Z_i|\,/\,(|Z_{i-1}|+\varepsilon)$",
                  fontsize=11, pad=8)
axes[1].set_xlabel("Time")
fig.colorbar(im1, ax=axes[1], fraction=0.046, pad=0.04)

fig.tight_layout(pad=1.0)
fig.savefig("fig6_2_rf_spectro.pdf", dpi=300, bbox_inches="tight")
print("Saved fig6_2_rf_spectro.pdf")
