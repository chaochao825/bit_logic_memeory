#!/usr/bin/env python3
"""Join VQ rate, error, PPL, and synthesis results into system Pareto rows."""

from __future__ import annotations

import argparse
import csv
import math
from pathlib import Path
from typing import Dict, Mapping, Sequence

if __package__:
    from . import vq_experiment
else:
    import vq_experiment


def read_optional(path: Path) -> list[Dict[str, str]]:
    if not path.exists():
        return []
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def finite_float(value: object, default: float = math.inf) -> float:
    try:
        result = float(value)
    except (TypeError, ValueError):
        return default
    return result if math.isfinite(result) else default


def pareto_flags(rows: Sequence[Mapping[str, object]]) -> set[int]:
    ordered = sorted(
        enumerate(rows),
        key=lambda pair: (
            finite_float(pair[1].get("practical_bpw")),
            finite_float(pair[1].get("output_nmse")),
        ),
    )
    best_error = math.inf
    selected = set()
    for index, row in ordered:
        error = finite_float(row.get("output_nmse"))
        if error < best_error - 1e-15:
            selected.add(index)
            best_error = error
    return selected


def matching_ppl_rows(
    rate: Mapping[str, str],
    candidates: Sequence[Mapping[str, str]],
) -> list[Mapping[str, str]]:
    requested_escape = finite_float(
        rate.get("escape_fraction_requested")
    )
    practical_bpw = finite_float(rate.get("practical_bpw"))
    matched = []
    for row in candidates:
        explicit_escape = row.get("escape_fraction_requested", "")
        if explicit_escape:
            if abs(
                finite_float(explicit_escape) - requested_escape
            ) > 1e-12:
                continue
        elif abs(requested_escape) > 1e-12:
            # Historical PPL rows evaluate the plain VQ artifact only.
            continue
        row_bpw = finite_float(row.get("practical_bpw"))
        if (
            not math.isinf(practical_bpw)
            and not math.isinf(row_bpw)
            and abs(row_bpw - practical_bpw) > 1e-9
        ):
            continue
        matched.append(row)
    return matched


