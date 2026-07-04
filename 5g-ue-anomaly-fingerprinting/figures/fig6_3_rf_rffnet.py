#!/usr/bin/env python3
"""Fig 6.3 – RFFNet architecture (CNN) + triplet-loss training objective."""
import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch, Ellipse

NAVY="#1F3864"; BLUE="#2E5E9C"; LBLUE="#D6E4F0"; DBLUE="#1A3A6B"
GREY="#F0F4F8"; WHITE="#FFFFFF"; FONT="DejaVu Sans"

fig, (axL, axR) = plt.subplots(1, 2, figsize=(13, 5.5))
for ax in (axL, axR): ax.axis("off")

# ── LEFT: Triplet Loss diagram ──────────────────────────────────────────────
axL.set_xlim(0,10); axL.set_ylim(0,10)
axL.set_title("Triplet Loss Training", fontsize=13, fontweight="bold",
              color=NAVY, pad=10)

circles = [("Anchor\n(A)", 1.2, 8.0),
           ("Positive\n(P)", 1.2, 5.0),
           ("Negative\n(N)", 1.2, 2.0)]
rffnet_y = [7.2, 5.0, 2.8]
emb = [("$e_a$", 7.5, 7.2), ("$e_p$", 7.5, 5.0), ("$e_n$", 7.5, 2.8)]

for label, x, y in circles:
    axL.add_patch(Ellipse((x, y), 1.8, 1.4, facecolor=BLUE,
                          edgecolor=DBLUE, lw=1.5, zorder=3))
    axL.text(x, y, label, ha="center", va="center", fontsize=9,
             color=WHITE, fontfamily=FONT, fontweight="bold")

for ry in rffnet_y:
    axL.add_patch(FancyBboxPatch((3.8, ry-0.6), 2.4, 1.2,
        boxstyle="round,pad=0,rounding_size=0.2",
        facecolor=LBLUE, edgecolor=BLUE, lw=1.2, zorder=3))
    axL.text(5.0, ry, "[RFFNet]", ha="center", va="center",
             fontsize=9, color=NAVY, fontfamily=FONT, fontweight="bold")

for (el, ex, ey) in emb:
    axL.add_patch(Ellipse((ex, ey), 1.5, 1.2, facecolor=GREY,
                          edgecolor=NAVY, lw=1.2, zorder=3))
    axL.text(ex, ey, el, ha="center", va="center", fontsize=11,
             color=NAVY, fontfamily=FONT)

# arrows from circles to rffnet boxes
for (_, cx, cy), ry in zip(circles, rffnet_y):
    axL.annotate("", xy=(3.8, ry), xytext=(cx+0.9, cy),
        arrowprops=dict(arrowstyle="-|>", color=NAVY, lw=1.3,
                        connectionstyle="arc3,rad=0.0"), zorder=4)
# arrows from rffnet to embeddings (dashed)
for ry, (_, ex, ey) in zip(rffnet_y, emb):
    axL.annotate("", xy=(ex-0.75, ey), xytext=(6.2, ry),
        arrowprops=dict(arrowstyle="-|>", color=NAVY, lw=1.2,
                        linestyle="dashed",
                        connectionstyle="arc3,rad=0.0"), zorder=4)

# Triplet loss formula
axL.text(5.0, 0.7,
    r"$\|e_a - e_p\| < \|e_a - e_n\| - \mathrm{margin}$",
    ha="center", va="center", fontsize=10, color=NAVY,
    bbox=dict(boxstyle="round,pad=0.4", facecolor=GREY, edgecolor=BLUE, lw=1))

# ── RIGHT: RFFNet CNN Architecture ──────────────────────────────────────────
axR.set_xlim(0,8); axR.set_ylim(0,10)
axR.set_title("RFFNet (CNN-based Embedding Model)", fontsize=13,
              fontweight="bold", color=NAVY, pad=10)

layers = ["2-D Convolution layers",
          "Residual connections",
          "Global average pooling",
          "512-d embedding output"]
ys = [8.2, 6.2, 4.2, 2.2]

for i, (lbl, y) in enumerate(zip(layers, ys)):
    fc = BLUE if i < 3 else DBLUE
    axR.add_patch(FancyBboxPatch((1.0, y-0.55), 6.0, 1.1,
        boxstyle="round,pad=0,rounding_size=0.22",
        facecolor=fc, edgecolor=NAVY, lw=1.2, zorder=3))
    axR.text(4.0, y, lbl, ha="center", va="center", fontsize=10.5,
             color=WHITE, fontfamily=FONT, fontweight="bold")
    if i < 3:
        axR.annotate("", xy=(4.0, ys[i+1]+0.55), xytext=(4.0, y-0.55),
            arrowprops=dict(arrowstyle="-|>", color=NAVY, lw=1.5,
                            mutation_scale=14), zorder=4)

# Input label
axR.text(4.0, 9.5, "Channel-independent spectrogram (input)",
         ha="center", va="center", fontsize=9.5, color=NAVY, fontfamily=FONT,
         style="italic")
axR.annotate("", xy=(4.0, ys[0]+0.55), xytext=(4.0, 9.3),
    arrowprops=dict(arrowstyle="-|>", color=NAVY, lw=1.2), zorder=4)

fig.tight_layout(pad=1.0)
fig.savefig("fig6_3_rf_rffnet.pdf", dpi=300, bbox_inches="tight")
print("Saved fig6_3_rf_rffnet.pdf")
