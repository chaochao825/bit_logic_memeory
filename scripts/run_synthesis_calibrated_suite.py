#!/usr/bin/env python3
"""Run one frozen sparse-residual/codec protocol across a VQ manifest."""

from __future__ import annotations

import argparse
import csv
import json
from pathlib import Path
from typing import Iterable, Mapping, Sequence

import numpy as np

if __package__:
    from . import synthesis_calibrated_hybrid as hybrid
else:
    import synthesis_calibrated_hybrid as hybrid


def _read_csv(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def _write_csv(path: Path, rows: list[dict[str, object]]) -> None:
    if not rows:
        raise ValueError("cannot write an empty suite result")
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)


def _as_bool(value: object) -> bool:
    return str(value).strip().lower() in {"1", "true", "yes", "pass"}


def select_quality_rate_point(
    rows: Sequence[Mapping[str, object]],
    *,
    rate_limit: float = 1.58,
    nmse_limit: float = 1e-3,
) -> Mapping[str, object] | None:
    feasible = [
        row
        for row in rows
        if float(row["measured_total_bpw"]) < rate_limit
        and float(row["selection_output_nmse"]) < nmse_limit
    ]
    if not feasible:
        return None
    return min(
        feasible,
        key=lambda row: (
            float(row["measured_total_bpw"]),
            float(row["selection_output_nmse"]),
        ),
    )


def select_exact_point(
    rows: Sequence[Mapping[str, object]],
) -> Mapping[str, object] | None:
    exact = [row for row in rows if _as_bool(row["exact_source_reconstruction"])]
    if not exact:
        return None
    return min(exact, key=lambda row: float(row["measured_total_bpw"]))


def _artifact_metadata(path: Path) -> dict[str, object]:
    with np.load(path, allow_pickle=False) as data:
        return json.loads(str(data["metadata_json"].item()))


def _resolve(root: Path, value: str | Path) -> Path:
    path = Path(value)
    return path if path.is_absolute() else root / path


