#!/usr/bin/env python3
"""Merge structural, Yosys, and controlled DC evidence across HVQ crops."""

from __future__ import annotations

import argparse
import csv
import itertools
import json
from pathlib import Path
from typing import Mapping, Sequence

import numpy as np

if __package__:
    from . import collect_hierarchical_vq_dc as dc_collect
    from . import generate_hierarchical_vq_rtl as rtlgen
    from . import hierarchical_vq
    from . import hierarchical_vq_experiment
    from . import scan_hvq_hardware_windows as window_scan
    from . import vq_core
    from . import vq_experiment
else:
    import collect_hierarchical_vq_dc as dc_collect
    import generate_hierarchical_vq_rtl as rtlgen
    import hierarchical_vq
    import hierarchical_vq_experiment
    import scan_hvq_hardware_windows as window_scan
    import vq_core
    import vq_experiment


ROLE_BY_REPRESENTATION = {
    "direct_hardwired_ternary": "direct",
    "approximate_hierarchical_vq": "hybrid",
    "exact_hierarchical_vq_plus_residual": "exact_residual",
}


def parse_case(value: str) -> tuple[str, Path, Path, Path]:
    parts = value.split("=", 3)
    if len(parts) != 4 or not all(parts):
        raise argparse.ArgumentTypeError(
            "case must be ID=PROJECT=HYBRID_ARTIFACT=WEIGHT_ARTIFACT"
        )
    return parts[0], Path(parts[1]), Path(parts[2]), Path(parts[3])


def read_csv(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def write_csv(path: Path, rows: Sequence[Mapping[str, object]]) -> None:
    fields: list[str] = []
    seen = set()
    for row in rows:
        for field in row:
            if field not in seen:
                seen.add(field)
                fields.append(field)
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields)
        writer.writeheader()
        writer.writerows(rows)


def structural_features(
    project: Path,
    artifact: Path,
    weight_artifact: Path,
) -> dict[str, object]:
    status = json.loads(
        (project / "results" / "flow_status.json").read_text(encoding="utf-8")
    )
    plan, metadata = hierarchical_vq_experiment.load_hybrid_artifact(artifact)
    weights, _, weight_metadata = vq_experiment.load_weight_artifact(
        weight_artifact
    )
    blocks, _ = vq_core.blockify_rows(weights, int(metadata["vector_dim"]))
    row_start = int(status.get("row_start", 0))
    group_start = int(status.get("group_start", 0))
    rows = int(status["rows"])
    groups = int(status["groups"])
    original = blocks[
        row_start : row_start + rows,
        group_start : group_start + groups,
    ].copy()
    compact = rtlgen.compact_plan_for_crop(
        plan,
        blocks,
        rows=rows,
        groups=groups,
        row_start=row_start,
        group_start=group_start,
    )
    reconstructed = hierarchical_vq.reconstruct_hybrid_blocks(original, compact)
    residual = original.astype(np.int16) - reconstructed.astype(np.int16)
    proxy = hierarchical_vq.hybrid_gate_proxy(original, compact)
    head_count, max_fanout, fanout_square_sum, routing_distance = (
        window_scan.head_routing_features(compact)
    )
    zero_rows = int(np.count_nonzero(np.all(original == 0, axis=(1, 2))))
    return {
        **proxy,
        "row_start": row_start,
        "group_start": group_start,
        "rows": rows,
        "groups": groups,
        "vector_dim": int(status["vector_dim"]),
        "weight_count": int(original.size),
        "hardwired_blocks": int(
            np.count_nonzero(compact.route_kind != hierarchical_vq.ROUTE_FALLBACK)
        ),
        "fallback_blocks": int(
            np.count_nonzero(compact.route_kind == hierarchical_vq.ROUTE_FALLBACK)
        ),
        "compact_head_count": head_count,
        "max_head_fanout": max_fanout,
        "head_fanout_square_sum": fanout_square_sum,
        "routing_row_distance": routing_distance,
        "residual_nonzero_coefficients": int(np.count_nonzero(residual)),
        "residual_nonzero_blocks": int(
            np.count_nonzero(np.any(residual != 0, axis=2))
        ),
        "approximate_mismatch_count": int(
            np.count_nonzero(original != reconstructed)
        ),
        "zero_output_rows": zero_rows,
        "expected_constant_output_warnings": zero_rows
        * int(status["acc_width"]),
        "weight_region_sha256_16": weight_metadata["region_sha256_16"],
        "route_sha256_16": metadata["route_sha256_16"],
    }


