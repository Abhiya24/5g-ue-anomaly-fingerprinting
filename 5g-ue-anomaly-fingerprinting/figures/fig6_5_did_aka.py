#!/usr/bin/env python3
"""Fig 6.5 – AKA fingerprinting: two sources → common fingerprint DB."""
import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch, Ellipse

NAVY="#1F3864"; BLUE="#2E5E9C"; LBLUE="#D6E4F0"; GREY="#F0F4F8"
WHITE="#FFFFFF"; FONT="DejaVu Sans"

fig, ax = plt.subplots(figsize=(9, 5.5))
ax.set_xlim(0, 9); ax.set_ylim(0, 5.5); ax.axis("off")

def rbox(x, y, w, h, label, fc=GREY, ec=BLUE, fs=11, tc="#333"):
    ax.add_patch(FancyBboxPatch((x, y), w, h,
        boxstyle="round,pad=0,rounding_size=0.25",
        facecolor=fc, edgecolor=ec, lw=1.5, zorder=3))
    ax.text(x+w/2, y+h/2, label, ha="center", va="center",
            fontsize=fs, fontfamily=FONT, fontweight="bold", color=tc,
            zorder=4, wrap=True)

# Two source boxes
rbox(0.4, 2.8, 3.0, 2.0, "UE Capability\nBased\nFingerprinting")
rbox(5.6, 2.8, 3.0, 2.0, "Protocol\nDeviation-Based\nFingerprinting")

# Arrows converging to centre
for bx, by, cx, cy in [(1.9, 2.8, 3.5, 1.7), (7.1, 2.8, 5.5, 1.7)]:
    ax.annotate("", xy=(cx, cy), xytext=(bx, by),
        arrowprops=dict(arrowstyle="-|>", color=NAVY, lw=2.0,
                        mutation_scale=16,
                        connectionstyle="arc3,rad=0.0"), zorder=5)

# Merge arrow
ax.annotate("", xy=(4.5, 1.0), xytext=(4.5, 1.7),
    arrowprops=dict(arrowstyle="-|>", color=NAVY, lw=2.5,
                    mutation_scale=18), zorder=5)

# Fingerprint DB (cylinder-ish shape using stacked ellipse + rect)
db_x, db_y, db_w, db_h = 2.9, 0.15, 3.2, 0.85
ax.add_patch(FancyBboxPatch((db_x, db_y), db_w, db_h,
    boxstyle="square,pad=0", facecolor=BLUE, edgecolor=NAVY, lw=1.5, zorder=3))
ax.add_patch(Ellipse((db_x+db_w/2, db_y+db_h), db_w/2, 0.30,
    facecolor=BLUE, edgecolor=NAVY, lw=1.5, zorder=4))
ax.add_patch(Ellipse((db_x+db_w/2, db_y), db_w/2, 0.30,
    facecolor="#1658A8", edgecolor=NAVY, lw=1.0, zorder=5))
ax.text(db_x+db_w/2, db_y+db_h/2, "Fingerprint DB",
        ha="center", va="center", fontsize=12, color=WHITE,
        fontfamily=FONT, fontweight="bold", zorder=6)

fig.tight_layout(pad=0.3)
fig.savefig("fig6_5_did_aka.pdf", dpi=300, bbox_inches="tight")
print("Saved fig6_5_did_aka.pdf")
