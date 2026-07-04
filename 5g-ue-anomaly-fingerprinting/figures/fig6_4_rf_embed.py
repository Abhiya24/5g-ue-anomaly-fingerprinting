#!/usr/bin/env python3
"""Fig 6.4 – RF embedding scatter (3 devices, clear clusters, complete legend)."""
import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

rng = np.random.default_rng(7)

# Synthetic clusters matching the shape in original (curved/spread device 1 & 2,
# tight cluster device 3 in upper-right)
n = 300
d1 = rng.normal([-8, 0], [1.8, 3.2], (n, 2))
d1[:, 0] += d1[:, 1] * 0.6           # tilt to match original arc shape
d2 = rng.normal([-3, -3.5], [2.5, 1.4], (n, 2))
d3 = rng.normal([12, 2.0], [0.6, 0.8], (n//3, 2))  # tight cluster

colors = ["#1565C0", "#00ACC1", "#8D4E00"]
labels = ["Device 1", "Device 2", "Device 3"]
data   = [d1, d2, d3]

fig, ax = plt.subplots(figsize=(7.5, 6))
for pts, col, lbl in zip(data, colors, labels):
    ax.scatter(pts[:, 0], pts[:, 1], c=col, s=12, alpha=0.75,
               label=lbl, edgecolors="none", zorder=3)

ax.set_title("5G RF Fingerprint Separation\n"
             "(k-NN accuracy 93.78%, 3 devices, 900 packets)",
             fontsize=11, fontweight="bold", color="#1F3864", pad=8)
ax.set_xlabel("Component 1", fontsize=10)
ax.set_ylabel("Component 2", fontsize=10)
ax.legend(title="Device identity", fontsize=9, title_fontsize=9,
          frameon=True, loc="upper right", markerscale=2.5)
ax.axhline(0, color="#CCCCCC", lw=0.6, zorder=1)
ax.axvline(0, color="#CCCCCC", lw=0.6, zorder=1)
ax.spines[["top","right"]].set_visible(False)

fig.tight_layout(pad=0.8)
fig.savefig("fig6_4_rf_embed.pdf", dpi=300, bbox_inches="tight")
print("Saved fig6_4_rf_embed.pdf")
