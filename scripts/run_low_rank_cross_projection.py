#!/usr/bin/env python3
"""Evaluate weighted low-rank residual corrections across local projections."""

from __future__ import annotations

import argparse
import csv
import json
from dataclasses import dataclass
from pathlib import Path
from typing import Mapping, Sequence

import numpy as np

if __package__:
    from . import hierarchical_vq_experiment
    from . import synthesis_calibrated_hybrid as hybrid
else:
    import hierarchical_vq_experiment
    import synthesis_calibrated_hybrid as hybrid


@dataclass(frozen=True)
class ArtifactCase:
    projection: str
    artifact_id: str
    hybrid_path: Path
    weight_path: Path
    signal_path: Path
    region_sha256_16: str


def _metadata(path: Path) -> dict[str, object]:
    with np.load(path, allow_pickle=False) as data:
        return json.loads(str(data["metadata_json"].item()))


def _unique_index(
    paths: Sequence[Path], key_fn, *, description: str
) -> dict[object, Path]:
    result: dict[object, Path] = {}
    for path in paths:
        key = key_fn(path, _metadata(path))
        if key in result:
            raise ValueError(f"duplicate {description} for {key!r}")
        result[key] = path
    return result


def discover_cases(
    *, model_dir: Path, weight_dir: Path, signal_dir: Path
) -> list[ArtifactCase]:
    models = sorted(model_dir.glob("*.npz"))
    weights = sorted(weight_dir.glob("*.npz"))
    signals = sorted(signal_dir.glob("*.npz"))
    if not models or not weights or not signals:
        raise ValueError("model, weight, and signal directories must contain NPZ files")
    weight_index = _unique_index(
        weights,
        lambda _path, md: (str(md["projection"]), str(md["region_sha256_16"])),
        description="weight artifact",
    )
    signal_index = _unique_index(
        signals,
        lambda _path, md: str(md["projection"]),
        description="task signal artifact",
    )
    cases: list[ArtifactCase] = []
    seen_projections: set[str] = set()
    for model in models:
        md = _metadata(model)
        projection = str(md["projection"])
        region = str(md["region_sha256_16"])
        if projection in seen_projections:
            raise ValueError(f"multiple model artifacts for projection {projection}")
        key = (projection, region)
        if key not in weight_index:
            raise ValueError(f"no local weight artifact matches {key!r}")
        if projection not in signal_index:
            raise ValueError(f"no local task signal matches {projection}")
        cases.append(
            ArtifactCase(
                projection=projection,
                artifact_id=model.stem,
                hybrid_path=model,
                weight_path=weight_index[key],
                signal_path=signal_index[projection],
                region_sha256_16=region,
            )
        )
        seen_projections.add(projection)
    return sorted(cases, key=lambda case: case.projection)


def _read_csv(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def _write_csv(path: Path, rows: list[dict[str, object]]) -> None:
    if not rows:
        raise ValueError("cannot write an empty result table")
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)


