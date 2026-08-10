#!/usr/bin/env python3
"""Run the machine-checkable scientific audit for the strict V4 experiment."""

from __future__ import annotations

import argparse
import csv
import json
from pathlib import Path
from typing import Mapping, Sequence

import numpy as np

try:
    from . import vq_experiment
    from .freeze_synthesis_calibrated_v4_results import assert_portable
except ImportError:  # Direct script execution.
    import vq_experiment
    from freeze_synthesis_calibrated_v4_results import assert_portable


PROJECTIONS = {"q_proj", "k_proj", "v_proj", "o_proj", "up_proj", "down_proj"}


def read_csv(path: Path) -> list[dict[str, str]]:
    with path.open(encoding="utf-8", newline="") as handle:
        return list(csv.DictReader(handle))


def truth(value: object) -> bool:
    return str(value).strip().lower() == "true"


def check(condition: bool, message: str, failures: list[str]) -> None:
    if not condition:
        failures.append(message)


def audit_weight_artifacts(work_root: Path, failures: list[str]) -> dict[str, object]:
    rows = read_csv(work_root / "layer0_six_weight_manifest.csv")
    check(len(rows) == 6, "weight manifest must contain six rows", failures)
    projections: set[str] = set()
    mirror_resolutions = 0
    for row in rows:
        projection = row["projection"]
        projections.add(projection)
        path = Path(row["artifact"])
        if not path.is_file():
            matches = list(
                (work_root / "cross_projection_weights").glob(
                    f"*_{row['region_sha256_16']}.npz"
                )
            )
            if len(matches) == 1:
                path = matches[0]
                mirror_resolutions += 1
        check(path.is_file(), f"weight artifact missing: {path}", failures)
        if not path.is_file():
            continue
        with np.load(path, allow_pickle=False) as payload:
            weights = np.asarray(payload["weights"])
        unique = set(np.unique(weights).tolist())
        check(
            unique.issubset({-1, 0, 1}),
            f"non-ternary values in {projection}: {sorted(unique)}",
            failures,
        )
        check(
            vq_experiment.matrix_sha256_16(weights) == row["region_sha256_16"],
            f"weight hash mismatch for {projection}",
            failures,
        )
        counts = {
            "count_neg": int(np.count_nonzero(weights == -1)),
            "count_zero": int(np.count_nonzero(weights == 0)),
            "count_pos": int(np.count_nonzero(weights == 1)),
        }
        for key, value in counts.items():
            check(int(row[key]) == value, f"{key} mismatch for {projection}", failures)
    check(projections == PROJECTIONS, "weight projection set is incomplete", failures)
    return {
        "artifacts": len(rows),
        "projections": sorted(projections),
        "hash_resolved_mirrors": mirror_resolutions,
    }


def audit_task_signals(work_root: Path, failures: list[str]) -> dict[str, object]:
    root = work_root / "task_signals"
    manifest = json.loads((root / "task_signal_manifest.json").read_text(encoding="utf-8"))
    rows = manifest["artifacts"]
    check(len(rows) == 6, "task-signal manifest must contain six rows", failures)
    for row in rows:
        projection = row["projection"]
        check(
            row.get("row_importance_scope") == "calibration_only",
            f"row importance is not calibration-only for {projection}",
            failures,
        )
        check(
            row.get("sequence_disjoint_calibration_selection_heldout") is True,
            f"three-way sequence isolation missing for {projection}",
            failures,
        )
        check(
            row.get("activation_split")
            == {
                "calibration": [0, 256],
                "selection": [256, 384],
                "heldout": [384, 512],
            },
            f"activation split mismatch for {projection}",
            failures,
        )
        check(
            row.get("sequence_split")
            == {
                "calibration": [0, 4],
                "selection": [4, 6],
                "heldout": [6, 8],
            },
            f"sequence split mismatch for {projection}",
            failures,
        )
        path = root / row["artifact"]
        with np.load(path, allow_pickle=False) as payload:
            activations = np.asarray(payload["activations"])
            importance = np.asarray(payload["row_importance"])
            metadata = json.loads(str(payload["metadata_json"].item()))
        check(np.isfinite(activations).all(), f"non-finite activations: {projection}", failures)
        check(np.isfinite(importance).all(), f"non-finite importance: {projection}", failures)
        check(
            vq_experiment.matrix_sha256_16(activations)
            == row["activation_sha256_16"],
            f"activation hash mismatch for {projection}",
            failures,
        )
        check(
            vq_experiment.matrix_sha256_16(importance)
            == row["row_importance_sha256_16"],
            f"importance hash mismatch for {projection}",
            failures,
        )
        check(metadata == {key: row[key] for key in metadata}, f"NPZ metadata mismatch: {projection}", failures)
    return {
        "artifacts": len(rows),
        "calibration_samples": 256,
        "selection_samples": 128,
        "final_test_samples": 128,
        "sequence_groups": [4, 2, 2],
    }


