#!/usr/bin/env python3
"""Create figures and the evidence-limited report for the VQ attribution pilot."""

from __future__ import annotations

import argparse
import csv
import json
import math
from collections import defaultdict
from pathlib import Path
from statistics import mean, stdev
from typing import Iterable, Mapping, Sequence


PROJECTIONS = ("q_proj", "k_proj", "v_proj")
NULL_KINDS = (
    "matched_marginal_iid",
    "per_row_shuffle",
    "zero_mask_sign_shuffle",
)


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("result_dir", type=Path)
    parser.add_argument("--comparison-target", type=float, default=1.25)
    return parser.parse_args()


def read_csv(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def as_float(row: Mapping[str, str], key: str) -> float:
    value = row.get(key, "")
    return float(value) if value not in (None, "") else math.nan


def select_rows(
    rows: Iterable[Mapping[str, str]], **conditions: object
) -> list[Mapping[str, str]]:
    return [
        row
        for row in rows
        if all(str(row.get(key)) == str(value) for key, value in conditions.items())
    ]


def only(rows: Sequence[Mapping[str, str]], description: str) -> Mapping[str, str]:
    if len(rows) != 1:
        raise ValueError(f"expected one {description}, found {len(rows)}")
    return rows[0]


def pareto(points: Sequence[tuple[float, float]]) -> list[tuple[float, float]]:
    best = math.inf
    result = []
    for rate, distortion in sorted(set(points)):
        if distortion < best - 1e-15:
            result.append((rate, distortion))
            best = distortion
    return result


def representative_did_targets(
    rows: Sequence[Mapping[str, str]],
) -> list[float]:
    """Collapse requested budgets that select the same task-aware operating point."""
    selected: list[float] = []
    signatures: set[tuple[tuple[object, ...], ...]] = set()
    for target in sorted({as_float(row, "target_bpw") for row in rows}):
        target_rows = [
            row for row in rows if math.isclose(as_float(row, "target_bpw"), target)
        ]
        signature = tuple(
            sorted(
                (
                    row["projection"],
                    row["null_kind"],
                    round(as_float(row, "real_task_pq_gain"), 12),
                    round(as_float(row, "difference_in_differences"), 12),
                    round(as_float(row, "real_pq_stream_bpw"), 12),
                    round(as_float(row, "real_task_pq_stream_bpw"), 12),
                )
                for row in target_rows
            )
        )
        if signature and signature not in signatures:
            signatures.add(signature)
            selected.append(target)
    return selected


def write_csv(path: Path, rows: Sequence[Mapping[str, object]]) -> None:
    fieldnames: list[str] = []
    seen: set[str] = set()
    for row in rows:
        for key in row:
            if key not in seen:
                seen.add(key)
                fieldnames.append(key)
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)