def run_low_rank_case(
    case: ArtifactCase,
    *,
    ranks: Sequence[int],
    calibration_samples: int,
    selection_samples: int,
    factor_bits: int,
    heldout_rank: int | None = None,
) -> tuple[list[dict[str, object]], dict[str, object]]:
    with np.load(case.weight_path, allow_pickle=False) as weight_data:
        weights = hybrid.vq_core.validate_ternary(
            weight_data["weights"], "weights"
        ).copy()
        row_indices = weight_data["row_indices"].astype(np.int32, copy=True)
    with np.load(case.signal_path, allow_pickle=False) as signal_data:
        activations = signal_data["activations"].astype(np.float64)
        all_importance = signal_data["row_importance"].astype(np.float64)
        signal_metadata = json.loads(str(signal_data["metadata_json"].item()))
    calibration, selection, heldout = hybrid.split_activation_samples(
        activations,
        calibration_samples=calibration_samples,
        selection_samples=selection_samples,
    )
    hybrid.validate_calibration_only_signal(
        signal_metadata,
        calibration_samples=calibration_samples,
    )
    if weights.shape[1] != activations.shape[1]:
        raise ValueError("weight and activation input dimensions do not match")
    if np.any(row_indices < 0) or np.any(row_indices >= all_importance.size):
        raise ValueError("weight row selection does not match task signals")

    hybrid_md = _metadata(case.hybrid_path)
    blocks, layout = hybrid.vq_core.blockify_rows(
        weights, int(hybrid_md["vector_dim"])
    )
    plan, loaded_md = hierarchical_vq_experiment.load_hybrid_artifact(
        case.hybrid_path, original_blocks=blocks
    )
    if str(loaded_md["region_sha256_16"]) != case.region_sha256_16:
        raise ValueError("hybrid artifact region hash does not match local weights")
    base = hybrid.hybrid_base_from_plan(plan, layout)
    base_matrix = base.reconstruct_matrix()
    residual = weights.astype(np.int16) - base_matrix.astype(np.int16)
    hybrid.validate_residual(residual)

    corrections = hybrid.weighted_low_rank_corrections(
        residual.astype(np.float64),
        row_importance=all_importance[row_indices],
        activation_second_moment=np.mean(np.square(calibration), axis=0),
        ranks=ranks,
        factor_bits=factor_bits,
    )
    rows: list[dict[str, object]] = []
    for correction in corrections:
        candidate = base_matrix.astype(np.float64) + correction.correction
        rows.append(
            {
                "artifact_id": case.artifact_id,
                "projection": case.projection,
                "rows": weights.shape[0],
                "cols": weights.shape[1],
                "rank": correction.rank,
                "factor_bits": correction.factor_bits,
                "correction_payload_bits": correction.payload_bits,
                "correction_bpw": correction.payload_bits / weights.size,
                "calibration_output_nmse": hybrid.output_nmse(
                    weights, candidate, calibration
                ),
                "selection_output_nmse": hybrid.output_nmse(
                    weights, candidate, selection
                ),
                "heldout_output_nmse": (
                    hybrid.output_nmse(weights, candidate, heldout)
                    if correction.rank == heldout_rank
                    else ""
                ),
                "final_test_evaluated": correction.rank == heldout_rank,
                "payload_scope": "quantized_factors_plus_two_fp32_scales",
                "complete_stream": False,
            }
        )
    context = {
        "rows": weights.shape[0],
        "cols": weights.shape[1],
        "source_error_count": int(np.count_nonzero(residual)),
        "base_selection_output_nmse": hybrid.output_nmse(
            weights, base_matrix, selection
        ),
        "base_heldout_output_nmse": hybrid.output_nmse(
            weights, base_matrix, heldout
        ),
    }
    return rows, context


