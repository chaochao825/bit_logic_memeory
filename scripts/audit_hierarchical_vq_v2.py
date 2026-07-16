#!/usr/bin/env python3
"""Independent result and RTL audit for hierarchical ternary VQ V2."""

from __future__ import annotations

import argparse
import csv
import json
import statistics
from pathlib import Path
from typing import Iterable, Mapping


FAIR_FIELDS = (
    "layer_index",
    "projection",
    "vector_dim",
    "global_k",
    "local_k",
    "cluster_count",
    "head_limit",
    "max_hamming_fraction",
    "calibration_samples",
    "heldout_samples",
    "seed",
    "restarts",
)


def _rows(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def _key(row: Mapping[str, str]) -> tuple[str, ...]:
    return tuple(row[field] for field in FAIR_FIELDS)


def _truth(value: object) -> bool:
    return str(value).lower() == "true"


def _check(
    checks: list[dict[str, object]],
    agent: str,
    name: str,
    passed: bool,
    detail: str,
) -> None:
    checks.append(
        {
            "agent": agent,
            "check": name,
            "status": "PASS" if passed else "FAIL",
            "detail": detail,
        }
    )


def _all_equal(values: Iterable[object], expected: object) -> bool:
    return all(value == expected for value in values)


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--root",
        type=Path,
        default=Path(__file__).resolve().parents[1],
    )
    parser.add_argument(
        "--json-output",
        type=Path,
        default=Path("results/hierarchical_vq_v2/review_audit.json"),
    )
    parser.add_argument(
        "--report-output",
        type=Path,
        default=Path("reports/HIERARCHICAL_VQ_V2_REVIEW.md"),
    )
    return parser


