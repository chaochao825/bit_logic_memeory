#!/usr/bin/env python3
"""Generate publication figures from versioned experiment artifacts."""

from __future__ import annotations

import csv
import json
from pathlib import Path

import matplotlib.pyplot as plt
from matplotlib.ticker import ScalarFormatter


FIGURE_DIR = Path(__file__).resolve().parent
REPO_ROOT = FIGURE_DIR.parents[1]
RESULTS = REPO_ROOT / "results" / "synthesis_calibrated_vq_v4"

COLORS = {
    "blue": "#0072B2",
    "orange": "#D55E00",
    "green": "#009E73",
    "purple": "#CC79A7",
    "yellow": "#E69F00",
    "gray": "#666666",
}
PROJECTION_ORDER = ["q_proj", "k_proj", "v_proj", "o_proj", "up_proj", "down_proj"]
PROJECTION_LABELS = {
    "q_proj": "Q",
    "k_proj": "K",
    "v_proj": "V",
    "o_proj": "O",
    "up_proj": "Up",
    "down_proj": "Down",
}


def _read_csv(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def _style() -> None:
    plt.rcParams.update(
        {
            "font.family": "serif",
            "font.size": 8,
            "axes.labelsize": 8,
            "xtick.labelsize": 7,
            "ytick.labelsize": 7,
            "legend.fontsize": 7,
            "axes.spines.top": False,
            "axes.spines.right": False,
            "pdf.fonttype": 42,
            "ps.fonttype": 42,
        }
    )


def _save(fig: plt.Figure, stem: str) -> None:
    fig.tight_layout(pad=0.5)
    fig.savefig(FIGURE_DIR / f"{stem}.pdf", bbox_inches="tight")
    fig.savefig(FIGURE_DIR / f"{stem}.png", dpi=300, bbox_inches="tight")
    plt.close(fig)


def plot_rate_quality() -> None:
    suite = _read_csv(RESULTS / "cross_projection" / "suite_summary.csv")
    artifact_by_projection = {row["projection"]: row["artifact_id"] for row in suite}
    palette = [
        COLORS["blue"],
        COLORS["orange"],
        COLORS["green"],
        COLORS["purple"],
        COLORS["yellow"],
        COLORS["gray"],
    ]
    fig, ax = plt.subplots(figsize=(3.45, 2.35))
    for projection, color in zip(PROJECTION_ORDER, palette):
        rows = _read_csv(
            RESULTS
            / "cross_projection"
            / artifact_by_projection[projection]
            / "sparse_residual_sweep.csv"
        )
        points = sorted(
            (
                float(row["measured_total_bpw"]),
                max(float(row["selection_output_nmse"]), 1e-8),
            )
            for row in rows
        )
        ax.plot(
            [point[0] for point in points],
            [point[1] for point in points],
            marker="o",
            markersize=2.7,
            linewidth=1.0,
            color=color,
            label=PROJECTION_LABELS[projection],
        )
        final_test = [row for row in rows if row["final_test_evaluated"] == "True"]
        if final_test:
            row = final_test[0]
            ax.scatter(
                [float(row["measured_total_bpw"])],
                [max(float(row["heldout_output_nmse"]), 1e-8)],
                marker="*",
                s=45,
                color=color,
                edgecolor="black",
                linewidth=0.4,
                zorder=5,
                label="K final test",
            )
    ax.axvline(1.58, color="black", linewidth=0.9, linestyle="--", label="1.58 b/w")
    ax.axhline(1e-3, color=COLORS["gray"], linewidth=0.8, linestyle=":")
    ax.set_yscale("log")
    ax.set_xlabel("Measured complete-stream rate (bit/weight)")
    ax.set_ylabel("Selection output NMSE")
    ax.grid(axis="y", linewidth=0.35, alpha=0.35)
    ax.legend(ncol=2, frameon=False, loc="lower left")
    _save(fig, "rate_quality_complete_stream")


def plot_low_rank_vs_sparse() -> None:
    rows = _read_csv(
        RESULTS / "low_rank_cross_projection" / "low_rank_vs_sparse_summary.csv"
    )
    selected = [row for row in rows if row["base_already_meets_nmse"] == "False"]
    selected.sort(key=lambda row: PROJECTION_ORDER.index(row["projection"]))
    x = list(range(len(selected)))
    sparse = [float(row["sparse_incremental_bpw"]) for row in selected]
    low_rank = [float(row["low_rank_correction_bpw"]) for row in selected]
    width = 0.34
    fig, ax = plt.subplots(figsize=(3.45, 2.25))
    ax.bar(
        [value - width / 2 for value in x],
        sparse,
        width,
        color=COLORS["blue"],
        label="Sparse residual (stream delta)",
    )
    bars = ax.bar(
        [value + width / 2 for value in x],
        low_rank,
        width,
        color=COLORS["orange"],
        label="Weighted low rank (factor estimate)",
    )
    for bar, row in zip(bars, selected):
        ax.text(
            bar.get_x() + bar.get_width() / 2,
            bar.get_height() / 1.22,
            f"r={row['low_rank_rank']}",
            ha="center",
            va="top",
            fontsize=7,
            color="white",
        )
    ax.set_yscale("log")
    ax.yaxis.set_major_formatter(ScalarFormatter())
    ax.set_xticks(x, [PROJECTION_LABELS[row["projection"]] for row in selected])
    ax.set_ylabel("Correction rate (bit/weight)")
    ax.grid(axis="y", linewidth=0.35, alpha=0.35)
    ax.legend(
        ["Sparse stream", "Low-rank factor estimate"],
        frameon=False,
        loc="lower center",
        bbox_to_anchor=(0.5, 1.0),
        ncol=2,
        columnspacing=0.8,
        handlelength=1.8,
    )
    _save(fig, "low_rank_vs_sparse")


def plot_synthesis_area() -> None:
    rows = _read_csv(RESULTS / "hardware" / "dc_optimizer_audit.csv")
    selected = sorted(
        rows, key=lambda row: PROJECTION_ORDER.index(row["projection"])
    )
    labels = [PROJECTION_LABELS[row["projection"]] for row in selected]
    values = [float(row["area_delta_pct"]) for row in selected]
    colors = [COLORS["green"] if value < 0 else COLORS["orange"] for value in values]
    fig, ax = plt.subplots(figsize=(3.45, 2.25))
    bars = ax.bar(range(len(values)), values, color=colors, width=0.68)
    ax.axhline(0.0, color="black", linewidth=0.8)
    ax.set_xticks(range(len(labels)), labels)
    ax.set_ylabel("DC area change vs. direct (%)")
    ax.grid(axis="y", linewidth=0.35, alpha=0.35)
    for bar, value in zip(bars, values):
        if value < -1.0:
            y, va, color = value + 0.16, "bottom", "white"
        elif value < 0.0:
            y, va, color = value - 0.10, "top", "black"
        else:
            y, va, color = value + 0.10, "bottom", "black"
        ax.text(
            bar.get_x() + bar.get_width() / 2,
            y,
            f"{value:+.2f}",
            ha="center",
            va=va,
            fontsize=6.5,
            color=color,
        )
    _save(fig, "dc_exact_area_delta")


def plot_window_opportunity() -> None:
    rows = _read_csv(
        RESULTS / "hardware_window_scan" / "window_scan_summary.csv"
    )
    rows.sort(key=lambda row: PROJECTION_ORDER.index(row["projection"]))
    x = list(range(len(rows)))
    any_reuse = [float(row["windows_with_any_reuse_fraction"]) * 100 for row in rows]
    proxy_positive = [
        float(row["windows_exact_proxy_positive_fraction"]) * 100 for row in rows
    ]
    width = 0.35
    fig, ax = plt.subplots(figsize=(3.45, 2.25))
    ax.bar(
        [value - width / 2 for value in x],
        any_reuse,
        width,
        color=COLORS["blue"],
        label="Any exact route",
    )
    ax.bar(
        [value + width / 2 for value in x],
        proxy_positive,
        width,
        color=COLORS["green"],
        label="Positive exact-term proxy",
    )
    ax.set_xticks(x, [PROJECTION_LABELS[row["projection"]] for row in rows])
    ax.set_ylabel(r"16$\times$128 windows (%)")
    ax.set_ylim(0, 105)
    ax.grid(axis="y", linewidth=0.35, alpha=0.35)
    ax.legend(frameon=False, loc="upper right")
    _save(fig, "window_reuse_opportunity")


def main() -> None:
    _style()
    plot_rate_quality()
    plot_low_rank_vs_sparse()
    plot_synthesis_area()
    plot_window_opportunity()
    manifest = {
        "rate_quality_complete_stream": {
            "source": "results/synthesis_calibrated_vq_v4/cross_projection/*/sparse_residual_sweep.csv",
            "scope": "measured_complete_stream_and_selection_output; one marked final-test point",
        },
        "low_rank_vs_sparse": {
            "source": "results/synthesis_calibrated_vq_v4/low_rank_cross_projection/low_rank_vs_sparse_summary.csv",
            "scope": "measured_sparse_stream_delta_vs_analytical_low_rank_factor_payload",
        },
        "dc_exact_area_delta": {
            "source": "results/synthesis_calibrated_vq_v4/hardware/dc_optimizer_audit.csv",
            "scope": "pre_layout_design_compiler_standard_cell_area",
        },
        "window_reuse_opportunity": {
            "source": "results/synthesis_calibrated_vq_v4/hardware_window_scan/window_scan_summary.csv",
            "scope": "structural_proxy_not_synthesis_ppa",
        },
    }
    (FIGURE_DIR / "figure_manifest.json").write_text(
        json.dumps(manifest, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print(f"FIGURES_GENERATED={len(manifest)}")


if __name__ == "__main__":
    main()