def run_suite(
    *,
    repo_root: Path,
    training_manifest: Path,
    output_dir: Path,
    residual_fractions: Sequence[float],
    low_ranks: Sequence[int],
    calibration_samples: int,
    selection_samples: int,
    factor_bits: int,
    rate_limit: float,
    nmse_limit: float,
) -> list[dict[str, object]]:
    root = repo_root.resolve()
    manifest_path = _resolve(root, training_manifest)
    cases = [row for row in _read_csv(manifest_path) if row.get("status") == "PASS"]
    if not cases:
        raise ValueError("training manifest has no PASS cases")
    output = _resolve(root, output_dir)
    suite_rows: list[dict[str, object]] = []
    all_sparse_rows: list[dict[str, object]] = []

    for case in cases:
        artifact_path = _resolve(root, case["artifact"])
        metadata = _artifact_metadata(artifact_path)
        weight_path = _resolve(root, str(metadata["weight_artifact"]))
        signal_path = _resolve(root, str(metadata["task_signal_artifact"]))
        case_id = str(case["artifact_id"])
        case_output = output / case_id
        result = hybrid.run_artifact_experiment(
            weight_path=weight_path,
            hybrid_path=artifact_path,
            signal_path=signal_path,
            output_dir=case_output,
            residual_fractions=residual_fractions,
            low_ranks=low_ranks,
            calibration_samples=calibration_samples,
            selection_samples=selection_samples,
            factor_bits=factor_bits,
        )
        sparse_rows = _read_csv(case_output / "sparse_residual_sweep.csv")
        direct_row = _read_csv(case_output / "direct_codec.csv")[0]
        feasible = select_quality_rate_point(
            sparse_rows, rate_limit=rate_limit, nmse_limit=nmse_limit
        )
        feasible_heldout_nmse: float | str = ""
        if feasible is not None:
            feasible_heldout_nmse = hybrid.evaluate_hybrid_stream_on_heldout(
                weight_path=weight_path,
                signal_path=signal_path,
                stream_path=_resolve(root, str(feasible["stream"])),
                calibration_samples=calibration_samples,
                selection_samples=selection_samples,
            )
            feasible["heldout_output_nmse"] = feasible_heldout_nmse
            feasible["final_test_evaluated"] = True
            _write_csv(case_output / "sparse_residual_sweep.csv", sparse_rows)
        exact = select_exact_point(sparse_rows)
        for sparse in sparse_rows:
            all_sparse_rows.append(
                {
                    "artifact_id": case_id,
                    "layer_index": case["layer_index"],
                    "projection": case["projection"],
                    **sparse,
                }
            )
        exact_bpw = float(exact["measured_total_bpw"]) if exact else float("nan")
        direct_bpw = float(direct_row["total_bpw"])
        suite_rows.append(
            {
                "artifact_id": case_id,
                "layer_index": int(case["layer_index"]),
                "projection": case["projection"],
                "rows": int(result["weights"][0]),
                "cols": int(result["weights"][1]),
                "source_error_count": int(result["error_count"]),
                "base_selection_output_nmse": result[
                    "base_selection_output_nmse"
                ],
                "base_heldout_output_nmse": result["base_heldout_output_nmse"],
                "direct_lossless_bpw": direct_bpw,
                "quality_rate_feasible": feasible is not None,
                "feasible_bpw": (
                    float(feasible["measured_total_bpw"]) if feasible else ""
                ),
                "feasible_selection_output_nmse": (
                    float(feasible["selection_output_nmse"]) if feasible else ""
                ),
                "feasible_heldout_output_nmse": (
                    feasible_heldout_nmse if feasible else ""
                ),
                "feasible_residual_fraction": (
                    float(feasible["selected_fraction_of_weights"])
                    if feasible
                    else ""
                ),
                "exact_hybrid_available": exact is not None,
                "exact_hybrid_bpw": exact_bpw if exact else "",
                "exact_hybrid_beats_1p58": bool(exact and exact_bpw < rate_limit),
                "exact_hybrid_beats_direct_lossless": bool(
                    exact and exact_bpw < direct_bpw
                ),
                "hardware_gate_status": "PENDING_SYNTHESIS",
                "joint_quality_rate_hardware_status": "PENDING_SYNTHESIS",
            }
        )

    _write_csv(output / "suite_summary.csv", suite_rows)
    _write_csv(output / "suite_sparse_points.csv", all_sparse_rows)
    report_lines = [
        "# Synthesis-Calibrated Hybrid VQ Suite",
        "",
        "This report selects correction operating points on selection NMSE.",
        "Six predeclared bases are reported once on final test; among correction",
        "candidates, only the selected operating point is evaluated there.",
        "Hardware gates remain pending standard-cell synthesis.",
        "",
        f"- Cases: {len(suite_rows)}",
        "- Quality-rate feasible: "
        + str(sum(_as_bool(row["quality_rate_feasible"]) for row in suite_rows)),
        "- Exact hybrid below 1.58 bpw: "
        + str(sum(_as_bool(row["exact_hybrid_beats_1p58"]) for row in suite_rows)),
        "- Exact hybrid beats direct lossless codec: "
        + str(
            sum(
                _as_bool(row["exact_hybrid_beats_direct_lossless"])
                for row in suite_rows
            )
        ),
        "",
        "No PPA conclusion is made here.",
    ]
    (output / "suite_report.md").write_text(
        "\n".join(report_lines) + "\n", encoding="utf-8"
    )
    protocol = {
        "training_manifest": str(manifest_path),
        "case_count": len(cases),
        "residual_fractions": list(residual_fractions),
        "low_ranks": list(low_ranks),
        "calibration_samples": calibration_samples,
        "selection_samples": selection_samples,
        "factor_bits": factor_bits,
        "rate_limit": rate_limit,
        "nmse_limit": nmse_limit,
        "selection_uses_heldout": False,
        "operating_point_selection_split": "selection",
        "heldout_evaluation_policy": "predeclared_bases_plus_selected_correction",
        "predeclared_base_final_test_policy": (
            "report_once_per_projection_not_used_for_selection"
        ),
        "correction_candidate_final_test_policy": "selected_operating_point_only",
        "hardware_gate_status": "PENDING_SYNTHESIS",
    }
    (output / "suite_protocol.json").write_text(
        json.dumps(protocol, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    return suite_rows


def _parse_numbers(text: str, cast) -> list:
    return [cast(value.strip()) for value in text.split(",") if value.strip()]


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo-root", type=Path, default=Path("."))
    parser.add_argument("--training-manifest", type=Path, required=True)
    parser.add_argument(
        "--output-dir",
        type=Path,
        default=Path("results/synthesis_calibrated_vq_v3/cross_projection"),
    )
    parser.add_argument(
        "--residual-fractions", default="0,0.0025,0.005,0.0075,0.01,0.0125,1"
    )
    parser.add_argument("--low-ranks", default="4,16,64")
    parser.add_argument("--calibration-samples", type=int, default=256)
    parser.add_argument("--selection-samples", type=int, default=128)
    parser.add_argument("--factor-bits", type=int, default=8)
    parser.add_argument("--rate-limit", type=float, default=1.58)
    parser.add_argument("--nmse-limit", type=float, default=1e-3)
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    rows = run_suite(
        repo_root=args.repo_root,
        training_manifest=args.training_manifest,
        output_dir=args.output_dir,
        residual_fractions=_parse_numbers(args.residual_fractions, float),
        low_ranks=_parse_numbers(args.low_ranks, int),
        calibration_samples=args.calibration_samples,
        selection_samples=args.selection_samples,
        factor_bits=args.factor_bits,
        rate_limit=args.rate_limit,
        nmse_limit=args.nmse_limit,
    )
    print(f"SYNTHESIS_CALIBRATED_SUITE_CASES={len(rows)}")


if __name__ == "__main__":
    main()