def audit_candidate_protocol(work_root: Path, failures: list[str]) -> dict[str, object]:
    cross = work_root / "cross_projection"
    protocol = json.loads((cross / "suite_protocol.json").read_text(encoding="utf-8"))
    check(protocol.get("selection_uses_heldout") is False, "suite selection uses heldout", failures)
    check(
        protocol.get("heldout_evaluation_policy")
        == "predeclared_bases_plus_selected_correction",
        "invalid aggregate final-test policy",
        failures,
    )
    check(
        protocol.get("predeclared_base_final_test_policy")
        == "report_once_per_projection_not_used_for_selection",
        "invalid predeclared-base final-test policy",
        failures,
    )
    check(
        protocol.get("correction_candidate_final_test_policy")
        == "selected_operating_point_only",
        "invalid correction-candidate final-test policy",
        failures,
    )
    suite_summary = read_csv(cross / "suite_summary.csv")
    base_reports = [
        row for row in suite_summary if row["base_heldout_output_nmse"].strip()
    ]
    check(
        len(base_reports) == len(PROJECTIONS)
        and {row["projection"] for row in base_reports} == PROJECTIONS,
        "each predeclared base must have exactly one final-test report",
        failures,
    )
    sparse = read_csv(cross / "suite_sparse_points.csv")
    evaluated = []
    for index, row in enumerate(sparse):
        has_test = bool(row["heldout_output_nmse"].strip())
        marked = truth(row["final_test_evaluated"])
        check(has_test == marked, f"sparse heldout marker mismatch at row {index}", failures)
        if marked:
            evaluated.append(row)
    check(len(evaluated) == 1, "exactly one sparse operating point must see final test", failures)
    if evaluated:
        selected = evaluated[0]
        check(selected["projection"] == "k_proj", "final-test point is not K", failures)
        check(float(selected["measured_total_bpw"]) <= 1.58, "selected K exceeds rate gate", failures)
        check(float(selected["heldout_output_nmse"]) <= 1e-3, "selected K exceeds NMSE gate", failures)

    low_rank = read_csv(
        work_root / "low_rank_cross_projection" / "low_rank_cross_projection.csv"
    )
    for index, row in enumerate(low_rank):
        check(not truth(row["final_test_evaluated"]), f"low-rank candidate saw final test at row {index}", failures)
        check(not row["heldout_output_nmse"].strip(), f"low-rank heldout value leaked at row {index}", failures)
    return {
        "sparse_candidate_rows": len(sparse),
        "low_rank_candidate_rows": len(low_rank),
        "total_correction_candidate_rows": len(sparse) + len(low_rank),
        "predeclared_base_final_test_reports": len(base_reports),
        "correction_candidate_final_test_evaluations": len(evaluated),
        "selected_correction_projection": (
            evaluated[0]["projection"] if evaluated else ""
        ),
    }


def audit_strict_replay(work_root: Path, failures: list[str]) -> dict[str, object]:
    path = work_root / "strict_replay_verification.json"
    check(path.is_file(), "strict replay verification is missing", failures)
    if not path.is_file():
        return {"status": "MISSING"}
    payload = json.loads(path.read_text(encoding="utf-8"))
    check(payload.get("status") == "PASS", "strict replay did not pass", failures)
    check(
        payload.get("cli_base_seed") == 20280163,
        "strict replay used the wrong CLI base seed",
        failures,
    )
    check(
        payload.get("derived_final_fit_seed") == 20299609,
        "strict replay derived seed mismatch",
        failures,
    )
    cases = payload.get("training_replay", {})
    check(
        set(cases) == PROJECTIONS and all(row.get("match") for row in cases.values()),
        "strict replay scientific fields differ",
        failures,
    )
    return {"status": payload.get("status"), "projection_count": len(cases)}


