#!/usr/bin/env python3
"""Fig 6.9 – Intra-slice security attack surface."""
import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch

NAVY="#1F3864"; BLUE="#2E5E9C"; TEAL="#1E4D6B"
LBLUE="#D6E4F0"; GREEN="#D5E8D4"; WHITE="#FFFFFF"; FONT="DejaVu Sans"
BORDER="#8A9BAE"

fig, ax = plt.subplots(figsize=(13, 7))
ax.set_xlim(0, 13); ax.set_ylim(0, 7); ax.axis("off")

def dashed_layer(x, y, w, h, label):
    ax.add_patch(FancyBboxPatch((x, y), w, h,
        boxstyle="round,pad=0,rounding_size=0.25",
        facecolor=LBLUE, edgecolor=BORDER,
        lw=1.4, linestyle=(0,(5,3)), zorder=1, alpha=0.4))
    ax.text(x - 0.25, y + h/2, label, ha="right", va="center",
            fontsize=8.5, fontfamily=FONT, fontweight="bold",
            color=NAVY, rotation=90)

def teal_box(x, y, w, h, label, fs=9):
    ax.add_patch(FancyBboxPatch((x, y), w, h,
        boxstyle="round,pad=0,rounding_size=0.2",
        facecolor=TEAL, edgecolor=NAVY, lw=1, zorder=3))
    ax.text(x+w/2, y+h/2, label, ha="center", va="center",
            fontsize=fs, color=WHITE, fontfamily=FONT, fontweight="bold")

def plain_box(x, y, w, h, label, fc=WHITE, ec=BLUE, fs=8.5):
    ax.add_patch(FancyBboxPatch((x, y), w, h,
        boxstyle="round,pad=0,rounding_size=0.2",
        facecolor=fc, edgecolor=ec, lw=1.2, zorder=3))
    ax.text(x+w/2, y+h/2, label, ha="center", va="center",
            fontsize=fs, color=NAVY, fontfamily=FONT, fontweight="bold")

def attack_point(x, y, label="⚠"):
    ax.text(x, y, label, ha="center", va="center",
            fontsize=13, color="#C0392B", zorder=6)

def arr(x1, y1, x2, y2):
    ax.annotate("", xy=(x2,y2), xytext=(x1,y1),
        arrowprops=dict(arrowstyle="-|>", color=NAVY, lw=1.3,
                        mutation_scale=11), zorder=5)

# ── Dashed layer boxes ───────────────────────────────────────────────────────
dashed_layer(0.8, 5.35, 8.5, 1.25, "Service Instance")
dashed_layer(0.8, 2.95, 8.5, 2.20, "Slice Instance 1")
dashed_layer(0.8, 0.30, 8.5, 2.40, "Resource Layer")

# ── Service Instance bar ─────────────────────────────────────────────────────
plain_box(1.2, 5.55, 7.7, 0.85, "Service Instance", fc=LBLUE, fs=9.5)
attack_point(5.05, 6.25)

# ── RAN + CN sub-slices ──────────────────────────────────────────────────────
teal_box(1.2, 3.15, 3.6, 1.70, "RAN Sub-slice", fs=10)
teal_box(5.1, 3.15, 4.0, 1.70, "CN Sub-slice", fs=10)
attack_point(2.9, 5.0)   # slice service interface attack point
attack_point(4.95, 4.0)  # RAN/CN boundary
attack_point(7.0, 5.0)

# ── 5G Devices box (left of slices) ─────────────────────────────────────────
teal_box(0.0, 3.5, 0.95, 1.0, "5G\nDevices", fs=8)
arr(0.95, 4.0, 1.2, 4.0)
attack_point(0.48, 3.35)

# ── Resource layer ───────────────────────────────────────────────────────────
resources = ["Access\nNetwork","Transport\nNetwork","Processing","Storage","Network\nFunctions"]
rx = [1.0, 2.65, 4.3, 5.95, 7.6]
icons = ["⬡", "▤", "⚙", "⊟", "◉"]
for sym, lbl, x in zip(icons, resources, rx):
    ax.text(x+0.55, 1.55, sym, ha="center", va="center",
            fontsize=18, color="#5D7A9A", zorder=3)
    ax.text(x+0.55, 0.9, lbl, ha="center", va="center",
            fontsize=7.2, color=NAVY, fontfamily=FONT)
    attack_point(x+1.05, 2.05)

# ── Arrows slice → resource layer ────────────────────────────────────────────
arr(3.0, 3.15, 3.0, 2.65)
arr(7.1, 3.15, 7.1, 2.65)

# ── Management panel (right) ─────────────────────────────────────────────────
ax.text(11.25, 6.65, "Network Slice\nManagement", ha="center",
        fontsize=9.5, fontweight="bold", color=NAVY, fontfamily=FONT)

mgmt_labels = ["Network Slice\nManagement\nFunction(s)",
               "Network Slice\nManager",
               "Slice\nTemplate"]
mgmt_ys = [5.10, 3.40, 1.60]
for lbl, y in zip(mgmt_labels, mgmt_ys):
    ax.add_patch(FancyBboxPatch((9.8, y-0.45), 2.9, 0.90,
        boxstyle="round,pad=0,rounding_size=0.2",
        facecolor=GREEN, edgecolor="#5A9E5A", lw=1.0, zorder=3))
    ax.text(11.25, y, lbl, ha="center", va="center",
            fontsize=8, color="#1A4A1A", fontfamily=FONT, fontweight="bold")
    attack_point(9.7, y)

# ── Arrows between management boxes ─────────────────────────────────────────
arr(11.25, 3.85, 11.25, 4.65)
arr(11.25, 2.05, 11.25, 2.95)

fig.tight_layout(pad=0.2)
fig.savefig("fig6_9_slice_intra.pdf", dpi=300, bbox_inches="tight")
print("Saved fig6_9_slice_intra.pdf")
