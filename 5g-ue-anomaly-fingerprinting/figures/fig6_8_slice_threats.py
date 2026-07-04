#!/usr/bin/env python3
"""Fig 6.8 – Security threats across the 4 phases of network-slice life-cycle."""
import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch

NAVY="#1F3864"; FONT="DejaVu Sans"

phases = [
    ("1", "Preparation",
     "Expose/change the content of network slice templates\n"
     "Expose flaws in the design/implementation of slice templates"),
    ("2", "Installation, Configuration\n& Activation",
     "Change the configuration of slices before/at activation\n"
     "Create fake slices"),
    ("3", "Run Time",
     "Change the configuration of slices during run time\n"
     "Compromise/deny access to slices\n"
     "Conduct performance and DoS attacks\n"
     "Expose customer data and privacy\n"
     "Delete/deactivate slices"),
    ("4", "Decommissioning",
     "Expose residual data\n"
     "Extensively use resources and network functions"),
]
colors = ["#FADBD8", "#FDEBD0", "#D5F5E3", "#D6EAF8"]
border = ["#C0392B", "#CA6F1E", "#1E8449", "#1A5276"]

fig, ax = plt.subplots(figsize=(12, 7))
ax.set_xlim(0, 12); ax.set_ylim(0, 7); ax.axis("off")

ROW_H = 1.5
for i, ((num, phase, threats), fc, ec) in enumerate(
        zip(phases, colors, border)):
    y = 6.8 - (i + 1) * ROW_H
    # Phase label box (left)
    ax.add_patch(FancyBboxPatch((0.2, y), 2.9, ROW_H - 0.12,
        boxstyle="round,pad=0,rounding_size=0.15",
        facecolor=fc, edgecolor=ec, lw=1.5, zorder=3))
    ax.text(1.65, y + (ROW_H - 0.12) / 2,
            f"{num}.  {phase}", ha="center", va="center",
            fontsize=10, fontfamily=FONT, fontweight="bold",
            color="#1A1A2E", zorder=4)
    # Threat text box (right)
    ax.add_patch(FancyBboxPatch((3.3, y), 8.5, ROW_H - 0.12,
        boxstyle="round,pad=0,rounding_size=0.15",
        facecolor="#FDFEFE", edgecolor="#AAAAAA", lw=1.0, zorder=3))
    ax.text(3.55, y + (ROW_H - 0.12) / 2, threats,
            ha="left", va="center",
            fontsize=9, fontfamily=FONT, color="#1A1A2E",
            zorder=4, linespacing=1.55)

ax.text(6.0, 6.95, "Security Threats Across the Slice Life-Cycle",
        ha="center", va="center", fontsize=13, fontfamily=FONT,
        fontweight="bold", color=NAVY)

fig.tight_layout(pad=0.3)
fig.savefig("fig6_8_slice_threats.pdf", dpi=300, bbox_inches="tight")
print("Saved fig6_8_slice_threats.pdf")