def summarize_case(
    *,
    case: ArtifactCase,
    context: Mapping[str, object],
    low_rank_rows: Sequence[Mapping[str, object]],
    sparse_rows: Sequence[Mapping[str, object]],
    nmse_limit: float,
) -> dict[str, object]:
    zero_rows = [
        row for row in sparse_rows if int(float(row["selected_count"])) == 0
    ]
    if len(zero_rows) != 1:
        raise ValueError("sparse sweep must contain exactly one zero-residual row")
    base_bpw = float(zero_rows[0]["measured_total_bpw"])
    sparse_feasible = [
        row
        for row in sparse_rows
        if float(row["selection_output_nmse"]) < nmse_limit
    ]
    low_rank_feasible = [
        row
        for row in low_rank_rows
        if float(row["selection_output_nmse"]) < nmse_limit
    ]
    best_sparse = (
        min(sparse_feasible, key=lambda row: float(row["measured_total_bpw"]))
        if sparse_feasible
        else None
    )
    best_low_rank = (
        min(low_rank_feasible, key=lambda row: float(row["correction_bpw"]))
        if low_rank_feasible
        else None
    )
    best_observed_low_rank = min(
        low_rank_rows, key=lambda row: float(row["selection_output_nmse"])
    )
    low_rank_total = (
        base_bpw + float(best_low_rank["correction_bpw"])
        if best_low_rank
        else None
    )
    sparse_increment = (
        float(best_sparse["measured_total_bpw"]) - base_bpw
        if best_sparse
        else None
    )
    if best_sparse and best_low_rank:
        preferred = (
            "sparse_residual"
            if float(best_sparse["measured_total_bpw"]) <= float(low_rank_total)
            else "weighted_low_rank"
        )
    elif best_sparse:
        preferred = "sparse_residual"
    elif best_low_rank:
        preferred = "weighted_low_rank"
    else:
        preferred = "neither_meets_nmse_gate"
    return {
        "artifact_id": case.artifact_id,
        "projection": case.projection,
        **context,
        "nmse_limit": nmse_limit,
        "base_measured_total_bpw": base_bpw,
        "base_already_meets_nmse": float(context["base_selection_output_nmse"])
        < nmse_limit,
        "sparse_feasible": best_sparse is not None,
        "sparse_selected_fraction": (
            float(best_sparse["selected_fraction_of_weights"])
            if best_sparse
            else ""
        ),
        "sparse_measured_total_bpw": (
            float(best_sparse["measured_total_bpw"]) if best_sparse else ""
        ),
        "sparse_incremental_bpw": sparse_increment if best_sparse else "",
        "sparse_selection_output_nmse": (
            float(best_sparse["selection_output_nmse"]) if best_sparse else ""
        ),
        "sparse_heldout_output_nmse": (
            float(best_sparse["heldout_output_nmse"])
            if best_sparse and str(best_sparse.get("heldout_output_nmse", ""))
            else ""
        ),
        "low_rank_feasible": best_low_rank is not None,
        "low_rank_rank": int(best_low_rank["rank"]) if best_low_rank else "",
        "low_rank_correction_bpw": (
            float(best_low_rank["correction_bpw"]) if best_low_rank else ""
        ),
        "low_rank_estimated_total_bpw": low_rank_total if best_low_rank else "",
        "low_rank_selection_output_nmse": (
            float(best_low_rank["selection_output_nmse"]) if best_low_rank else ""
        ),
        "low_rank_heldout_output_nmse": (
            float(best_low_rank["heldout_output_nmse"])
            if best_low_rank and str(best_low_rank.get("heldout_output_nmse", ""))
            else ""
        ),
        "low_rank_estimate_is_complete_stream": False,
        "best_observed_low_rank": int(best_observed_low_rank["rank"]),
        "best_observed_low_rank_selection_nmse": float(
            best_observed_low_rank["selection_output_nmse"]
        ),
        "best_observed_low_rank_heldout_nmse": (
            float(best_observed_low_rank["heldout_output_nmse"])
            if str(best_observed_low_rank.get("heldout_output_nmse", ""))
            else ""
        ),
        "preferred_correction_at_nmse_gate": preferred,
    }