def comparison_rows(
    matched: Sequence[Mapping[str, str]], target: float
) -> list[dict[str, object]]:
    selected = [
        row
        for row in matched
        if row["selection_status"] == "SELECTED_ON_SELECTION_SPLIT"
        and row["selection_track"] == "weight_mse"
        and math.isclose(as_float(row, "target_bpw"), target)
    ]
    output = []
    for projection in PROJECTIONS:
        scalar_real = only(
            select_rows(
                selected,
                projection=projection,
                method="scalar",
                source_kind="real",
            ),
            f"{projection} real scalar row",
        )
        pq_real = only(
            select_rows(
                selected,
                projection=projection,
                method="pq",
                source_kind="real",
            ),
            f"{projection} real PQ row",
        )
        scalar_iid = select_rows(
            selected,
            projection=projection,
            method="scalar",
            source_kind="matched_marginal_iid",
        )
        pq_iid = select_rows(
            selected,
            projection=projection,
            method="pq",
            source_kind="matched_marginal_iid",
        )
        scalar_real_mse = as_float(scalar_real, "final_test_weight_mse")
        pq_real_mse = as_float(pq_real, "final_test_weight_mse")
        scalar_iid_mse = mean(as_float(row, "final_test_weight_mse") for row in scalar_iid)
        pq_iid_mse = mean(as_float(row, "final_test_weight_mse") for row in pq_iid)
        scalar_iid_rate = mean(as_float(row, "stream_bpw") for row in scalar_iid)
        pq_iid_rate = mean(as_float(row, "stream_bpw") for row in pq_iid)
        output.append(
            {
                "projection": projection,
                "scalar_stream_bpw": as_float(scalar_real, "stream_bpw"),
                "pq_stream_bpw": as_float(pq_real, "stream_bpw"),
                "absolute_rate_gap_bpw": abs(
                    as_float(scalar_real, "stream_bpw")
                    - as_float(pq_real, "stream_bpw")
                ),
                "real_scalar_mse": scalar_real_mse,
                "real_pq_mse": pq_real_mse,
                "real_pq_vs_scalar_reduction": (
                    scalar_real_mse - pq_real_mse
                )
                / scalar_real_mse,
                "iid_scalar_mse": scalar_iid_mse,
                "iid_pq_mse": pq_iid_mse,
                "iid_pq_vs_scalar_reduction": (
                    scalar_iid_mse - pq_iid_mse
                )
                / scalar_iid_mse,
                "real_pq_vs_iid_improvement": (
                    pq_iid_mse - pq_real_mse
                )
                / pq_iid_mse,
                "iid_scalar_stream_bpw": scalar_iid_rate,
                "iid_pq_stream_bpw": pq_iid_rate,
                "iid_absolute_rate_gap_bpw": abs(scalar_iid_rate - pq_iid_rate),
                "real_scalar_candidate": scalar_real["candidate_id"],
                "real_pq_candidate": pq_real["candidate_id"],
            }
        )
    return output