def best_gemv_comparison(
    rows: Sequence[Mapping[str, str]],
    scalar_rows: Sequence[Mapping[str, str]],
) -> dict[str, object]:
    scalar_by_key = {
        (
            row.get("vector_dim", ""),
            row.get("reuse_rows", ""),
            row.get("clock_period_ns", ""),
        ): row
        for row in scalar_rows
        if row.get("synth_status") in {"PASS", "WARN"}
    }
    candidates = []
    for row in rows:
        if (
            row.get("design_kind") != "vq_partial_tile"
            or row.get("synth_status") not in {"PASS", "WARN"}
        ):
            continue
        scalar = scalar_by_key.get(
            (
                row.get("vector_dim", ""),
                row.get("reuse_rows", ""),
                row.get("clock_period_ns", ""),
            )
        )
        if scalar is None:
            continue
        area = finite_float(row.get("total_cell_area"))
        scalar_area = finite_float(scalar.get("total_cell_area"))
        delay = finite_float(row.get("critical_path_ns"))
        scalar_delay = finite_float(scalar.get("critical_path_ns"))
        if math.isinf(area) or math.isinf(scalar_area) or scalar_area == 0.0:
            continue
        area_reduction = 100.0 * (1.0 - area / scalar_area)
        delay_change = (
            math.inf
            if math.isinf(delay)
            or math.isinf(scalar_delay)
            or scalar_delay == 0.0
            else 100.0 * (delay / scalar_delay - 1.0)
        )
        candidates.append(
            (
                area_reduction,
                {
                    "best_vq_gemv_method": row.get("method", ""),
                    "best_vq_gemv_reuse_rows": row.get("reuse_rows", ""),
                    "best_vq_gemv_clock_period_ns": row.get(
                        "clock_period_ns", ""
                    ),
                    "best_vq_gemv_area": area,
                    "matched_scalar_area": scalar_area,
                    "vq_gemv_area_reduction_vs_scalar_pct": area_reduction,
                    "best_vq_gemv_delay_ns": (
                        "" if math.isinf(delay) else delay
                    ),
                    "matched_scalar_delay_ns": (
                        "" if math.isinf(scalar_delay) else scalar_delay
                    ),
                    "vq_gemv_delay_change_vs_scalar_pct": (
                        "" if math.isinf(delay_change) else delay_change
                    ),
                    "vq_gemv_area_break_even": area_reduction > 0.0,
                },
            )
        )
    if not candidates:
        return {
            "best_vq_gemv_method": "",
            "best_vq_gemv_reuse_rows": "",
            "best_vq_gemv_clock_period_ns": "",
            "best_vq_gemv_area": "",
            "matched_scalar_area": "",
            "vq_gemv_area_reduction_vs_scalar_pct": "",
            "best_vq_gemv_delay_ns": "",
            "matched_scalar_delay_ns": "",
            "vq_gemv_delay_change_vs_scalar_pct": "",
            "vq_gemv_area_break_even": False,
        }
    return max(candidates, key=lambda item: item[0])[1]


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser()
    parser.add_argument("--repo-root", type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument("--rate", type=Path, default=Path("results/vq_rate_distortion.csv"))
    parser.add_argument("--error", type=Path, default=Path("results/vq_layer_output_error.csv"))
    parser.add_argument("--ppl", type=Path, default=Path("results/vq_end_to_end_ppl.csv"))
    parser.add_argument(
        "--codebook-synthesis", type=Path, default=Path("results/codebook_synthesis.csv")
    )
    parser.add_argument(
        "--gemv-synthesis", type=Path, default=Path("results/vq_gemv_synthesis.csv")
    )
    parser.add_argument(
        "--output", type=Path, default=Path("results/vq_system_pareto.csv")
    )
    return parser


def resolve(repo_root: Path, path: Path) -> Path:
    return path if path.is_absolute() else repo_root / path


def main() -> int:
    args = build_parser().parse_args()
    repo_root = args.repo_root.resolve()
    rate_rows = read_optional(resolve(repo_root, args.rate))
    error_rows = read_optional(resolve(repo_root, args.error))
    ppl_rows = read_optional(resolve(repo_root, args.ppl))
    codebook_rows = read_optional(resolve(repo_root, args.codebook_synthesis))
    gemv_rows = read_optional(resolve(repo_root, args.gemv_synthesis))
    if not rate_rows or not error_rows:
        raise SystemExit("rate and error CSV files are required")

    error_by_key = {
        (row["artifact_id"], row["escape_fraction_requested"]): row
        for row in error_rows
    }
    ppl_by_hash: Dict[str, list[Dict[str, str]]] = {}
    for row in ppl_rows:
        codebook_hash = row.get("codebook_sha256_16", "")
        if codebook_hash:
            ppl_by_hash.setdefault(codebook_hash, []).append(row)
    synth_by_hash: Dict[str, list[Dict[str, str]]] = {}
    for row in codebook_rows:
        codebook_hash = row.get("codebook_sha256_16", "")
        if codebook_hash:
            synth_by_hash.setdefault(codebook_hash, []).append(row)
    gemv_by_hash: Dict[str, list[Dict[str, str]]] = {}
    scalar_gemv_rows = []
    for row in gemv_rows:
        codebook_hash = row.get("codebook_sha256_16", "")
        if codebook_hash:
            gemv_by_hash.setdefault(codebook_hash, []).append(row)
        elif row.get("design_kind") == "scalar_partial_tile":
            scalar_gemv_rows.append(row)

    joined = []
    for rate in rate_rows:
        key = (rate["artifact_id"], rate["escape_fraction_requested"])
        error = error_by_key.get(key)
        if error is None:
            continue
        bpw = finite_float(rate.get("practical_bpw"))
        nmse = finite_float(error.get("output_nmse"))
        codebook_hash = rate.get("codebook_sha256_16", "")
        synth = synth_by_hash.get(codebook_hash, [])
        escape_fraction = finite_float(
            rate.get("escape_fraction_requested")
        )
        hardware_escape_path_included = abs(escape_fraction) <= 1e-12
        gemv = (
            gemv_by_hash.get(codebook_hash, [])
            if hardware_escape_path_included
            else []
        )
        gemv_comparison = best_gemv_comparison(gemv, scalar_gemv_rows)
        ppl = matching_ppl_rows(
            rate, ppl_by_hash.get(codebook_hash, [])
        )
        best_cse_area = min(
            (
                finite_float(row.get("total_cell_area"))
                for row in synth
                if row.get("method") in {"signed_cse", "width_aware_cse"}
                and row.get("synth_status") in {"PASS", "WARN"}
            ),
            default=math.inf,
        )
        direct_area = min(
            (
                finite_float(row.get("total_cell_area"))
                for row in synth
                if row.get("method") == "direct"
                and row.get("synth_status") in {"PASS", "WARN"}
            ),
            default=math.inf,
        )
        best_relative_ppl = min(
            (
                finite_float(row.get("relative_ppl_increase_pct"))
                for row in ppl
                if row.get("scenario") != "baseline_original_bitnet"
            ),
            default=math.inf,
        )
        joined.append(
            {
                **rate,
                "weight_mse": error.get("weight_mse", ""),
                "weight_exact_fraction": error.get("weight_exact_fraction", ""),
                "output_nmse": error.get("output_nmse", ""),
                "output_cosine": error.get("output_cosine", ""),
                "output_calibration_dataset": error.get("calibration_dataset", ""),
                "phase_a_rate_pass": bpw < 1.2,
                "phase_a_error_pass": nmse < 1e-3,
                "phase_a_joint_pass": bpw < 1.2 and nmse < 1e-3,
                "ppl_evaluated": bool(ppl),
                "ppl_escape_path_matched": bool(ppl),
                "best_relative_ppl_increase_pct": (
                    "" if math.isinf(best_relative_ppl) else best_relative_ppl
                ),
                "phase_b_ppl_pass": (
                    False
                    if math.isinf(best_relative_ppl)
                    else best_relative_ppl < 2.0
                ),
                "codebook_synthesis_evaluated": bool(synth),
                "direct_codebook_area": (
                    "" if math.isinf(direct_area) else direct_area
                ),
                "best_cse_codebook_area": (
                    "" if math.isinf(best_cse_area) else best_cse_area
                ),
                "cse_area_reduction_pct": (
                    ""
                    if math.isinf(direct_area)
                    or math.isinf(best_cse_area)
                    or direct_area == 0.0
                    else 100.0 * (1.0 - best_cse_area / direct_area)
                ),
                "vq_gemv_synthesis_evaluated": bool(gemv),
                "hardware_escape_path_included": (
                    hardware_escape_path_included
                ),
                **gemv_comparison,
                "phase_c_area_pass": bool(
                    gemv_comparison["vq_gemv_area_break_even"]
                ),
            }
        )

    selected = pareto_flags(joined)
    for index, row in enumerate(joined):
        row["rate_nmse_pareto"] = index in selected
        row["overall_go_candidate"] = bool(
            row["phase_a_joint_pass"]
            and row["phase_b_ppl_pass"]
            and finite_float(row.get("cse_area_reduction_pct"), -math.inf) > 0.0
            and row["phase_c_area_pass"]
        )
    output = resolve(repo_root, args.output)
    vq_experiment.write_csv(output, joined)
    print(f"SYSTEM_PARETO_ROWS={len(joined)}")
    print(f"PHASE_A_JOINT_PASS={sum(bool(row['phase_a_joint_pass']) for row in joined)}")
    print(f"OVERALL_GO_CANDIDATES={sum(bool(row['overall_go_candidate']) for row in joined)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