def complete_archive(root: Path, row: Mapping[str, object]) -> bool:
    run_dir = root / str(row.get("run_id", ""))
    return (
        int(row.get("wrapper_returncode", 1)) == 0
        and (run_dir / "payload.json").is_file()
        and (run_dir / "summary.txt").is_file()
        and (run_dir / "remote_bundle").is_dir()
    )


def merge_dc_specs(
    archive_root: Path,
    q_manifest: Path,
    manifests: Sequence[Path],
    features: Mapping[str, Mapping[str, object]],
) -> list[dict[str, object]]:
    selected: dict[tuple[str, str], dict[str, object]] = {}
    for row in json.loads(q_manifest.read_text(encoding="utf-8")):
        if abs(float(row["clock_period_ns"]) - 6.0) > 1e-12:
            continue
        role = ROLE_BY_REPRESENTATION[str(row["representation"])]
        selected[("q_proj", role)] = {
            **row,
            "case_id": "q_proj",
            "projection": "q_proj",
            "role": role,
        }
    for manifest in manifests:
        for row in json.loads(manifest.read_text(encoding="utf-8")):
            if complete_archive(archive_root, row):
                selected[(str(row["projection"]), str(row["role"]))] = dict(row)

    by_case: dict[str, dict[str, dict[str, object]]] = {}
    for (case_id, role), row in selected.items():
        by_case.setdefault(case_id, {})[role] = row
    specs = []
    for case_id in sorted(by_case):
        roles = by_case[case_id]
        if "direct" not in roles:
            raise ValueError(f"{case_id} has no direct DC baseline")
        baseline = str(roles["direct"]["run_id"])
        expected_lint52 = int(features[case_id]["expected_constant_output_warnings"])
        for role in ("direct", "hybrid", "exact_residual"):
            if role not in roles:
                continue
            row = {
                **roles[role],
                "case_id": case_id,
                "comparison_id": f"{case_id}_{role}_vs_direct",
                "expected_constant_output_warnings": expected_lint52,
                "expected_final_lint1_warnings": 0,
            }
            if role != "direct":
                row["baseline_run_id"] = baseline
            else:
                row.pop("baseline_run_id", None)
            specs.append(row)
    return specs


def fit_nonnegative_ridge(
    x: np.ndarray,
    y: np.ndarray,
    *,
    alpha: float = 1.0,
) -> np.ndarray:
    """Small deterministic NNLS ridge fit by enumerating active features."""
    matrix = np.asarray(x, dtype=np.float64)
    target = np.asarray(y, dtype=np.float64)
    if matrix.ndim != 2 or target.shape != (matrix.shape[0],):
        raise ValueError("cost-model training arrays have invalid shapes")
    scale = np.sqrt(np.mean(matrix * matrix, axis=0))
    scale = np.where(scale > 1e-12, scale, 1.0)
    normalized = matrix / scale
    best_loss = float("inf")
    best = np.zeros(matrix.shape[1], dtype=np.float64)
    for size in range(1, matrix.shape[1] + 1):
        for active in itertools.combinations(range(matrix.shape[1]), size):
            columns = normalized[:, active]
            gram = columns.T @ columns + alpha * np.eye(size)
            coefficients = np.linalg.solve(gram, columns.T @ target)
            if np.any(coefficients < -1e-9):
                continue
            prediction = columns @ np.maximum(coefficients, 0.0)
            loss = float(
                np.sum((prediction - target) ** 2)
                + alpha * np.sum(coefficients * coefficients)
            )
            if loss < best_loss:
                best_loss = loss
                best = np.zeros(matrix.shape[1], dtype=np.float64)
                best[np.asarray(active)] = np.maximum(coefficients, 0.0)
    return best / scale