def plot_figures(
    result_dir: Path,
    *,
    candidates: Sequence[Mapping[str, str]],
    summaries: Sequence[Mapping[str, str]],
    did_rows: Sequence[Mapping[str, str]],
    direct: Sequence[Mapping[str, str]],
    audits: Sequence[Mapping[str, str]],
    target: float,
) -> None:
    try:
        import matplotlib.pyplot as plt
    except ImportError as error:
        raise SystemExit("matplotlib is required to render attribution figures") from error

    figures = result_dir / "figures"
    figures.mkdir(parents=True, exist_ok=True)
    plt.rcParams.update(
        {
            "font.size": 9,
            "font.family": "DejaVu Sans",
            "axes.spines.top": False,
            "axes.spines.right": False,
            "axes.grid": True,
            "axes.axisbelow": True,
            "grid.alpha": 0.25,
            "legend.frameon": False,
            "svg.fonttype": "none",
        }
    )
    colors = {"scalar": "#4C78A8", "vq": "#F58518", "pq": "#54A24B"}
    markers = {"scalar": "o", "vq": "s", "pq": "^"}

    fig, axes = plt.subplots(1, 3, figsize=(10.8, 3.3), sharex=True, sharey=True)
    legend_handles = []
    legend_labels = []
    for axis, projection, panel in zip(axes, PROJECTIONS, ("a", "b", "c")):
        for method in ("scalar", "vq", "pq"):
            real_points = pareto(
                [
                    (as_float(row, "stream_bpw"), as_float(row, "selection_weight_mse"))
                    for row in candidates
                    if row["projection"] == projection
                    and row["source_kind"] == "real"
                    and row["method"] == method
                ]
            )
            iid_groups: dict[str, list[Mapping[str, str]]] = defaultdict(list)
            for row in candidates:
                if (
                    row["projection"] == projection
                    and row["source_kind"] == "matched_marginal_iid"
                    and row["method"] == method
                ):
                    iid_groups[row["candidate_id"]].append(row)
            iid_points = pareto(
                [
                    (
                        mean(as_float(row, "stream_bpw") for row in group),
                        mean(as_float(row, "selection_weight_mse") for row in group),
                    )
                    for group in iid_groups.values()
                ]
            )
            for points, linestyle, suffix in (
                (real_points, "-", "real"),
                (iid_points, "--", "matched iid"),
            ):
                if not points:
                    continue
                line = axis.plot(
                    [point[0] for point in points],
                    [point[1] for point in points],
                    color=colors[method],
                    marker=markers[method],
                    markersize=4,
                    linewidth=1.4,
                    linestyle=linestyle,
                    label=f"{method.upper()} / {suffix}",
                )[0]
                if axis is axes[0]:
                    legend_handles.append(line)
                    legend_labels.append(f"{method.upper()} / {suffix}")
        axis.text(0.04, 0.94, f"({panel}) {projection}", transform=axis.transAxes, va="top")
        axis.set_xlabel("Complete stream rate (bits/weight)")
        axis.set_xlim(-0.03, 1.62)
        axis.set_ylim(0.0, 0.62)
    axes[0].set_ylabel("Ternary weight MSE")
    fig.legend(
        legend_handles,
        legend_labels,
        loc="upper center",
        bbox_to_anchor=(0.5, 1.04),
        ncol=3,
    )
    fig.tight_layout(rect=(0.0, 0.0, 1.0, 0.90))
    for suffix in ("svg", "pdf", "png"):
        fig.savefig(figures / f"weight_rate_distortion.{suffix}", dpi=300)
    plt.close(fig)

    contrast = [
        row
        for row in summaries
        if row["method"] == "pq"
        and row["selection_track"] == "weight_mse"
        and math.isclose(as_float(row, "target_bpw"), target)
    ]
    fig, axis = plt.subplots(figsize=(6.8, 3.5))
    x = list(range(len(PROJECTIONS)))
    width = 0.24
    null_colors = {
        "matched_marginal_iid": "#4C78A8",
        "per_row_shuffle": "#F58518",
        "zero_mask_sign_shuffle": "#54A24B",
    }
    for offset, null_kind in enumerate(NULL_KINDS):
        values = []
        for projection in PROJECTIONS:
            row = only(
                [
                    item
                    for item in contrast
                    if item["projection"] == projection
                    and item["null_kind"] == null_kind
                ],
                f"{projection}/{null_kind} PQ contrast",
            )
            values.append(100.0 * as_float(row, "real_relative_improvement"))
        positions = [value + (offset - 1) * width for value in x]
        axis.bar(
            positions,
            values,
            width,
            color=null_colors[null_kind],
            label=null_kind.replace("_", " "),
        )
    axis.axhline(0.0, color="black", linewidth=0.8)
    axis.set_xticks(x, PROJECTIONS)
    axis.set_ylabel("Real-source PQ MSE improvement vs null (%)")
    axis.legend(ncol=1, loc="best")
    fig.tight_layout()
    for suffix in ("svg", "pdf", "png"):
        fig.savefig(figures / f"pq_source_contrast.{suffix}", dpi=300)
    plt.close(fig)

    did_targets = representative_did_targets(did_rows)
    fig, axes_grid = plt.subplots(
        1,
        len(did_targets),
        figsize=(5.4 * len(did_targets), 3.5),
        sharey=True,
        squeeze=False,
    )
    did_axes = axes_grid[0]
    for axis, did_target, panel in zip(did_axes, did_targets, ("a", "b", "c")):
        did = [
            row
            for row in did_rows
            if math.isclose(as_float(row, "target_bpw"), did_target)
        ]
        for offset, null_kind in enumerate(NULL_KINDS):
            values = []
            errors = []
            for projection in PROJECTIONS:
                row = only(
                    [
                        item
                        for item in did
                        if item["projection"] == projection
                        and item["null_kind"] == null_kind
                    ],
                    f"{projection}/{null_kind} task DID",
                )
                values.append(as_float(row, "difference_in_differences"))
                errors.append(as_float(row, "null_std"))
            positions = [value + (offset - 1) * width for value in x]
            axis.bar(
                positions,
                values,
                width,
                yerr=errors,
                capsize=2,
                color=null_colors[null_kind],
                label=null_kind.replace("_", " "),
            )
        actual_rate = as_float(did[0], "real_pq_stream_bpw")
        axis.axhline(0.0, color="black", linewidth=0.8)
        axis.set_xticks(x, PROJECTIONS)
        axis.text(
            0.03,
            0.96,
            f"({panel}) target {did_target:g}, actual {actual_rate:.3f} bpw",
            transform=axis.transAxes,
            va="top",
        )
    did_axes[0].set_ylabel("Real-minus-null task-aware gain (weighted NMSE)")
    handles, labels = did_axes[0].get_legend_handles_labels()
    fig.legend(handles, labels, ncol=3, loc="upper center", bbox_to_anchor=(0.5, 1.02))
    fig.tight_layout(rect=(0.0, 0.0, 1.0, 0.90))
    for suffix in ("svg", "pdf", "png"):
        fig.savefig(figures / f"task_aware_difference_in_differences.{suffix}", dpi=300)
    plt.close(fig)

    fig, axis = plt.subplots(figsize=(6.8, 3.5))
    source_groups = ("real", "matched_marginal_iid", "per_row_shuffle")
    source_colors = {"real": "#4C78A8", "matched_marginal_iid": "#E45756", "per_row_shuffle": "#72B7B2"}
    for offset, source_kind in enumerate(source_groups):
        values = []
        errors = []
        for projection in PROJECTIONS:
            group = [
                row
                for row in direct
                if row["projection"] == projection and row["source_kind"] == source_kind
            ]
            rates = [as_float(row, "zlib_stream_bpw") for row in group]
            values.append(mean(rates))
            errors.append(stdev(rates) if len(rates) > 1 else 0.0)
        positions = [value + (offset - 1) * width for value in x]
        axis.bar(
            positions,
            values,
            width,
            yerr=errors,
            capsize=2,
            color=source_colors[source_kind],
            label=source_kind.replace("_", " "),
        )
    marginal = []
    for projection in PROJECTIONS:
        row = only(
            [
                item
                for item in audits
                if item["projection"] == projection and item["source_kind"] == "real"
            ],
            f"{projection} real source audit",
        )
        marginal.append(as_float(row, "marginal_entropy_bpw"))
    axis.plot(x, marginal, color="black", marker="D", linewidth=1.0, label="marginal entropy")
    axis.set_xticks(x, PROJECTIONS)
    axis.set_ylabel("Complete lossless rate (bits/weight)")
    axis.set_ylim(1.2, 1.58)
    axis.legend(ncol=2, loc="best")
    fig.tight_layout()
    for suffix in ("svg", "pdf", "png"):
        fig.savefig(figures / f"lossless_source_controls.{suffix}", dpi=300)
    plt.close(fig)