def audit_codec_roundtrip(work_root: Path, failures: list[str]) -> dict[str, object]:
    files = sorted((work_root / "cross_projection").glob("*/codec_roundtrip.csv"))
    exact_files = 0
    for path in files:
        rows = read_csv(path)
        check(
            all(truth(row["roundtrip_matches_encoded_matrix"]) for row in rows),
            f"codec roundtrip failure: {path.parent.name}",
            failures,
        )
        exact_rows = [row for row in rows if truth(row["exact_source_reconstruction"])]
        check(bool(exact_rows), f"no exact source stream: {path.parent.name}", failures)
        exact_files += bool(exact_rows)
    check(len(files) == 6, "codec roundtrip files must cover six projections", failures)
    return {"projection_files": len(files), "files_with_exact_stream": exact_files}


def audit_hardware(
    publication_root: Path,
    failures: list[str],
    *,
    expected_dc_runs: int,
) -> dict[str, object]:
    yosys = read_csv(publication_root / "hardware" / "multicase_yosys.csv")
    check(len(yosys) == 42, "expected 42 generic RTL validation rows", failures)
    check(all(row["status"] == "PASS" for row in yosys), "generic RTL validation failure", failures)
    dc_path = publication_root / "hardware" / "dc_synthesis.csv"
    dc_rows = read_csv(dc_path) if dc_path.is_file() else []
    check(
        len(dc_rows) == expected_dc_runs,
        f"expected {expected_dc_runs} matched DC rows, found {len(dc_rows)}",
        failures,
    )
    if dc_rows:
        check(
            all(row["report_health_status"] != "FAIL" for row in dc_rows),
            "DC report health failure",
            failures,
        )
        check(
            all(truth(row["compile_mode_verified_end_to_end"]) for row in dc_rows),
            "DC compile mode was not verified end to end",
            failures,
        )
        check(
            all(row["flist_source_count"] == "1" for row in dc_rows),
            "DC source closure contains unrelated files",
            failures,
        )
    return {"generic_validation_rows": len(yosys), "dc_rows": len(dc_rows)}


def render_report(summary: Mapping[str, object], failures: Sequence[str]) -> str:
    status = "PASS" if not failures else "FAIL"
    lines = [
        "# Synthesis-Calibrated VQ V4 Scientific Audit",
        "",
        f"**Overall: {status}**",
        "",
        "## Checks",
        "",
        f"- Ternary source artifacts: {summary['weights']}",
        f"- Three-way task-signal split: {summary['task_signals']}",
        f"- Candidate/final-test policy: {summary['candidate_protocol']}",
        f"- Strict metadata replay: {summary['strict_replay']}",
        f"- Complete codec roundtrip: {summary['codec_roundtrip']}",
        f"- RTL and synthesis evidence: {summary['hardware']}",
        "- Publication path portability: checked after structured freeze.",
        "",
        "## Claim boundary",
        "",
        "The audit establishes deterministic crop provenance, strict sequence-disjoint "
        "calibration/selection/final-test usage, complete codec accounting, bit-exact "
        "RTL validation, and report health for the measured synthesis crops. It does "
        "not establish full-model quality, full-layer PPA, routed timing, or global "
        "compression below the direct lossless baseline.",
        "",
    ]
    if failures:
        lines.extend(["## Failures", ""] + [f"- {item}" for item in failures] + [""])
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work-root", type=Path, required=True)
    parser.add_argument("--publication-root", type=Path, required=True)
    parser.add_argument("--expected-dc-runs", type=int, default=10)
    args = parser.parse_args()
    work_root = args.work_root.resolve()
    publication_root = args.publication_root.resolve()
    failures: list[str] = []
    summary = {
        "weights": audit_weight_artifacts(work_root, failures),
        "task_signals": audit_task_signals(work_root, failures),
        "candidate_protocol": audit_candidate_protocol(work_root, failures),
        "strict_replay": audit_strict_replay(work_root, failures),
        "codec_roundtrip": audit_codec_roundtrip(work_root, failures),
        "hardware": audit_hardware(
            publication_root,
            failures,
            expected_dc_runs=args.expected_dc_runs,
        ),
    }
    try:
        assert_portable(publication_root)
        summary["portable_paths"] = True
    except RuntimeError as error:
        failures.append(str(error))
        summary["portable_paths"] = False
    summary["status"] = "PASS" if not failures else "FAIL"
    summary["failures"] = failures
    (publication_root / "audit_summary.json").write_text(
        json.dumps(summary, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    (publication_root / "scientific_audit_report.md").write_text(
        render_report(summary, failures), encoding="utf-8"
    )
    print(json.dumps(summary, indent=2, sort_keys=True))
    return 0 if not failures else 1


if __name__ == "__main__":
    raise SystemExit(main())