def fit_cost_model(
    exact_rows: Sequence[Mapping[str, object]],
) -> dict[str, object]:
    feature_names = [
        "proxy_term_delta",
        "hardwired_blocks",
        "residual_nonzero_coefficients",
        "negative_zero_route_interaction",
    ]
    x = np.asarray(
        [
            [
                float(row["hybrid_proxy_terms"])
                - float(row["direct_nonzero_terms"]),
                float(row["hardwired_blocks"]),
                float(row["residual_nonzero_coefficients"]),
                -float(row["zero_output_rows"])
                * float(row["hardwired_blocks"]),
            ]
            for row in exact_rows
        ],
        dtype=np.float64,
    )
    y = np.asarray([float(row["area_delta_um2"]) for row in exact_rows])
    coefficients = fit_nonnegative_ridge(x, y)
    prediction = x @ coefficients
    mean = float(y.mean())
    denominator = float(np.sum((y - mean) ** 2))
    r2 = 1.0 - float(np.sum((prediction - y) ** 2)) / denominator if denominator else 0.0
    loo_rows = []
    for index, row in enumerate(exact_rows):
        keep = np.arange(len(exact_rows)) != index
        if int(np.count_nonzero(keep)) < 2:
            continue
        held_coefficients = fit_nonnegative_ridge(x[keep], y[keep])
        predicted = float(x[index] @ held_coefficients)
        actual = float(y[index])
        loo_rows.append(
            {
                "case_id": row["case_id"],
                "actual_area_delta_um2": actual,
                "predicted_area_delta_um2": predicted,
                "absolute_error_um2": abs(predicted - actual),
                "sign_match": bool(
                    np.sign(predicted) == np.sign(actual)
                    or abs(actual) < 1e-9
                ),
            }
        )
    loo_mae = float(np.mean([row["absolute_error_um2"] for row in loo_rows]))
    sign_accuracy = float(np.mean([row["sign_match"] for row in loo_rows]))
    transferable = sign_accuracy >= 0.75 and loo_mae <= max(25.0, float(np.mean(np.abs(y))))
    return {
        "feature_names": feature_names,
        "coefficients": {
            name: float(value) for name, value in zip(feature_names, coefficients)
        },
        "ridge_alpha_normalized": 1.0,
        "training_case_count": len(exact_rows),
        "training_r2": r2,
        "leave_one_case_out_mae_um2": loo_mae,
        "leave_one_case_out_sign_accuracy": sign_accuracy,
        "transferable_for_unsynthesized_tiles": transferable,
        "loo_predictions": loo_rows,
        "claim_boundary": (
            "Screening regression over a small crop set; coefficients are not "
            "causal cell costs or signoff PPA."
        ),
    }