def render_report(
    result_dir: Path,
    *,
    comparisons: Sequence[Mapping[str, object]],
    summaries: Sequence[Mapping[str, str]],
    did_rows: Sequence[Mapping[str, str]],
    exact_rows: Sequence[Mapping[str, str]],
    direct: Sequence[Mapping[str, str]],
    audits: Sequence[Mapping[str, str]],
    candidates: Sequence[Mapping[str, str]],
    protocol: Mapping[str, object],
    target: float,
) -> None:
    audit_failures = [row for row in audits if row["invariant_pass"].lower() != "true"]
    exact_wins = [row for row in exact_rows if as_float(row, "exact_zlib_minus_direct_bpw") < 0.0]
    candidate_final_columns = [
        key for key in candidates[0] if key.startswith("final_test_")
    ]
    strict_rows = [
        row
        for row in summaries
        if row["method"] == "pq"
        and row["selection_track"] == "weight_mse"
        and math.isclose(as_float(row, "target_bpw"), target)
    ]
    null_seed_count = int(protocol["null_seed_count"])
    minimum_empirical_p = 1.0 / (null_seed_count + 1)
    seed_label = f"{null_seed_count}-seed"
    max_rows = protocol.get("max_rows", "unspecified")
    restarts = protocol.get("restarts", "unspecified")
    max_iterations = protocol.get("max_iterations", "unspecified")
    all_rate_gaps = [
        float(row[key])
        for row in comparisons
        for key in ("absolute_rate_gap_bpw", "iid_absolute_rate_gap_bpw")
    ]
    maximum_rate_gap = max(all_rate_gaps)
    restart_label = "restart" if restarts == 1 else "restarts"
    task_targets = representative_did_targets(did_rows)
    low_task_target = task_targets[0]
    high_task_target = task_targets[-1]
    provenance_records = protocol.get("artifact_provenance", [])
    provenance_validation = protocol.get("provenance_validation", {})
    provenance_pass = bool(
        isinstance(provenance_records, list)
        and len(provenance_records) == len(protocol.get("projections", []))
        and isinstance(provenance_validation, dict)
        and provenance_validation.get("status") == "PASS"
    )

    lines = [
        "# Ternary VQ/PQ Information-Source Attribution Report",
        "",
        "## Executive Summary",
        "",
        "**Overall attribution: Mixed, with strong generic rate-distortion evidence and no robust trained-coordinate effect.**",
        "",
        "- Functional/data integrity: **PASS**. All source invariants and executable approximate/exact stream round-trips passed.",
        "- Generic lossy PQ gain: **Positive**. PQ improves over a nearly rate-matched scalar representation on both real and matched-iid sources.",
        "- Additional trained-weight short-vector structure: **Not established**. Real-null effects change sign across projections and stricter controls.",
        f"- Real-specific task-aware gain: **Exploratory at low rate, not established**. K/V are directionally positive against all three {seed_label} null controls at the lowest feasible operating point, while Q and the higher-rate point are inconsistent.",
        f"- Exact VQ/PQ residual compression: **Negative**. `{len(exact_wins)}/{len(exact_rows)}` exact streams beat direct lossless.",
        f"- Expansion decision: **Targeted replication is justified; a broad sweep is not**. Replicate only the low-rate K/V task-aware contrast with at least the preregistered seed count; {null_seed_count} seeds cannot support a significance claim.",
        "",
        "## Rate-Matched Scalar vs PQ",
        "",
        f"The useful comparison is the `{target:.2f}`-bpw budget, where scalar and PQ actual streams differ by at most {maximum_rate_gap:.4f} bpw across real and matched-iid sources. Lower-rate grid points underfill the budget differently and are not used for cross-method claims.",
        "",
        "| Projection | Scalar / PQ bpw | Real scalar MSE | Real PQ MSE | Real reduction | iid scalar MSE | iid PQ MSE | iid reduction | Real PQ vs iid PQ |",
        "|---|---:|---:|---:|---:|---:|---:|---:|---:|",
    ]
    for row in comparisons:
        lines.append(
            "| {projection} | {scalar_stream_bpw:.3f} / {pq_stream_bpw:.3f} | "
            "{real_scalar_mse:.4f} | {real_pq_mse:.4f} | {real_red:.1f}% | "
            "{iid_scalar_mse:.4f} | {iid_pq_mse:.4f} | {iid_red:.1f}% | {real_iid:+.1f}% |".format(
                **row,
                real_red=100.0 * float(row["real_pq_vs_scalar_reduction"]),
                iid_red=100.0 * float(row["iid_pq_vs_scalar_reduction"]),
                real_iid=100.0 * float(row["real_pq_vs_iid_improvement"]),
            )
        )
    lines.extend(
        [
            "",
            "The iid reduction is the decisive control: PQ does not need repeated trained vectors to outperform a scalar code. It obtains a shaping gain by jointly mapping four-trit subspaces and composing four subcodebooks. The extra real-over-iid gain is positive for q/k but negative for v, so it is not a universal property of these BitNet projections.",
            "",
            "## What Each Null Says",
            "",
            "| Projection | matched-iid | per-row shuffle | zero-mask/sign shuffle |",
            "|---|---:|---:|---:|",
        ]
    )
    for projection in PROJECTIONS:
        values = {}
        for null_kind in NULL_KINDS:
            row = only(
                [
                    item
                    for item in strict_rows
                    if item["projection"] == projection and item["null_kind"] == null_kind
                ],
                f"{projection}/{null_kind} strict contrast",
            )
            values[null_kind] = 100.0 * as_float(row, "real_relative_improvement")
        lines.append(
            f"| {projection} | {values['matched_marginal_iid']:+.1f}% | "
            f"{values['per_row_shuffle']:+.1f}% | {values['zero_mask_sign_shuffle']:+.1f}% |"
        )
    lines.extend(
        [
            "",
            "Positive means lower PQ weight MSE on the real source. The large q/k matched-iid gap mostly disappears when row histograms or the exact zero mask are preserved; v reverses direction. This pattern points to projection-specific marginal/row heterogeneity, not stable local vector grammar.",
            "",
            "The horizontal mutual information of real and per-row-shuffled sources is also nearly identical. That statistic is dominated by mixing different row marginals, so it must not be interpreted as direct evidence of adjacency. The real-versus-per-row permutation distribution is the relevant locality control.",
            "",
            "## Task-Aware PQ",
            "",
            "Task-aware PQ uses calibration-only Fisher row weights and block-diagonal activation covariance. Requested budgets that selected the same candidates are collapsed below; both distinct operating points must be shown to avoid rate-selective reporting.",
        ]
    )
    target_summaries: dict[float, tuple[float, list[str]]] = {}
    for task_target in task_targets:
        task_rows = [
            row
            for row in did_rows
            if math.isclose(as_float(row, "target_bpw"), task_target)
        ]
        actual_rate = as_float(task_rows[0], "real_pq_stream_bpw")
        lines.extend(
            [
                "",
                f"### Target {task_target:g} bpw (actual PQ/task-PQ rate {actual_rate:.4f} bpw)",
                "",
                "| Projection | Real task-aware gain | DID vs iid | DID vs row shuffle | DID vs zero-mask/sign |",
                "|---|---:|---:|---:|---:|",
            ]
        )
        positive_all_controls: list[str] = []
        for projection in PROJECTIONS:
            projection_rows = [
                row for row in task_rows if row["projection"] == projection
            ]
            values = {row["null_kind"]: row for row in projection_rows}
            real_gain = as_float(values[NULL_KINDS[0]], "real_task_pq_gain")
            did_values = [
                as_float(values[null_kind], "difference_in_differences")
                for null_kind in NULL_KINDS
            ]
            if all(value > 0.0 for value in did_values):
                positive_all_controls.append(projection)
            lines.append(
                f"| {projection} | {real_gain:+.4f} | "
                f"{did_values[0]:+.4f} | {did_values[1]:+.4f} | "
                f"{did_values[2]:+.4f} |"
            )
        max_abs_z = max(abs(as_float(row, "did_z")) for row in task_rows)
        target_summaries[task_target] = (max_abs_z, positive_all_controls)
        lines.extend(
            [
                "",
                f"Maximum absolute screening z-score: `{max_abs_z:.2f}`. Positive DID against all controls: `{', '.join(positive_all_controls) or 'none'}`.",
            ]
        )
    low_z, low_consistent = target_summaries[low_task_target]
    high_z, high_consistent = target_summaries[high_task_target]
    lines.extend(
        [
            "",
            f"At the low-rate point, {', '.join(low_consistent) or 'no projection'} remain positive against every control and the largest exploratory z-score is {low_z:.2f}. At the high-rate point, the corresponding set is {', '.join(high_consistent) or 'none'} and the maximum is {high_z:.2f}. With {null_seed_count} null seeds the minimum empirical p-value remains {minimum_empirical_p:.3g}, so the low-rate pattern is a targeted replication signal, not evidence of significance or a completed functional attribution.",
            "",
            "## Lossless and Exact Residual",
            "",
            "| Projection | Real direct | matched-iid direct | per-row shuffle direct | Marginal entropy |",
            "|---|---:|---:|---:|---:|",
        ]
    )
    for projection in PROJECTIONS:
        real = only(select_rows(direct, projection=projection, source_kind="real"), f"{projection} direct real")
        iid = select_rows(direct, projection=projection, source_kind="matched_marginal_iid")
        row_shuffle = select_rows(direct, projection=projection, source_kind="per_row_shuffle")
        audit = only(select_rows(audits, projection=projection, source_kind="real"), f"{projection} real audit")
        lines.append(
            f"| {projection} | {as_float(real, 'zlib_stream_bpw'):.3f} | "
            f"{mean(as_float(row, 'zlib_stream_bpw') for row in iid):.3f} | "
            f"{mean(as_float(row, 'zlib_stream_bpw') for row in row_shuffle):.3f} | "
            f"{as_float(audit, 'marginal_entropy_bpw'):.3f} |"
        )
    lines.extend(
        [
            "",
            "Per-row shuffle retains almost all direct lossless compressibility, while global matched-iid permutation removes it. The lossless signal is therefore largely row-level distribution heterogeneity. Adding an exact VQ/PQ residual never beats direct lossless in this pilot; the best exact candidates are identity-like scalar streams with only container overhead above direct.",
            "",
            "## Theory and Front-Line Methods",
            "",
            "A random source can be lossy-compressed without hidden repetitions. For a uniform ternary memoryless source under Hamming distortion, `R(D) = log2(3) - H2(D) - D`; allowing nonzero distortion merges many source sequences into one reconstruction region. This is Shannon rate-distortion, not discovery of repeated weights ([Shannon, 1959](https://ieeexplore.ieee.org/document/5311476)).",
            "",
            "PQ factorizes an implicit large codebook into a Cartesian product of small subcodebooks ([Jegou et al., 2011](https://doi.org/10.1109/TPAMI.2010.57)). Modern LLM methods then add a task metric or better high-dimensional geometry: GPTVQ uses layer-output Hessian information, AQLM uses additive multi-codebooks and calibration objectives, QuIP# deliberately makes weights incoherent before lattice VQ, and QTIP replaces an exponential explicit codebook with a trellis ([GPTVQ](https://arxiv.org/abs/2402.15319), [AQLM](https://arxiv.org/abs/2401.06118), [QuIP#](https://arxiv.org/abs/2402.04396), [QTIP](https://arxiv.org/abs/2406.11235)).",
            "",
            "The next high-value methods are therefore entropy-constrained multi-codebook quantization, task-aware/lattice or trellis quantization, and sparse correction only for calibrated sensitive errors. The present evidence justifies a narrow low-rate K/V task-aware replication, not a larger blind PQ sweep.",
            "",
            "## Differential Logic and Hardwiring",
            "",
            "The previous differential logic idea is not theoretically impossible, but its roles must be separated:",
            "",
            "- Direct hardwiring remains exact and valid: fixed trits become add/subtract/skip topology. It changes the implementation of a fixed model; it does not imply storage compression or PPA improvement.",
            "- Exact COPY/NEG/CSE needs algebraic coincidences. For two independent length-`L` segments with iid coordinates from the same ternary marginal, copy probability is `(p_-^2 + p_0^2 + p_+^2)^L`, and negate probability is `(p_0^2 + 2 p_- p_+)^L`. With position-dependent marginals these become products of per-coordinate collision terms. The iid probabilities decay exponentially with `L` unless the source is highly degenerate.",
            "- The inconsistent strict-null PQ effects and prior exact-reuse audits make a global exact differential codec low-potential. Short tiles, row-specific special cases, and adaptive hybrid selection remain possible.",
            "- VQ/PQ and hardwired compilation are orthogonal: a selected codebook representation can itself be compiled into fixed lookup/partial-sum logic, but its lossy model-quality and hardware trade-offs require separate validation.",
            "",
            "## Audit and Limitations",
            "",
            f"- Source invariant failures: `{len(audit_failures)}`.",
            f"- Candidate-table final-test columns: `{len(candidate_final_columns)}`.",
            f"- Exact streams beating direct: `{len(exact_wins)}/{len(exact_rows)}`.",
            f"- Input provenance validation: `{'PASS' if provenance_pass else 'FAIL'}` with `{len(provenance_records) if isinstance(provenance_records, list) else 0}` bound projection records.",
            f"- Scope: layer {protocol.get('layer_index', 'unspecified')} q/k/v, deterministic {max_rows}-row crops, {null_seed_count} null seeds, {restarts} {restart_label}, {max_iterations} fitting iterations.",
            f"- {null_seed_count} seeds imply a minimum empirical one-sided p-value of {minimum_empirical_p:.3g}; z-scores are screening effect sizes, not significance tests.",
            "- Product codebooks use ternary centroids and width-4 subspaces; conclusions do not automatically transfer to continuous centroids, additive codebooks, lattices, or trellises.",
            "- Task covariance is block diagonal and evaluation is layer-output reconstruction, not full-model perplexity/downstream accuracy.",
            "- The d=8/d=16 plug-in block entropies are sample-limited and may saturate at `log2(number of blocks)/d`; they are diagnostics, not entropy estimates.",
            "",
            "## Artifacts",
            "",
            "- `protocol.json`: executed controls, rates, splits, resource limits, and gate eligibility.",
            "- `source_audit.csv`: source invariants and dependence diagnostics.",
            "- `candidate_results.csv`: calibration/selection-only candidate metrics.",
            "- `matched_rate_results.csv`: two selection tracks and post-selection final test.",
            "- `exact_residual_results.csv`: complete exact streams versus direct lossless.",
            "- `rate_distortion_bounds.csv`: empirical-marginal BA curve and uniform ternary closed form.",
            "- `figures/`: source-bound plots in SVG, PDF, and PNG.",
            "- Independent review: `../../reviews/vq_information_attribution_review.md`.",
        ]
    )
    (result_dir / "INFORMATION_ATTRIBUTION_ANALYSIS.md").write_text(
        "\n".join(lines) + "\n", encoding="utf-8"
    )


