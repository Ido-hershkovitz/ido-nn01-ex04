"""Generate the figures used in the handbook (saved as PDF for crisp vector
output in LaTeX). Run from the repo root:  python tools/make_figures.py

Figures use English labels on purpose — matplotlib's default fonts do not
shape Hebrew well, and the surrounding LaTeX text already carries the Hebrew.
"""

from __future__ import annotations

import os

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt

FIG_DIR = os.path.join(os.path.dirname(__file__), "..", "src", "figures")
os.makedirs(FIG_DIR, exist_ok=True)

ACCENT = "#1F3B73"
WARN = "#B23A48"


def broken_telephone_chart() -> str:
    """Real EN->FR->HE->EN round-trip cosine distances from project ex02."""
    labels = [
        "musketeers", "meeting", "spirit-flesh",
        "time-arrow", "early-bird", "break-a-leg",
    ]
    distances = [0.0000, 0.0107, 0.0569, 0.0601, 0.8177, 0.8103]
    colors = [WARN if d > 0.45 else ACCENT for d in distances]

    fig, ax = plt.subplots(figsize=(7.2, 3.6))
    bars = ax.bar(labels, distances, color=colors, width=0.62)
    ax.axhline(0.45, color="gray", ls="--", lw=0.9)
    ax.text(5.4, 0.47, "broken-telephone threshold", color="gray",
            fontsize=8, ha="right", va="bottom")
    ax.set_ylabel("round-trip cosine distance\n(0 = meaning preserved)")
    ax.set_ylim(0, 0.95)
    ax.set_title("Broken-telephone: meaning drift after EN→FR→HE→EN")
    for b, d in zip(bars, distances):
        ax.text(b.get_x() + b.get_width() / 2, d + 0.015, f"{d:.3f}",
                ha="center", va="bottom", fontsize=8)
    ax.spines[["top", "right"]].set_visible(False)
    plt.xticks(rotation=20, ha="right", fontsize=9)
    plt.tight_layout()
    out = os.path.join(FIG_DIR, "broken_telephone.pdf")
    fig.savefig(out, bbox_inches="tight")
    plt.close(fig)
    return out


def lost_in_the_middle_chart() -> str:
    """Illustrative U-shape: recall vs. position of a fact in the context."""
    positions = list(range(1, 21))
    # U-shape: high at start, dip in the middle, recovers at the end.
    recall = [1.0, 0.96, 0.9, 0.82, 0.72, 0.62, 0.54, 0.48, 0.45, 0.44,
              0.44, 0.46, 0.5, 0.57, 0.66, 0.75, 0.84, 0.91, 0.96, 1.0]
    fig, ax = plt.subplots(figsize=(7.2, 3.2))
    ax.plot(positions, recall, marker="o", color=ACCENT, lw=2, ms=4)
    ax.fill_between(positions, recall, alpha=0.08, color=ACCENT)
    ax.set_xlabel("position of the relevant fact in the context window")
    ax.set_ylabel("retrieval accuracy")
    ax.set_title("\"Lost in the Middle\": the U-shaped attention curve")
    ax.set_ylim(0, 1.05)
    ax.spines[["top", "right"]].set_visible(False)
    plt.tight_layout()
    out = os.path.join(FIG_DIR, "lost_in_the_middle.pdf")
    fig.savefig(out, bbox_inches="tight")
    plt.close(fig)
    return out


def agent_anatomy_diagram() -> str:
    """The agent-as-computer analogy: LLM/Memory/Tools/RAG around the agent."""
    import matplotlib.patches as mpatches

    fig, ax = plt.subplots(figsize=(7.2, 4.2))
    ax.axis("off")
    ax.set_xlim(0, 10)
    ax.set_ylim(0, 7)

    def box(x, y, w, h, title, sub, color):
        ax.add_patch(mpatches.FancyBboxPatch(
            (x, y), w, h, boxstyle="round,pad=0.05,rounding_size=0.12",
            linewidth=1.4, edgecolor=color, facecolor=color + "20"))
        ax.text(x + w / 2, y + h / 2 + 0.18, title, ha="center", va="center",
                fontsize=11, fontweight="bold", color=color)
        ax.text(x + w / 2, y + h / 2 - 0.3, sub, ha="center", va="center",
                fontsize=8.5, color="#333333")

    box(3.7, 2.9, 2.6, 1.2, "AI Agent", "the orchestrating mind", ACCENT)
    box(0.3, 5.2, 2.8, 1.2, "LLM = CPU", "natural-language brain", "#1F3B73")
    box(6.9, 5.2, 2.8, 1.2, "Memory = RAM", "context window", "#2E7D32")
    box(0.3, 0.3, 2.8, 1.2, "Tools = I/O", "mail, calendar, code", "#B23A48")
    box(6.9, 0.3, 2.8, 1.2, "RAG = Disk", "vector knowledge base", "#8A6D1B")
    for (x, y) in [(2.6, 5.0), (7.4, 5.0), (2.6, 1.9), (7.4, 1.9)]:
        ax.annotate("", xy=(5.0, 3.5), xytext=(x, y),
                    arrowprops=dict(arrowstyle="-", color="#999999", lw=1))
    ax.set_title("Anatomy of an AI agent (the computer analogy)", fontsize=12)
    plt.tight_layout()
    out = os.path.join(FIG_DIR, "agent_anatomy.pdf")
    fig.savefig(out, bbox_inches="tight")
    plt.close(fig)
    return out


def orchestration_hierarchy_diagram() -> str:
    """Three-level QA orchestration: super -> families -> detectors/fixers."""
    import matplotlib.patches as mpatches

    fig, ax = plt.subplots(figsize=(7.2, 4.0))
    ax.axis("off")
    ax.set_xlim(0, 12)
    ax.set_ylim(0, 7)

    def node(x, y, w, text, color):
        ax.add_patch(mpatches.FancyBboxPatch(
            (x - w / 2, y - 0.45), w, 0.9,
            boxstyle="round,pad=0.04,rounding_size=0.1",
            linewidth=1.3, edgecolor=color, facecolor=color + "1A"))
        ax.text(x, y, text, ha="center", va="center", fontsize=9.5, color=color)

    node(6, 6.2, 2.6, "qa-super  (L0)", ACCENT)
    fam = [("qa-bidi", 2.0), ("qa-table", 5.0), ("qa-code", 7.6), ("qa-img", 10.2)]
    for name, x in fam:
        node(x, 3.8, 2.2, name + "  (L1)", "#2E7D32")
        ax.annotate("", xy=(x, 4.25), xytext=(6, 5.75),
                    arrowprops=dict(arrowstyle="-|>", color="#999999", lw=1))
    det = [("detect", 2.0), ("fix", 5.0), ("verify", 7.6), ("place", 10.2)]
    for name, x in det:
        node(x, 1.4, 2.2, name + "  (L2)", "#B23A48")
        ax.annotate("", xy=(x, 1.85), xytext=(x, 3.35),
                    arrowprops=dict(arrowstyle="-|>", color="#999999", lw=1))
    ax.set_title("Hierarchical QA orchestration (L0 → L1 → L2)", fontsize=12)
    plt.tight_layout()
    out = os.path.join(FIG_DIR, "orchestration_hierarchy.pdf")
    fig.savefig(out, bbox_inches="tight")
    plt.close(fig)
    return out


if __name__ == "__main__":
    for fn in (broken_telephone_chart, lost_in_the_middle_chart,
               agent_anatomy_diagram, orchestration_hierarchy_diagram):
        print("wrote", fn())