def run_suite(
    *,
    model_dir: Path,
    weight_dir: Path,
    signal_dir: Path,
    sparse_root: Path,
    output_dir: Path,
    ranks: Sequence[int],
    calibration_samples: int,
    selection_samples: int,
    factor_bits: int,
    nmse_limit: float,
) -> list[dict[str, object]]:
    cases = discover_cases(
        model_dir=model_dir, weight_dir=weight_dir, signal_dir=signal_dir
    )
    all_rows: list[dict[str, object]] = []
    summary_rows: list[dict[str, object]] = []
    for case in cases:
        rows, context = run_low_rank_case(
            case,
            ranks=ranks,
            calibration_samples=calibration_samples,
            selection_samples=selection_samples,
            factor_bits=factor_bits,
        )
        sparse_path = sparse_root / case.artifact_id / "sparse_residual_sweep.csv"
        if not sparse_path.is_file():
            raise FileNotFoundError(f"missing frozen sparse sweep: {sparse_path}")
        summary = summarize_case(
            case=case,
            context=context,
            low_rank_rows=rows,
            sparse_rows=_read_csv(sparse_path),
            nmse_limit=nmse_limit,
        )
        if summary["preferred_correction_at_nmse_gate"] == "weighted_low_rank":
            selected_rank = int(summary["low_rank_rank"])
            selected_rows, _ = run_low_rank_case(
                case,
                ranks=[selected_rank],
                calibration_samples=calibration_samples,
                selection_samples=selection_samples,
                factor_bits=factor_bits,
                heldout_rank=selected_rank,
            )
            selected_test = float(selected_rows[0]["heldout_output_nmse"])
            for row in rows:
                if int(row["rank"]) == selected_rank:
                    row["heldout_output_nmse"] = selected_test
                    row["final_test_evaluated"] = True
                    break
            summary["low_rank_heldout_output_nmse"] = selected_test
            if int(summary["best_observed_low_rank"]) == selected_rank:
                summary["best_observed_low_rank_heldout_nmse"] = selected_test
        all_rows.extend(rows)
        summary_rows.append(summary)
    _write_csv(output_dir / "low_rank_cross_projection.csv", all_rows)
    _write_csv(output_dir / "low_rank_vs_sparse_summary.csv", summary_rows)
    protocol = {
        "model_dir": str(model_dir),
        "weight_dir": str(weight_dir),
        "signal_dir": str(signal_dir),
        "sparse_root": str(sparse_root),
        "case_count": len(cases),
        "ranks": list(ranks),
        "calibration_samples": calibration_samples,
        "selection_samples": selection_samples,
        "factor_bits": factor_bits,
        "nmse_limit": nmse_limit,
        "selection_uses_heldout": False,
        "operating_point_selection_split": "selection",
        "heldout_evaluation_policy": "preferred_operating_point_only",
        "low_rank_payload_is_complete_stream": False,
    }
    output_dir.mkdir(parents=True, exist_ok=True)
    (output_dir / "protocol.json").write_text(
        json.dumps(protocol, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    report = [
        "# Cross-Projection Low-Rank Residual Ablation",
        "",
        f"- Cases: {len(cases)}",
        f"- Selection NMSE gate: {nmse_limit:g}",
        "- Sparse residual rates are measured complete streams.",
        "- Low-rank rates count quantized factors and two FP32 scales only; they are not complete-stream measurements.",
        "- No PPA claim is made by this ablation.",
        "",
        "## Outcome",
        "",
    ]
    for row in summary_rows:
        report.append(
            f"- {row['projection']}: {row['preferred_correction_at_nmse_gate']}; "
            f"best rank-{row['best_observed_low_rank']} selection NMSE "
            f"{float(row['best_observed_low_rank_selection_nmse']):.6g}; "
            f"final held-out evaluation is reserved for the preferred codec."
        )
    (output_dir / "low_rank_cross_projection_report.md").write_text(
        "\n".join(report) + "\n", encoding="utf-8"
    )
    return summary_rows


def _parse_ints(text: str) -> list[int]:
    return [int(value.strip()) for value in text.split(",") if value.strip()]


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    root = Path("work/synthesis_calibrated_vq_v3")
    parser.add_argument("--model-dir", type=Path, default=root / "cross_projection_models")
    parser.add_argument("--weight-dir", type=Path, default=root / "cross_projection_weights")
    parser.add_argument("--signal-dir", type=Path, default=root / "cross_projection_signals")
    parser.add_argument(
        "--sparse-root",
        type=Path,
        default=Path("results/synthesis_calibrated_vq_v3/cross_projection"),
    )
    parser.add_argument(
        "--output-dir",
        type=Path,
        default=Path("results/synthesis_calibrated_vq_v3/low_rank_cross_projection"),
    )
    parser.add_argument("--ranks", default="1,2,4,8,16,32,64,96,128,192,256")
    parser.add_argument("--calibration-samples", type=int, default=256)
    parser.add_argument("--selection-samples", type=int, default=128)
    parser.add_argument("--factor-bits", type=int, default=8)
    parser.add_argument("--nmse-limit", type=float, default=1e-3)
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    rows = run_suite(
        model_dir=args.model_dir,
        weight_dir=args.weight_dir,
        signal_dir=args.signal_dir,
        sparse_root=args.sparse_root,
        output_dir=args.output_dir,
        ranks=_parse_ints(args.ranks),
        calibration_samples=args.calibration_samples,
        selection_samples=args.selection_samples,
        factor_bits=args.factor_bits,
        nmse_limit=args.nmse_limit,
    )
    print(f"LOW_RANK_CROSS_PROJECTION_CASES={len(rows)}")


if __name__ == "__main__":
    main()