def render_report(
    rows: Sequence[Mapping[str, object]],
    cost_model: Mapping[str, object],
) -> str:
    exact = [row for row in rows if row["role"] == "exact_residual"]
    payload_modes = ", ".join(
        sorted({str(row.get("compile_mode", "unknown")) for row in rows})
    )
    lines = [
        "# Multi-Case Synthesis-Calibrated HVQ Hardware Report",
        "",
        "## Scope",
        "",
        "- Fixed 16x128 ternary crops, Chisel 7.11.0, SCC28 TT 0.8V 25C.",
        f"- DC payload modes: `{payload_modes}` at 6 ns, default effort, and no area constraint.",
        "- Legacy payload mode labels are not proof of the executed Tcl command; use the V4 archived-Tcl verifier for new claims.",
        "- RTL equivalence uses independent three-way Icarus tests; Yosys is generic synthesis.",
        "- DC values are pre-layout estimates; power is vectorless and not activity PPA.",
        "",
        "## Exact-Residual Results",
        "",
        "| Case | Routes | Zero rows | Residual | Area delta | Delay delta | Decision |",
        "|---|---:|---:|---:|---:|---:|---|",
    ]
    for row in exact:
        lines.append(
            f"| {row['case_id']} | {row['hardwired_blocks']} | "
            f"{row['zero_output_rows']} | {row['residual_nonzero_coefficients']} | "
            f"{float(row['area_delta_pct']):+.3f}% | "
            f"{float(row['critical_path_delta_pct']):+.3f}% | "
            f"{row['adaptive_decision']} |"
        )
    lines.extend(
        [
            "",
            "The zero-reuse o_proj control maps direct, hybrid, and exact RTL to",
            "the same area and delay, showing that the generator abstraction has no",
            "irreducible fixed overhead when all routes fall back direct.",
            "",
            "## Cost Model",
            "",
            f"- Training R2: {float(cost_model['training_r2']):.3f}.",
            f"- Leave-one-case-out sign accuracy: {float(cost_model['leave_one_case_out_sign_accuracy']):.3f}.",
            f"- Leave-one-case-out MAE: {float(cost_model['leave_one_case_out_mae_um2']):.2f} um2.",
            f"- Transferable for unsynthesized tiles: **{cost_model['transferable_for_unsynthesized_tiles']}**.",
            "",
            "If the model is non-transferable, uncertain tiles must remain direct or",
            "be evaluated synthesis-in-the-loop. No layer-wide area, power, timing, or",
            "compression claim follows from these crop measurements.",
            "",
        ]
    )
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--case", action="append", type=parse_case, required=True)
    parser.add_argument("--q-manifest", type=Path, required=True)
    parser.add_argument("--dc-manifest", action="append", type=Path, required=True)
    parser.add_argument("--yosys-csv", action="append", type=Path, required=True)
    parser.add_argument("--archive-root", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()

    case_specs = {case_id: (project, artifact, weight) for case_id, project, artifact, weight in args.case}
    features = {
        case_id: structural_features(project, artifact, weight)
        for case_id, (project, artifact, weight) in case_specs.items()
    }
    specs = merge_dc_specs(
        args.archive_root,
        args.q_manifest,
        args.dc_manifest,
        features,
    )
    args.output.mkdir(parents=True, exist_ok=True)
    (args.output / "multicase_dc_merged_manifest.json").write_text(
        json.dumps(specs, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    dc_rows = [dc_collect.collect_run(args.archive_root, spec) for spec in specs]
    dc_comparisons = dc_collect.build_comparisons(dc_rows)
    write_csv(args.output / "multicase_dc_synthesis.csv", dc_rows)
    write_csv(args.output / "multicase_dc_comparisons.csv", dc_comparisons)

    yosys_rows = []
    for path in args.yosys_csv:
        yosys_rows.extend(
            row for row in read_csv(path) if row["stage"] == "yosys_synthesis"
        )
    yosys_by_key = {(row["project"], row["role"]): row for row in yosys_rows}
    dc_by_key = {(row["case_id"], row["role"]): row for row in dc_rows}
    summary_rows = []
    for case_id in sorted(case_specs):
        direct = dc_by_key[(case_id, "direct")]
        for role in ("direct", "hybrid", "exact_residual"):
            row = dc_by_key.get((case_id, role))
            if row is None:
                continue
            area_delta = float(row["total_cell_area"]) - float(direct["total_cell_area"])
            area_delta_pct = 100.0 * area_delta / float(direct["total_cell_area"])
            delay_delta = float(row["critical_path_ns"]) - float(direct["critical_path_ns"])
            delay_delta_pct = 100.0 * delay_delta / float(direct["critical_path_ns"])
            if role == "direct":
                decision = "BASELINE_DIRECT"
            elif role == "hybrid":
                decision = "REJECT_NONEXACT"
            elif area_delta_pct <= -1.0:
                decision = "STRONG_MEASURED_ACCEPT_EXACT"
            elif area_delta_pct <= -0.25:
                decision = "WEAK_MEASURED_ACCEPT_EXACT"
            elif area_delta_pct < 0.25:
                decision = "INCONCLUSIVE_FALLBACK_DIRECT"
            else:
                decision = "REJECT_TO_DIRECT"
            yosys = yosys_by_key.get((case_specs[case_id][0].name, role), {})
            summary_rows.append(
                {
                    "case_id": case_id,
                    "role": role,
                    **features[case_id],
                    "rtl_exact": role != "hybrid",
                    "rtl_validation_pass": bool(yosys.get("three_way_sim_pass", "") == "True"),
                    "yosys_status": yosys.get("status", ""),
                    "yosys_generic_cells": yosys.get("generic_cell_count", ""),
                    "dc_status": row["status"],
                    "dc_area_um2": float(row["total_cell_area"]),
                    "dc_critical_path_ns": float(row["critical_path_ns"]),
                    "area_delta_um2": area_delta,
                    "area_delta_pct": area_delta_pct,
                    "critical_path_delta_ns": delay_delta,
                    "critical_path_delta_pct": delay_delta_pct,
                    "adaptive_decision": decision,
                    "ppa_claim_scope": "pre_layout_dc_estimate_not_signoff",
                }
            )
    write_csv(args.output / "multicase_hardware_summary.csv", summary_rows)
    exact_rows = [row for row in summary_rows if row["role"] == "exact_residual"]
    cost_model = fit_cost_model(exact_rows)
    (args.output / "synthesis_cost_model.json").write_text(
        json.dumps(cost_model, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    (args.output / "hardware_multicase_report.md").write_text(
        render_report(summary_rows, cost_model), encoding="utf-8"
    )
    failed = [row["run_id"] for row in dc_rows if row["status"] == "FAIL"]
    return 2 if failed else 0


if __name__ == "__main__":
    raise SystemExit(main())
