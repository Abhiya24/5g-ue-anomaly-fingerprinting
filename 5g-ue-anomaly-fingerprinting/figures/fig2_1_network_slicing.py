#!/usr/bin/env python3
"""
Fig 2.1 — 5G Network Slicing Architecture
Three-layer model: Service Instance Layer / Network Slice Instance Layer / Resource Layer,
with Management functions (Communication / Network Slice / Resource) on the right.
Run:  python3 fig2_1_network_slicing.py   ->  fig2_1_network_slicing.pdf
"""
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.patches as mpatches
from matplotlib.patches import FancyBboxPatch

fig, ax = plt.subplots(figsize=(12, 7))
ax.set_xlim(0, 12); ax.set_ylim(0, 7)
ax.axis("off")

BLUE_LIGHT  = "#D6E4F0"
ORANGE_LIGHT= "#FAE5C8"
PURPLE_LIGHT= "#E8E0F0"
GREEN_LIGHT = "#D5E8D4"
BORDER_DASH = "#8A9BAE"
WHITE       = "#FFFFFF"
DARK        = "#2C3E50"
FONT        = "DejaVu Sans"

def rounded_box(ax, x, y, w, h, facecolor, edgecolor, lw=1.2,
                linestyle="solid", zorder=2, radius=0.18):
    box = FancyBboxPatch((x, y), w, h,
                          boxstyle=f"round,pad=0,rounding_size={radius}",
                          facecolor=facecolor, edgecolor=edgecolor,
                          linewidth=lw, linestyle=linestyle, zorder=zorder)
    ax.add_patch(box)
    return box

def dashed_layer(ax, x, y, w, h, label, label_side="left"):
    box = FancyBboxPatch((x, y), w, h,
                          boxstyle="round,pad=0,rounding_size=0.25",
                          facecolor=BLUE_LIGHT, edgecolor=BORDER_DASH,
                          linewidth=1.4, linestyle=(0, (5, 3)), zorder=1,
                          alpha=0.45)
    ax.add_patch(box)
    rot = 90
    lx = x - 0.25 if label_side == "left" else x + w + 0.25
    ax.text(lx, y + h / 2, label, ha="right" if label_side == "left" else "left",
            va="center", fontsize=9, fontfamily=FONT, rotation=rot,
            color=DARK, fontweight="bold")

# ── Layer bounding boxes ──────────────────────────────────────────────────────
dashed_layer(ax, 0.7, 4.55, 8.0, 2.15, "Service\nInstance Layer")
dashed_layer(ax, 0.7, 2.45, 8.0, 1.85, "Network Slice\nInstance Layer")
dashed_layer(ax, 0.7, 0.30, 8.0, 1.85, "Resource Layer")

# ── Service Instance boxes (4) ───────────────────────────────────────────────
si_colors  = [BLUE_LIGHT, ORANGE_LIGHT, PURPLE_LIGHT, PURPLE_LIGHT]
si_labels  = ["Service Instance 1", "Service Instance 2",
               "Service Instance 3", "Service Instance 4"]
si_widths  = [3.6, 4.8, 6.0, 6.4]
si_y_base  = 4.72
si_y_step  = 0.45

for i, (label, color, width) in enumerate(zip(si_labels, si_colors, si_widths)):
    y  = si_y_base + i * si_y_step
    xc = 0.85 + (8.0 - (width - 0.1)) / 2
    rounded_box(ax, xc, y, width - 0.15, 0.38,
                facecolor=color, edgecolor="#A0A0C0", lw=1.0, zorder=3)
    ax.text(xc + (width - 0.15) / 2, y + 0.19, label,
            ha="center", va="center", fontsize=8.5, fontfamily=FONT, color=DARK)

# ── Network Slice boxes (3) ──────────────────────────────────────────────────
slice_colors = [BLUE_LIGHT, ORANGE_LIGHT, PURPLE_LIGHT]
slice_labels = ["Slice 1", "Slice 2", "Slice 3"]
slice_widths = [3.2, 4.4, 5.8]
slice_y_base = 2.60
slice_y_step = 0.55

for i, (label, color, width) in enumerate(zip(slice_labels, slice_colors, slice_widths)):
    y  = slice_y_base + i * slice_y_step
    xc = 0.85 + (8.0 - (width - 0.1)) / 2
    rounded_box(ax, xc, y, width - 0.15, 0.47,
                facecolor=color, edgecolor="#A0A0C0", lw=1.0, zorder=3)
    ax.text(xc + (width - 0.15) / 2, y + 0.235, label,
            ha="center", va="center", fontsize=8.5, fontfamily=FONT, color=DARK)

# ── Resource layer icons (text-based for clean PDF) ──────────────────────────
resources = ["Access\nNetwork", "Transport\nNetwork", "Processing", "Storage",
             "Network\nFunctions"]
icon_x = [1.0, 2.55, 4.1, 5.65, 7.2]
icon_symbols = ["⬡", "▤", "⚙", "▪", "◉"]

for sym, label, x in zip(icon_symbols, resources, icon_x):
    if label == "Storage":
        # draw stacked cylinders instead of a missing unicode glyph
        for yi in [0.88, 1.00, 1.12]:
            cyl = mpatches.Ellipse((x + 0.35, yi), 0.42, 0.10,
                                    facecolor="#5D7A9A", edgecolor="#3A5F7A",
                                    linewidth=0.8, zorder=3)
            ax.add_patch(cyl)
            ax.add_patch(mpatches.FancyBboxPatch(
                (x + 0.14, yi - 0.05), 0.42, 0.10,
                boxstyle="square,pad=0", facecolor="#5D7A9A",
                edgecolor="none", zorder=2))
    else:
        ax.text(x + 0.35, 1.05, sym, ha="center", va="center",
                fontsize=22, color="#5D7A9A", zorder=3)
    ax.text(x + 0.35, 0.55, label, ha="center", va="center",
            fontsize=7.2, fontfamily=FONT, color=DARK, zorder=3)

# ── Management panel (right side) ────────────────────────────────────────────
mgmt_x = 9.3
ax.text(mgmt_x + 1.15, 6.62, "Management", ha="center", va="center",
        fontsize=10, fontfamily=FONT, fontweight="bold", color=DARK)

mgmt_labels = ["Communication\nService Management\nFunction(s)",
               "Network Slice\nManagement\nFunction(s)",
               "Resource\nManagement\nFunctions"]
mgmt_ys = [4.90, 3.00, 1.05]

for label, y in zip(mgmt_labels, mgmt_ys):
    rounded_box(ax, mgmt_x, y - 0.50, 2.3, 0.95,
                facecolor=GREEN_LIGHT, edgecolor="#7AAD7A", lw=1.0, zorder=3)
    ax.text(mgmt_x + 1.15, y - 0.02, label,
            ha="center", va="center", fontsize=7.5, fontfamily=FONT,
            color="#2D5A27")

fig.tight_layout(pad=0)
out = "fig2_1_network_slicing.pdf"
fig.savefig(out, dpi=300, bbox_inches="tight", format="pdf")
print("Saved", out)