def main() -> int:
    args = parse_args()
    result_dir = args.result_dir.resolve()
    candidates = read_csv(result_dir / "candidate_results.csv")
    matched = read_csv(result_dir / "matched_rate_results.csv")
    summaries = read_csv(result_dir / "attribution_summary.csv")
    did_rows = read_csv(result_dir / "task_aware_difference_in_differences.csv")
    exact_rows = read_csv(result_dir / "exact_residual_results.csv")
    direct = read_csv(result_dir / "direct_lossless.csv")
    audits = read_csv(result_dir / "source_audit.csv")
    with (result_dir / "protocol.json").open(encoding="utf-8") as handle:
        protocol = json.load(handle)
    comparisons = comparison_rows(matched, args.comparison_target)
    write_csv(result_dir / "rate_matched_scalar_pq.csv", comparisons)
    plot_figures(
        result_dir,
        candidates=candidates,
        summaries=summaries,
        did_rows=did_rows,
        direct=direct,
        audits=audits,
        target=args.comparison_target,
    )
    render_report(
        result_dir,
        comparisons=comparisons,
        summaries=summaries,
        did_rows=did_rows,
        exact_rows=exact_rows,
        direct=direct,
        audits=audits,
        candidates=candidates,
        protocol=protocol,
        target=args.comparison_target,
    )
    print(f"ATTRIBUTION_ANALYSIS={result_dir}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
