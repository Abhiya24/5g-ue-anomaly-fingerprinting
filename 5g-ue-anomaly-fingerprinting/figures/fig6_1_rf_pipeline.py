#!/usr/bin/env python3
"""Fig 6.1 – RF-fingerprinting pipeline (6 stages, horizontal flow)."""
import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch, FancyArrowPatch

NAVY = "#1F3864"; BLUE = "#2E5E9C"; LBLUE = "#D6E4F0"; WHITE = "#FFFFFF"
FONT = "DejaVu Sans"

steps = [
    "Load raw\nIQ samples",
    "Packetize\nIQ stream",
    "Channel-independent\nspectrogram\n(STFT + magnitude\nnorm.)",
    "Train RFFNet\n(triplet loss,\n512-d embedding)",
    "Extract\nembeddings",
    "k-NN\nclassification",
]

fig, ax = plt.subplots(figsize=(14, 3.0))
ax.set_xlim(0, 14); ax.set_ylim(0, 3); ax.axis("off")

W, H, GAP = 1.85, 1.8, 0.32
xs = [0.15 + i * (W + GAP) for i in range(6)]
cy = 1.5

for i, (x, lbl) in enumerate(zip(xs, steps)):
    ax.add_patch(FancyBboxPatch((x, cy - H/2), W, H,
        boxstyle="round,pad=0,rounding_size=0.18",
        facecolor=BLUE, edgecolor=NAVY, lw=1.2, zorder=3))
    ax.text(x + W/2, cy, lbl, ha="center", va="center",
            fontsize=8.5, color=WHITE, fontfamily=FONT,
            fontweight="bold", zorder=4)
    if i < 5:
        ax.annotate("", xy=(xs[i+1], cy), xytext=(x+W, cy),
            arrowprops=dict(arrowstyle="-|>", color=NAVY, lw=1.5,
                            mutation_scale=14), zorder=5)

fig.tight_layout(pad=0.2)
fig.savefig("fig6_1_rf_pipeline.pdf", dpi=300, bbox_inches="tight")
print("Saved fig6_1_rf_pipeline.pdf")
