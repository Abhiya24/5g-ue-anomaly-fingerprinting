#!/usr/bin/env python3
"""
Fig 3.1 — IoT Device vs Bot Attack Scenario in 5G Network Slicing
Run:  python3 fig3_1_attack_scenario.py   ->  fig3_1_attack_scenario.pdf
"""
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch, FancyArrowPatch

fig, ax = plt.subplots(figsize=(9, 8))
ax.set_xlim(0, 9); ax.set_ylim(0, 8)
ax.axis("off")

TEAL   = "#1E4D6B"
ORANGE = "#C8520A"
WHITE  = "#FFFFFF"
FONT   = "DejaVu Sans"


# ── helpers ──────────────────────────────────────────────────────────────────
def teal_box(x, y, w, h, label, fs=11):
    ax.add_patch(FancyBboxPatch((x, y), w, h,
                 boxstyle="round,pad=0,rounding_size=0.25",
                 facecolor=TEAL, edgecolor=TEAL, linewidth=0, zorder=3))
    ax.text(x + w/2, y + h/2, label, ha="center", va="center",
            fontsize=fs, fontfamily=FONT, color=WHITE, fontweight="bold")

def cube(cx, cy, color, s=0.44):
    """Isometric-style cube centred on (cx, cy)."""
    bx, by = cx - s/2, cy - s*0.4
    # front face
    ax.add_patch(FancyBboxPatch((bx, by), s, s*0.75,
                 boxstyle="square,pad=0",
                 facecolor=color, edgecolor="#00000033", lw=0.5, zorder=4))
    # top face
    tx = [bx, bx+s*0.32, bx+s+s*0.32, bx+s]
    ty = [by+s*0.75, by+s*0.75+s*0.28, by+s*0.75+s*0.28, by+s*0.75]
    ax.fill(tx, ty, color=color, alpha=0.72, zorder=4)
    ax.plot(tx+[tx[0]], ty+[ty[0]], color="#00000033", lw=0.5, zorder=5)
    # right face
    rx = [bx+s, bx+s+s*0.32, bx+s+s*0.32, bx+s]
    ry = [by, by+s*0.28, by+s*0.75+s*0.28, by+s*0.75]
    ax.fill(rx, ry, color=color, alpha=0.55, zorder=4)
    ax.plot(rx+[rx[0]], ry+[ry[0]], color="#00000033", lw=0.5, zorder=5)

def arr(x1, y1, x2, y2, color, lw=1.7, rad=0.0):
    ax.annotate("",
                xy=(x2, y2), xytext=(x1, y1),
                arrowprops=dict(arrowstyle="-|>", color=color, lw=lw,
                                mutation_scale=12,
                                connectionstyle=f"arc3,rad={rad}"),
                zorder=5)

def label_box(x, y, text, fs=8.8):
    ax.text(x, y, text, ha="center", va="center", fontsize=fs,
            fontfamily=FONT, color="#222",
            bbox=dict(boxstyle="square,pad=0.35", facecolor=WHITE,
                      edgecolor="#999", linewidth=0.8), zorder=6)


# ── IoT devices (3 teal cubes, left side) ────────────────────────────────────
iot_cx = [1.0, 1.85, 2.70]
for cx in iot_cx:
    cube(cx, 6.05, TEAL)
ax.text(1.85, 7.25, "IoT devices", ha="center", va="center",
        fontsize=11, fontfamily=FONT, fontweight="bold", color="#1A1A2E")

# ── Bots (3 orange cubes, right side) ────────────────────────────────────────
bot_cx = [5.60, 6.45, 7.30]
for cx in bot_cx:
    cube(cx, 6.05, ORANGE)
ax.text(6.45, 7.25, "Bots", ha="center", va="center",
        fontsize=11, fontfamily=FONT, fontweight="bold", color="#1A1A2E")

label_box(8.15, 6.95, "Attack")

# ── Slice boxes ───────────────────────────────────────────────────────────────
# Slice-1: x=0.4, Slice-2: x=3.1, Slice-3: x=5.8
slice_coords = [(0.4, 3.8, 2.2, 0.75),
                (3.1, 3.8, 2.2, 0.75),
                (5.8, 3.8, 2.2, 0.75)]
slice_cx = [1.5, 4.2, 6.9]   # horizontal centres
slice_top = 4.55              # top of slice boxes (y=3.8+0.75)
slice_bot = 3.8               # bottom of slice boxes
slice_mid = 4.175             # vertical mid

for (x, y, w, h), lbl in zip(slice_coords, ["Slice-1","Slice-2","Slice-3"]):
    teal_box(x, y, w, h, lbl, fs=10.5)

# ── CORE / AMF box ────────────────────────────────────────────────────────────
teal_box(1.8, 1.5, 4.8, 0.85, "CORE / AMF", fs=12)
core_top = 2.35
core_cx  = 4.2

label_box(7.8, 3.10, "Re-registration\nfloods", fs=8.5)

# ── IoT → Slice arrows (teal) ─────────────────────────────────────────────────
# IoT1 → Slice-1 (straight down)
arr(1.0, 6.05, 1.0, slice_top, TEAL, rad=0.0)
# IoT2 → Slice-1 (slight angle)
arr(1.85, 6.05, 1.4, slice_top, TEAL, rad=0.1)
# IoT2 → Slice-2
arr(1.85, 6.05, 3.5, slice_top, TEAL, rad=-0.18)
# IoT3 → Slice-2
arr(2.70, 6.05, 4.0, slice_top, TEAL, rad=-0.12)

# ── Bot → Slice arrows (orange, cross-slice attack) ───────────────────────────
# Bot1 → Slice-1 (long curve, crosses left)
arr(5.60, 6.05, 1.7, slice_top, ORANGE, rad=0.38)
# Bot1 → Slice-2
arr(5.60, 6.05, 3.9, slice_top, ORANGE, rad=0.20)
# Bot2 → Slice-2 (mid)
arr(6.45, 6.05, 4.5, slice_top, ORANGE, rad=0.10)
# Bot2 → Slice-3
arr(6.45, 6.05, 6.5, slice_top, ORANGE, rad=-0.05)
# Bot3 → Slice-2 (crosses left)
arr(7.30, 6.05, 4.8, slice_top, ORANGE, rad=0.28)
# Bot3 → Slice-3
arr(7.30, 6.05, 7.0, slice_top, ORANGE, rad=-0.10)

# ── Slice → CORE arrows (teal, straight down) ────────────────────────────────
arr(slice_cx[0], slice_bot, 2.6,  core_top, TEAL, rad=0.0)
arr(slice_cx[1], slice_bot, core_cx, core_top, TEAL, rad=0.0)
arr(slice_cx[2], slice_bot, 5.8,  core_top, TEAL, rad=0.0)

# ── Done ─────────────────────────────────────────────────────────────────────
fig.tight_layout(pad=0.3)
out = "fig3_1_attack_scenario.pdf"
fig.savefig(out, dpi=300, bbox_inches="tight", format="pdf")
print("Saved", out)