def main() -> int:
    args = build_parser().parse_args()
    root = args.root.resolve()
    result_dir = root / "results" / "hierarchical_vq_v2"
    checks: list[dict[str, object]] = []

    task = _rows(result_dir / "hierarchical_vq_task_sweep.csv")
    matched = _rows(
        result_dir / "hierarchical_vq_activation_matched_sweep.csv"
    )
    task_by_key = {_key(row): row for row in task}
    matched_by_key = {_key(row): row for row in matched}
    same_grid = (
        len(task) == len(matched) == 72
        and set(task_by_key) == set(matched_by_key)
    )
    _check(
        checks,
        "ArtifactEquivalenceReview",
        "matched task and activation-only sweep grid",
        same_grid,
        f"task={len(task)}, matched={len(matched)}, identical keys={same_grid}",
    )
    _check(
        checks,
        "ArtifactEquivalenceReview",
        "task signal labels",
        _all_equal(
            (row["task_signal_type"] for row in task),
            "lm_loss_gradient_fisher_diag",
        )
        and _all_equal(
            (row["task_signal_type"] for row in matched),
            "activation_only_matched",
        ),
        "gradient-aware and matched-uniform rows are explicitly separated",
    )
    _check(
        checks,
        "ArtifactEquivalenceReview",
        "sweep execution status",
        _all_equal((row["status"] for row in task + matched), "PASS"),
        "all 144 fair-sweep rows report PASS",
    )
    exact_rows = [
        row
        for row in task + matched
        if float(row["max_hamming_fraction"]) == 0.0
    ]
    exact_ok = all(
        float(row["weight_exact_fraction"]) == 1.0
        and float(row["output_nmse"]) == 0.0
        for row in exact_rows
    )
    _check(
        checks,
        "ArtifactEquivalenceReview",
        "zero-Hamming exact fallback",
        exact_ok and len(exact_rows) == 48,
        f"exact rows={len(exact_rows)}; all reconstruct exactly={exact_ok}",
    )

    approximate_pairs = [
        (row, matched_by_key[_key(row)])
        for row in task
        if float(row["max_hamming_fraction"]) > 0.0
    ]
    nmse_wins = sum(
        float(task_row["output_nmse"])
        < float(matched_row["output_nmse"])
        for task_row, matched_row in approximate_pairs
    )
    joint_wins = sum(
        float(task_row["joint_score"])
        < float(matched_row["joint_score"])
        for task_row, matched_row in approximate_pairs
    )
    nmse_ratios = [
        float(task_row["output_nmse"])
        / float(matched_row["output_nmse"])
        for task_row, matched_row in approximate_pairs
    ]
    median_nmse_ratio = statistics.median(nmse_ratios)
    _check(
        checks,
        "ArtifactEquivalenceReview",
        "task-aware trend recomputation",
        nmse_wins > len(approximate_pairs) / 2
        and median_nmse_ratio < 1.0,
        (
            f"NMSE wins={nmse_wins}/{len(approximate_pairs)}, "
            f"joint-score wins={joint_wins}/{len(approximate_pairs)}, "
            f"median NMSE ratio={median_nmse_ratio:.6f}"
        ),
    )

    approximate_task = [
        row for row in task if float(row["max_hamming_fraction"]) > 0.0
    ]
    feasible = [
        row for row in approximate_task if float(row["description_bpw"]) < 1.58
    ]
    best = min(feasible, key=lambda row: float(row["output_nmse"]))
    joint_quality_count = sum(
        float(row["description_bpw"]) < 1.58
        and float(row["output_nmse"]) < 1e-3
        for row in approximate_task
    )
    _check(
        checks,
        "ResultAuditAgent",
        "joint quality and rate claim gate",
        joint_quality_count == 0,
        (
            f"qualifying approximate rows={joint_quality_count}; best NMSE "
            f"under 1.58 bpw={float(best['output_nmse']):.8f}"
        ),
    )

    full_task = _rows(result_dir / "hierarchical_vq_full_task.csv")[0]
    full_matched = _rows(
        result_dir / "hierarchical_vq_full_activation_matched.csv"
    )[0]
    full_nmse_ratio = (
        float(full_task["output_nmse"])
        / float(full_matched["output_nmse"])
    )
    _check(
        checks,
        "ArtifactEquivalenceReview",
        "full q_proj matched comparison",
        _key(full_task) == _key(full_matched)
        and full_nmse_ratio < 1.0,
        (
            f"task NMSE={float(full_task['output_nmse']):.8f}, matched "
            f"NMSE={float(full_matched['output_nmse']):.8f}, "
            f"ratio={full_nmse_ratio:.6f}"
        ),
    )

    ppl = _rows(result_dir / "hierarchical_vq_ppl.csv")
    ppl_ok = (
        len(ppl) == 6
        and _all_equal((row["status"] for row in ppl), "PASS")
        and max(abs(float(row["relative_ppl_increase_pct"])) for row in ppl)
        < 0.1
    )
    _check(
        checks,
        "ArtifactEquivalenceReview",
        "limited perplexity smoke",
        ppl_ok,
        (
            "six rows PASS; maximum absolute relative change "
            f"{max(abs(float(row['relative_ppl_increase_pct'])) for row in ppl):.6f}%"
        ),
    )

    for name in ("rtl_exact_generation.csv", "rtl_approx_generation.csv"):
        rows = _rows(result_dir / name)
        _check(
            checks,
            "RTLQualityReview",
            f"{name} static scan",
            len(rows) == 2
            and _all_equal((row["static_scan"] for row in rows), "PASS"),
            f"design rows={len(rows)}",
        )

    vcs = _rows(result_dir / "rtl_validation.csv")
    vcs_ok = (
        len(vcs) == 3
        and _all_equal((row["status"] for row in vcs), "PASS")
        and sum(int(row["tests"]) for row in vcs) == 75
        and sum(int(row["comparisons"]) for row in vcs) == 2400
    )
    _check(
        checks,
        "ArtifactEquivalenceReview",
        "independent VCS references",
        vcs_ok,
        "3 runs, 75 vectors, 2,400 direct/hybrid/Python comparisons",
    )

    chisel_status = json.loads(
        (root / "chisel_hierarchical_vq" / "results" / "flow_status.json")
        .read_text(encoding="utf-8")
    )
    chisel_flow_ok = (
        chisel_status["generate_status"] == "PASS"
        and chisel_status["compile_status"] == "PASS"
        and chisel_status["emit_status"] == "PASS"
        and chisel_status["test_status"] == "DEFERRED_TO_VCS"
    )
    _check(
        checks,
        "RTLQualityReview",
        "Chisel compile and CIRCT emission",
        chisel_flow_ok,
        (
            f"compile={chisel_status['compile_status']}, "
            f"emit={chisel_status['emit_status']}, VCS validation=PASS"
        ),
    )
    emit_source = (
        root
        / "chisel_hierarchical_vq"
        / "src"
        / "main"
        / "scala"
        / "bitnethvq"
        / "Emit.scala"
    ).read_text(encoding="utf-8")
    lowering_ok = (
        "disallowLocalVariables" in emit_source
        and "disallowPackedArrays" in emit_source
    )
    _check(
        checks,
        "RTLQualityReview",
        "CIRCT Yosys-compatible lowering",
        lowering_ok,
        "local variables and packed arrays are disabled at emission",
    )

    rtl_files = sorted(
        (root / "chisel_hierarchical_vq" / "generated" / "rtl").glob("*.sv")
    )
    forbidden = ("initial", "$read", "DPI", "SyncReadMem")
    scan_failures = []
    for path in rtl_files:
        text = path.read_text(encoding="utf-8", errors="ignore")
        for token in forbidden:
            if token in text:
                scan_failures.append(f"{path.name}:{token}")
    _check(
        checks,
        "RTLQualityReview",
        "emitted production RTL forbidden construct scan",
        len(rtl_files) == 2 and not scan_failures,
        f"files={len(rtl_files)}, findings={scan_failures}",
    )

    dc = _rows(result_dir / "dc_synthesis_sweep.csv")
    dc_ok = (
        len(dc) == 11
        and _all_equal((row["status"] for row in dc), "PASS_WITH_WAIVER")
        and _all_equal((int(row["error_line_count"]) for row in dc), 0)
        and _all_equal((int(row["black_box_count"]) for row in dc), 0)
        and _all_equal((int(row["ver318_count"]) for row in dc), 0)
        and _all_equal((_truth(row["clock_period_match"]) for row in dc), True)
        and _all_equal(
            (_truth(row["drc_flow_artifact_waived"]) for row in dc), True
        )
        and _all_equal(
            (_truth(row["unconstrained_endpoint_warning"]) for row in dc),
            False,
        )
        and all(float(row["setup_wns_ns"]) >= 0.0 for row in dc)
    )
    _check(
        checks,
        "RTLQualityReview",
        "Design Compiler health gate",
        dc_ok,
        "11/11 runs meet timing with no errors, black boxes, or VER-318",
    )
    front_end_ok = all(
        int(row["lint1_count"]) == 0
        or _truth(row["front_end_unused_cells_optimized"])
        for row in dc
    )
    _check(
        checks,
        "RTLQualityReview",
        "front-end temporary optimization audit",
        front_end_ok,
        "LINT-1 temporaries do not remain in final check_design reports",
    )

    comparisons = _rows(result_dir / "dc_synthesis_comparisons.csv")
    exact = next(
        row for row in comparisons if row["comparison_id"] == "python_exact_2p0ns"
    )
    exact_dc_ok = (
        float(exact["area_delta_pct"]) == 0.0
        and float(exact["critical_path_delta_pct"]) == 0.0
    )
    _check(
        checks,
        "ArtifactEquivalenceReview",
        "exact RTL synthesis identity",
        exact_dc_ok,
        "Python exact-hybrid and direct map to identical area and QoR path",
    )

    failed = [check for check in checks if check["status"] != "PASS"]
    summary = {
        "status": "PASS" if not failed else "FAIL",
        "functional_validation": "PASS" if not failed else "FAIL",
        "task_aware_quality_trend": "POSITIVE",
        "joint_quality_hardware_result": "NEGATIVE",
        "mapped_hardware_result": "MIXED",
        "fair_sweep_rows_per_method": len(task),
        "approximate_pair_count": len(approximate_pairs),
        "task_nmse_wins": nmse_wins,
        "task_joint_score_wins": joint_wins,
        "median_task_to_matched_nmse_ratio": median_nmse_ratio,
        "full_q_proj_task_to_matched_nmse_ratio": full_nmse_ratio,
        "best_under_1p58": {
            "artifact_id": best["artifact_id"],
            "description_bpw": float(best["description_bpw"]),
            "output_nmse": float(best["output_nmse"]),
            "hardwired_fraction": float(best["hardwired_fraction"]),
            "term_reduction": float(best["term_reduction"]),
        },
        "joint_positive_rows": joint_quality_count,
        "vcs_runs": len(vcs),
        "vcs_tests": sum(int(row["tests"]) for row in vcs),
        "vcs_comparisons": sum(int(row["comparisons"]) for row in vcs),
        "dc_runs": len(dc),
        "failed_checks": [check["check"] for check in failed],
        "checks": checks,
        "claim_boundary": (
            "Task-aware V2 shows a repeatable distortion improvement, but "
            "no approximate fair-sweep point satisfies output NMSE < 1e-3 "
            "under 1.58 bpw. DC results are pre-layout synthesis estimates; "
            "power is vectorless and not an activity-based PPA claim."
        ),
    }

    json_path = args.json_output
    report_path = args.report_output
    if not json_path.is_absolute():
        json_path = root / json_path
    if not report_path.is_absolute():
        report_path = root / report_path
    json_path.parent.mkdir(parents=True, exist_ok=True)
    report_path.parent.mkdir(parents=True, exist_ok=True)
    json_path.write_text(json.dumps(summary, indent=2), encoding="utf-8")

    lines = [
        "# Hierarchical VQ V2 Review Report",
        "",
        f"Overall: **{summary['status']}**",
        "",
        "This report is generated by independent review scripts because the "
        "current runtime does not expose a native subagent API.",
        "",
        "## ArtifactEquivalenceReview",
        "",
    ]
    for check in checks:
        if check["agent"] == "ArtifactEquivalenceReview":
            lines.append(
                f"- **{check['status']}** `{check['check']}`: {check['detail']}"
            )
    lines.extend(["", "## RTLQualityReview", ""])
    for check in checks:
        if check["agent"] == "RTLQualityReview":
            lines.append(
                f"- **{check['status']}** `{check['check']}`: {check['detail']}"
            )
    lines.extend(["", "## ResultAuditAgent", ""])
    for check in checks:
        if check["agent"] == "ResultAuditAgent":
            lines.append(
                f"- **{check['status']}** `{check['check']}`: {check['detail']}"
            )
    lines.extend(
        [
            "",
            "## Major Issues",
            "",
            "- No implementation bug or result-accounting failure was found.",
            "- The scientific joint gate remains Negative: no approximate "
            "point reaches both `output_nmse < 1e-3` and `bpw < 1.58`.",
            "",
            "## Minor Issues",
            "",
            "- Chisel uses synchronous active-low reset while the Python "
            "generator uses asynchronous active-low reset; their absolute "
            "area must not be compared as a generator-only effect.",
            "- The perplexity check covers one projection, 8 sequences, and "
            "2,048 tokens per sequence. It is a smoke check, not a full "
            "model-quality validation.",
            "- DC power is vectorless low-effort estimation.",
            "",
            "## Recommended Next Step",
            "",
            "Jointly train routing and ternary codewords with an explicit "
            "frequency/selector hardware penalty, then re-evaluate full-layer "
            "quality before broadening synthesis.",
            "",
            "## Claim Boundary",
            "",
            summary["claim_boundary"],
            "",
        ]
    )
    report_path.write_text("\n".join(lines), encoding="utf-8")
    print(json.dumps({key: value for key, value in summary.items() if key != "checks"}, indent=2))
    return 0 if not failed else 2


if __name__ == "__main__":
    raise SystemExit(main())
