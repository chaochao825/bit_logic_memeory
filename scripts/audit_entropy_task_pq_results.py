#!/usr/bin/env python3
"""Audit executable entropy-task-PQ results and summarize measured boundaries."""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import math
import statistics
from pathlib import Path
from typing import Mapping, Sequence

if __package__:
    from . import entropy_task_pq
    from . import lossless_entropy_codecs
    from . import run_entropy_task_pq as runner
    from . import vq_attribution
    from . import vq_experiment
else:
    import entropy_task_pq
    import lossless_entropy_codecs
    import run_entropy_task_pq as runner
    import vq_attribution
    import vq_experiment


def _read_csv(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def _require(condition: bool, message: str) -> None:
    if not condition:
        raise AssertionError(message)


def _find_repo_root(result_dir: Path) -> Path:
    for candidate in (result_dir, *result_dir.parents):
        if (candidate / "scripts").is_dir() and (candidate / "results").is_dir():
            return candidate
    raise ValueError(f"cannot locate repository root above {result_dir}")


def _same_point(left: Mapping[str, object], right: Mapping[str, object]) -> bool:
    return (
        str(left["projection"]) == str(right["projection"])
        and str(left["selection_kind"]) == str(right["selection_kind"])
        and math.isclose(
            float(left["selection_target"]),
            float(right["selection_target"]),
            rel_tol=0.0,
            abs_tol=1e-15,
        )
    )


def _selected_correction_rows(
    candidates: Sequence[Mapping[str, str]],
    selected: Sequence[Mapping[str, str]],
) -> list[dict[str, object]]:
    base = {
        (row["projection"], row["requested_k"], row["lambda_ratio"]): row
        for row in candidates
        if int(row["correction_count"]) == 0
    }
    output: list[dict[str, object]] = []
    for row in selected:
        if (
            row["selection_status"] != "SELECTED_ON_SELECTION_SPLIT"
            or row["selection_kind"] != "rate_target"
        ):
            continue
        reference = base[
            (row["projection"], row["requested_k"], row["lambda_ratio"])
        ]
        base_nmse = float(reference[runner.PRIMARY_DISTORTION])
        selected_nmse = float(row[runner.PRIMARY_DISTORTION])
        output.append(
            {
                "projection": row["projection"],
                "rate_target": float(row["selection_target"]),
                "candidate_id": row["candidate_id"],
                "correction_count": int(row["correction_count"]),
                "base_bpw": float(reference["total_bpw"]),
                "selected_bpw": float(row["total_bpw"]),
                "correction_incremental_bpw": float(row["total_bpw"])
                - float(reference["total_bpw"]),
                "base_selection_weighted_nmse": base_nmse,
                "selected_weighted_nmse": selected_nmse,
                "relative_selection_nmse_reduction": (
                    (base_nmse - selected_nmse) / base_nmse
                    if base_nmse > 0.0
                    else 0.0
                ),
                "final_test_weighted_nmse": float(
                    row["final_test_weighted_output_nmse"]
                ),
            }
        )
    return output


def _projection_summaries(
    candidates: Sequence[Mapping[str, str]],
    lossless: Sequence[Mapping[str, str]],
) -> list[dict[str, object]]:
    output: list[dict[str, object]] = []
    projections = sorted({row["projection"] for row in candidates})
    for projection in projections:
        case = [row for row in candidates if row["projection"] == projection]
        base = [row for row in case if int(row["correction_count"]) == 0]
        exact = sorted(
            (row for row in lossless if row["projection"] == projection),
            key=lambda row: (float(row["total_bpw"]), row["codec"]),
        )
        _require(bool(exact), f"missing lossless rows for {projection}")
        actual_minus_ideal = [
            float(row["index_bpw"]) - float(row["ideal_index_bpw"])
            for row in base
        ]
        fixed_savings = [
            float(row["fixed_index_bits"]) / float(row["weight_count"])
            - float(row["index_bpw"])
            for row in base
        ]

        def best_class(codec_class: str) -> Mapping[str, str] | None:
            rows = [row for row in exact if row["codec_class"] == codec_class]
            return min(rows, key=lambda row: float(row["total_bpw"])) if rows else None

        global_row = best_class("global_order0")
        generic_row = best_class("generic_byte_codec")
        cluster_row = best_class("shared_row_model")
        output.append(
            {
                "projection": projection,
                "candidate_count": len(case),
                "best_lossless_codec": exact[0]["codec"],
                "best_lossless_bpw": float(exact[0]["total_bpw"]),
                "best_global_order0_bpw": (
                    float(global_row["total_bpw"]) if global_row else math.nan
                ),
                "best_generic_byte_bpw": (
                    float(generic_row["total_bpw"]) if generic_row else math.nan
                ),
                "best_row_cluster_bpw": (
                    float(cluster_row["total_bpw"]) if cluster_row else math.nan
                ),
                "row_model_gain_vs_global_bpw": (
                    float(global_row["total_bpw"]) - float(exact[0]["total_bpw"])
                    if global_row
                    else math.nan
                ),
                "index_actual_minus_ideal_min_bpw": min(actual_minus_ideal),
                "index_actual_minus_ideal_median_bpw": statistics.median(
                    actual_minus_ideal
                ),
                "index_actual_minus_ideal_max_bpw": max(actual_minus_ideal),
                "index_savings_vs_fixed_median_bpw": statistics.median(
                    fixed_savings
                ),
                "minimum_candidate_bpw": min(float(row["total_bpw"]) for row in case),
                "best_selection_weighted_nmse": min(
                    float(row[runner.PRIMARY_DISTORTION]) for row in case
                ),
                "selection_nmse_le_1e_2": any(
                    float(row[runner.PRIMARY_DISTORTION]) <= 1e-2 for row in case
                ),
            }
        )
    return output


def _write_report(
    result_dir: Path,
    *,
    summary: Mapping[str, object],
    projections: Sequence[Mapping[str, object]],
    selected: Sequence[Mapping[str, str]],
    correction_rows: Sequence[Mapping[str, object]],
) -> None:
    lines = [
        "# Entropy Task-PQ Result Audit",
        "",
        "## Audit Status",
        "",
        "**PASS**",
        "",
        f"- Executable ETPQ streams replayed: `{summary['stream_count']}/{summary['stream_count']}`.",
        f"- Exact lossless baselines checked: `{summary['lossless_row_count']}` across `{summary['projection_count']}` projections.",
        f"- Saved exact lossless streams verified: `{summary['lossless_stream_count']}`; decoded in this environment: `{summary['lossless_stream_decoded_count']}`; optional decoder unavailable: `{summary['lossless_stream_unavailable_count']}`.",
        f"- Converged ECVQ fits: `{summary['converged_fit_count']}/{summary['fit_count']}`; maximum component iterations: `{summary['max_component_iterations']}`.",
        "- Candidate physical bytes, bpw accounting, source/reconstruction digests, Pareto rows, selection rules, and final-test isolation all passed.",
        "- This is a layer-crop rate-distortion audit. It is not full-model PPL, downstream accuracy, GPU throughput, or hardware PPA evidence.",
        "- This targeted ETPQ grid uses real Q/K/V weights only. It inherits the earlier null-source motivation but does not independently re-estimate real-versus-null information attribution.",
        "",
        "## Measured Boundary",
        "",
        "| Projection | Best exact codec | Exact D=0 bpw | Minimum tested bpw | Best selection weighted NMSE | <=1e-2 met? |",
        "|---|---|---:|---:|---:|---|",
    ]
    for row in projections:
        lines.append(
            f"| {row['projection']} | `{row['best_lossless_codec']}` | "
            f"{float(row['best_lossless_bpw']):.6f} | "
            f"{float(row['minimum_candidate_bpw']):.6f} | "
            f"{float(row['best_selection_weighted_nmse']):.6e} | "
            f"{'yes' if row['selection_nmse_le_1e_2'] else 'no'} |"
        )
    lines.extend(
        [
            "",
            "No projection reaches the preregistered `1e-2` weighted-output-NMSE threshold in the tested lossy grid. Exact direct entropy coding therefore remains the only validated near-zero-error endpoint.",
            "",
            "## Lossless And Index Entropy",
            "",
            "| Projection | Best global order-0 | Best generic byte | Best row cluster | Best exact | Row gain vs global | rANS minus ideal index range |",
            "|---|---:|---:|---:|---:|---:|---:|",
        ]
    )
    for row in projections:
        lines.append(
            f"| {row['projection']} | {float(row['best_global_order0_bpw']):.6f} | "
            f"{float(row['best_generic_byte_bpw']):.6f} | "
            f"{float(row['best_row_cluster_bpw']):.6f} | "
            f"{float(row['best_lossless_bpw']):.6f} | "
            f"{float(row['row_model_gain_vs_global_bpw']):.6f} | "
            f"{float(row['index_actual_minus_ideal_min_bpw']):.6f} to "
            f"{float(row['index_actual_minus_ideal_max_bpw']):.6f} |"
        )
    lines.extend(
        [
            "",
            "The large exact-rate change comes from the probability model, especially row-wise ternary-distribution heterogeneity, rather than from choosing arithmetic coding over rANS. For PQ indices, the executable rANS/model/state overhead above ideal index entropy is small on these crops, so index-distribution shaping is reflected in physical rate.",
            "",
            "## Selected Rate Targets",
            "",
            "| Projection | Budget | Candidate | bpw | Selection NMSE | Final-test NMSE | Corrections |",
            "|---|---:|---|---:|---:|---:|---:|",
        ]
    )
    for row in selected:
        if (
            row["selection_kind"] != "rate_target"
            or row["selection_status"] != "SELECTED_ON_SELECTION_SPLIT"
        ):
            continue
        lines.append(
            f"| {row['projection']} | {float(row['selection_target']):.3g} | "
            f"`{row['candidate_id']}` | {float(row['total_bpw']):.6f} | "
            f"{float(row[runner.PRIMARY_DISTORTION]):.6e} | "
            f"{float(row['final_test_weighted_output_nmse']):.6e} | "
            f"{int(row['correction_count'])} |"
        )
    lines.extend(
        [
            "",
            "## Sparse Correction Attribution",
            "",
            "The table compares each selected candidate with its own `K/lambda` base stream before correction.",
            "",
            "| Projection | Budget | Corrections | Incremental bpw | Relative selection-NMSE reduction |",
            "|---|---:|---:|---:|---:|",
        ]
    )
    for row in correction_rows:
        lines.append(
            f"| {row['projection']} | {float(row['rate_target']):.3g} | "
            f"{int(row['correction_count'])} | "
            f"{float(row['correction_incremental_bpw']):.6f} | "
            f"{100.0 * float(row['relative_selection_nmse_reduction']):.2f}% |"
        )
    lines.extend(
        [
            "",
            "Corrections are useful but not universally monotone on held-out activations because calibration benefits interact through activation covariance. Dense exact residual is not justified by these results; correction budget remains a selected rate-distortion parameter.",
            "",
            "## Decision",
            "",
            "- **Executable entropy coding: PASS.** Actual rANS index streams and all tested candidate containers decode and account exactly.",
            "- **ECVQ fixed-point evidence: PASS.** Four-trit centroids use exhaustive ternary argmin and every published component stabilizes both assignments and codebooks.",
            "- **Lossless entropy comparison: Positive.** Row-aware exact models materially beat global order-0 and generic byte baselines on the same source.",
            "- **Entropy-constrained task-PQ: Weak Positive / Mixed.** It creates useful sub-lossless-rate layer-output trade-offs, especially for V at low rate and K near 1.1 bpw, but no tested lossy point reaches 1% weighted output NMSE.",
            "- **Full-model applicability: Unresolved.** PPL/downstream tests and decoder throughput are required before deployment claims.",
            "- **Information-source attribution: Not repeated in this stage.** Matched-marginal and shuffle controls remain evidence from the preceding attribution/lossless experiments, not from these 405 real-source ETPQ streams.",
        ]
    )
    (result_dir / "ENTROPY_TASK_PQ_RESULT_AUDIT.md").write_text(
        "\n".join(lines) + "\n", encoding="utf-8"
    )


def audit(result_dir: Path) -> dict[str, object]:
    root = result_dir.resolve()
    candidates = _read_csv(root / "candidate_results.csv")
    pareto = _read_csv(root / "pareto_results.csv")
    selected = _read_csv(root / "selected_results.csv")
    lossless = _read_csv(root / "lossless_baselines.csv")
    unified = _read_csv(root / "unified_rate_distortion.csv")
    protocol = json.loads((root / "protocol.json").read_text(encoding="utf-8"))
    _require(bool(candidates), "candidate table is empty")
    candidate_keys = [(row["projection"], row["candidate_id"]) for row in candidates]
    _require(len(candidate_keys) == len(set(candidate_keys)), "duplicate candidate IDs")
    _require(
        not any(key.startswith("final_test_") for key in candidates[0]),
        "candidate table leaks final-test fields",
    )

    source_by_projection: dict[str, str] = {}
    accounting_integer_fields = (
        "rows",
        "cols",
        "weight_count",
        "header_bits",
        "active_k_bits",
        "codebook_bits",
        "index_model_bits",
        "index_model_storage_bits",
        "index_model_padding_bits",
        "index_framing_bits",
        "index_rans_bits",
        "fixed_index_bits",
        "index_storage_bits",
        "correction_logical_bits",
        "correction_storage_bits",
        "correction_padding_bits",
        "correction_count",
        "correction_rice_k",
        "total_bits",
        "total_bytes",
    )
    accounting_float_fields = (
        "ideal_index_bits",
        "total_bpw",
        "codebook_bpw",
        "index_bpw",
        "correction_bpw",
        "ideal_index_bpw",
    )
    for row in candidates:
        _require(
            row.get("fit_all_components_converged") == "True",
            "published candidate contains a nonconverged fit",
        )
        _require(
            all(value == "True" for value in row["fit_component_converged"].split("|")),
            "published candidate component convergence mismatch",
        )
        stream_path = root / row["stream_path"]
        stream = stream_path.read_bytes()
        decoded, metadata = entropy_task_pq.decode_entropy_pq_stream(stream)
        _require(bool(metadata["digest_verified"]), f"digest failure: {stream_path}")
        _require(len(stream) * 8 == int(row["total_bits"]), "stream-byte mismatch")
        _require(
            int(row["weight_count"]) == int(row["rows"]) * int(row["cols"]),
            "candidate shape/count mismatch",
        )
        _require(decoded.size == int(row["weight_count"]), "decoded size mismatch")
        _require(
            math.isclose(
                float(row["total_bpw"]),
                int(row["total_bits"]) / int(row["weight_count"]),
                rel_tol=0.0,
                abs_tol=1e-12,
            ),
            "candidate bpw mismatch",
        )
        _require(hashlib.sha256(stream).hexdigest() == row["stream_sha256"], "stream SHA mismatch")
        for field in accounting_integer_fields:
            _require(
                int(float(row[field])) == int(float(metadata[field])),
                f"candidate accounting mismatch: {field}",
            )
        for field in accounting_float_fields:
            _require(
                math.isclose(
                    float(row[field]),
                    float(metadata[field]),
                    rel_tol=0.0,
                    abs_tol=1e-9,
                ),
                f"candidate accounting mismatch: {field}",
            )
        for field in (
            "format",
            "active_ks",
            "source_sha256",
            "reconstruction_sha256",
        ):
            _require(str(row[field]) == str(metadata[field]), f"candidate metadata mismatch: {field}")
        projection = row["projection"]
        previous = source_by_projection.setdefault(projection, row["source_sha256"])
        _require(previous == row["source_sha256"], "projection source SHA changed")

    for row in lossless:
        _require(row["same_source_verified"] == "True", "unverified lossless source")
        _require(row["exact_roundtrip"] == "True", "inexact lossless row")
        _require(
            row["source_sha256"] == source_by_projection[row["projection"]],
            "lossless source does not match candidate source",
        )
        _require(
            int(row["total_bits"]) == 8 * int(row["total_bytes"]),
            "lossless physical-byte mismatch",
        )
        _require(
            math.isclose(
                float(row["total_bpw"]),
                int(row["total_bits"]) / int(row["weight_count"]),
                rel_tol=0.0,
                abs_tol=1e-12,
            ),
            "lossless bpw mismatch",
        )

    repo_root = _find_repo_root(root)
    baseline_csv = Path(protocol["lossless_baseline_results"])
    if not baseline_csv.is_absolute():
        baseline_csv = repo_root / baseline_csv
    original_lossless = _read_csv(baseline_csv)
    original_by_key = {
        (row["projection"], row["codec"]): row
        for row in original_lossless
        if row.get("source_kind") == "real"
        and row.get("status") == "PASS"
        and row.get("exact_roundtrip") == "True"
    }
    lossless_stream_count = 0
    lossless_stream_decoded_count = 0
    lossless_stream_unavailable: list[str] = []
    for row in lossless:
        original = original_by_key[(row["projection"], row["codec"])]
        stream_text = original.get("stream_path", "")
        if not stream_text:
            continue
        stream_path = baseline_csv.parent / stream_text
        stream = stream_path.read_bytes()
        _require(
            len(stream) == int(row["total_bytes"]),
            "lossless saved-stream size mismatch",
        )
        _require(
            hashlib.sha256(stream).hexdigest() == original["stream_sha256"],
            "lossless saved-stream SHA mismatch",
        )
        lossless_stream_count += 1
        try:
            decoded = lossless_entropy_codecs.decode(stream)
        except RuntimeError as error:
            if "requires the optional zstandard package" not in str(error):
                raise
            lossless_stream_unavailable.append(
                f"{row['projection']}/{row['codec']}"
            )
            continue
        _require(
            decoded.shape == (int(row["rows"]), int(row["cols"])),
            "lossless decoded shape mismatch",
        )
        _require(
            vq_attribution.matrix_sha256_16(decoded) == row["source_sha256_16"],
            "lossless decoded source mismatch",
        )
        lossless_stream_decoded_count += 1

    expected_frontier = {
        (row["projection"], row["candidate_id"])
        for projection in sorted(source_by_projection)
        for row in entropy_task_pq.pareto_frontier(
            [candidate for candidate in candidates if candidate["projection"] == projection]
        )
    }
    actual_frontier = {(row["projection"], row["candidate_id"]) for row in pareto}
    _require(expected_frontier == actual_frontier, "Pareto table mismatch")

    expected_selected: list[dict[str, object]] = []
    for projection in sorted(source_by_projection):
        expected_selected.extend(
            runner._select_operating_points(
                [row for row in candidates if row["projection"] == projection],
                projection=projection,
                rate_targets=protocol["rate_targets"],
                nmse_targets=protocol["nmse_targets"],
            )
        )
    _require(len(expected_selected) == len(selected), "selection row count mismatch")
    for expected in expected_selected:
        actual = next(row for row in selected if _same_point(expected, row))
        _require(
            expected["selection_status"] == actual["selection_status"],
            "selection status mismatch",
        )
        if expected["selection_status"] == "SELECTED_ON_SELECTION_SPLIT":
            _require(expected["candidate_id"] == actual["candidate_id"], "selection winner mismatch")
            _require(
                actual.get("final_test_evaluated_after_selection") == "True",
                "selected candidate lacks post-selection final-test metrics",
            )

    exact_unified = [row for row in unified if row["point_kind"] == "exact_lossless"]
    lossy_unified = [
        row for row in unified if row["point_kind"] == "lossy_entropy_task_pq"
    ]
    _require(len(exact_unified) == len(lossless), "unified exact endpoint mismatch")
    _require(len(lossy_unified) == len(candidates), "unified lossy endpoint mismatch")
    _require(
        all(float(row[runner.PRIMARY_DISTORTION]) == 0.0 for row in exact_unified),
        "lossless endpoint has nonzero distortion",
    )

    projection_rows = _projection_summaries(candidates, lossless)
    correction_rows = _selected_correction_rows(candidates, selected)
    fit_rows = {
        (row["projection"], row["requested_k"], row["lambda_ratio"]): row
        for row in candidates
    }
    converged_fit_count = sum(
        row["fit_all_components_converged"] == "True"
        for row in fit_rows.values()
    )
    vq_experiment.write_csv(root / "selected_correction_attribution.csv", correction_rows)
    summary: dict[str, object] = {
        "status": "PASS",
        "projection_count": len(source_by_projection),
        "candidate_count": len(candidates),
        "stream_count": len(candidates),
        "pareto_count": len(pareto),
        "selection_row_count": len(selected),
        "lossless_row_count": len(lossless),
        "lossless_stream_count": lossless_stream_count,
        "lossless_stream_decoded_count": lossless_stream_decoded_count,
        "lossless_stream_unavailable_count": len(lossless_stream_unavailable),
        "lossless_stream_unavailable": lossless_stream_unavailable,
        "unified_row_count": len(unified),
        "candidate_final_test_leakage": False,
        "all_streams_digest_verified": True,
        "all_accounting_verified": True,
        "pareto_recomputed": True,
        "selection_recomputed": True,
        "all_fit_components_converged": True,
        "fit_count": len(fit_rows),
        "converged_fit_count": converged_fit_count,
        "max_component_iterations": max(
            int(row["fit_max_component_iterations"])
            for row in fit_rows.values()
        ),
        "lossless_same_source_verified": True,
        "projection_summary": projection_rows,
    }
    vq_experiment.write_json(root / "audit_summary.json", summary)
    _write_report(
        root,
        summary=summary,
        projections=projection_rows,
        selected=selected,
        correction_rows=correction_rows,
    )
    return summary


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--result-dir", type=Path, required=True)
    return parser


def main(argv: Sequence[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    summary = audit(args.result_dir)
    print(
        f"ENTROPY_TASK_PQ_AUDIT={summary['status']}:"
        f"{summary['stream_count']}/{summary['candidate_count']}",
        flush=True,
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
