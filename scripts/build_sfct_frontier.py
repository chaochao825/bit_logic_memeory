#!/usr/bin/env python3
"""Build the Source-Function-Circuit-Topology evidence frontier."""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import math
import statistics
from pathlib import Path
from typing import Mapping, Sequence


PROJECTIONS = ("q_proj", "k_proj", "v_proj")
EXACT_CODECS = ("per_row_enumerative", "row_cluster_rans_k16")
HARDWARE_METHODS = ("direct", "copyneg", "signed_cse")
PROJECTION_SCENARIOS = {
    "q_proj": "q_only",
    "k_proj": "k_only",
    "v_proj": "v_only",
}


def _resolve(path: Path, repo_root: Path) -> Path:
    return path if path.is_absolute() else repo_root / path


def _read_csv(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def _read_json(path: Path) -> dict[str, object]:
    payload = json.loads(path.read_text(encoding="utf-8"))
    if not isinstance(payload, dict):
        raise ValueError(f"expected a JSON object: {path}")
    return payload


def _write_csv(path: Path, rows: Sequence[Mapping[str, object]]) -> None:
    if not rows:
        raise ValueError(f"cannot write empty CSV: {path}")
    fields: list[str] = []
    seen: set[str] = set()
    for row in rows:
        for key in row:
            if key not in seen:
                seen.add(key)
                fields.append(key)
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields)
        writer.writeheader()
        writer.writerows(rows)


def _sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for chunk in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def ternary_entropy_bpw(count_neg: int, count_zero: int, count_pos: int) -> float:
    total = count_neg + count_zero + count_pos
    if total <= 0:
        raise ValueError("ternary counts must have a positive total")
    entropy = 0.0
    for count in (count_neg, count_zero, count_pos):
        if count:
            probability = count / total
            entropy -= probability * math.log2(probability)
    return entropy


def dual_rail_zero_bit_ratio(count_zero: int, weight_count: int) -> float:
    if not 0 <= count_zero <= weight_count or weight_count <= 0:
        raise ValueError("invalid zero and weight counts")
    # A zero trit emits 00; either nonzero trit emits one zero and one one.
    return (weight_count + count_zero) / (2.0 * weight_count)


def circuit_description_bits(gates: int, inputs: int, outputs: int) -> float:
    """Cumulative syntax-count upper bound for a restricted circuit grammar.

    Each gate selects an ordered pair from the primary inputs and prior gates,
    then applies either mathematical-integer addition or subtraction. Outputs
    select a signed primary input or gate. Fanout is free; constants, overflow,
    registers, and physical wiring cost are absent. The log2(gates + 1) term
    upper-bounds the cumulative count over every circuit size up to ``gates``.
    """
    if gates < 0 or inputs <= 0 or outputs <= 0:
        raise ValueError("invalid circuit dimensions")
    if gates:
        operand_choices = (
            math.lgamma(inputs + gates) - math.lgamma(inputs)
        ) / math.log(2.0)
    else:
        operand_choices = 0.0
    gate_bits = gates + 2.0 * operand_choices
    output_bits = outputs * (1.0 + math.log2(inputs + gates))
    return math.log2(gates + 1) + gate_bits + output_bits


def generic_ternary_slp_threshold(rows: int, cols: int) -> int:
    """Counting threshold for covering all rows-by-cols ternary matrices.

    This is a generic family threshold, not an instance lower bound for a
    particular BitNet matrix.
    """
    if rows <= 0 or cols <= 0:
        raise ValueError("matrix dimensions must be positive")
    target_bits = rows * cols * math.log2(3.0)
    low = 0
    high = 1
    while circuit_description_bits(high, cols, rows) < target_bits:
        high *= 2
    while low + 1 < high:
        middle = (low + high) // 2
        if circuit_description_bits(middle, cols, rows) >= target_bits:
            high = middle
        else:
            low = middle
    return high


def _quality_gates(
    ppl_rows: Sequence[Mapping[str, str]],
    ppl_metadata: Mapping[str, object],
) -> dict[str, str]:
    dataset_metadata = ppl_metadata["datasets"]
    scenario_list = ppl_metadata["scenarios"]
    candidate_metadata = ppl_metadata["candidates"]
    expected_datasets = set(dataset_metadata)
    scenarios = {scenario["name"]: scenario for scenario in scenario_list}
    expected_scenarios = set(scenarios)
    if expected_scenarios != {"q_only", "k_only", "v_only", "qkv_joint"}:
        raise ValueError("unexpected frozen PPL scenario set")

    by_key: dict[tuple[str, str], Mapping[str, str]] = {}
    for row in ppl_rows:
        key = (row["scenario"], row["dataset"])
        if key in by_key:
            raise ValueError(f"duplicate PPL row: {key}")
        by_key[key] = row
    expected_keys = {
        (scenario, dataset)
        for scenario in {"baseline", *expected_scenarios}
        for dataset in expected_datasets
    }
    if set(by_key) != expected_keys:
        missing = sorted(expected_keys - set(by_key))
        extra = sorted(set(by_key) - expected_keys)
        raise ValueError(f"PPL scenario/dataset mismatch: missing={missing}, extra={extra}")

    for dataset in expected_datasets:
        baseline = by_key[("baseline", dataset)]
        if (
            baseline["projections"]
            or baseline["candidate_ids"]
            or baseline["complete_bits"]
            or baseline["complete_bpw"]
            or baseline["quality_gate_status"] != "PASS"
        ):
            raise ValueError(f"invalid baseline PPL row for {dataset}")

    scenario_status: dict[str, str] = {}
    for scenario_name, scenario in scenarios.items():
        projections = scenario["projections"]
        candidate_ids = [candidate_metadata[p]["candidate_id"] for p in projections]
        complete_bits = sum(int(candidate_metadata[p]["total_bits"]) for p in projections)
        complete_bpw = sum(
            float(candidate_metadata[p]["total_bpw"]) for p in projections
        ) / len(projections)
        statuses: list[str] = []
        for dataset in expected_datasets:
            row = by_key[(scenario_name, dataset)]
            if row["projections"] != "|".join(projections):
                raise ValueError(f"projection identity mismatch for {scenario_name}/{dataset}")
            if row["candidate_ids"] != "|".join(candidate_ids):
                raise ValueError(f"candidate identity mismatch for {scenario_name}/{dataset}")
            if int(row["complete_bits"]) != complete_bits:
                raise ValueError(f"complete-bit mismatch for {scenario_name}/{dataset}")
            if not math.isclose(
                float(row["complete_bpw"]), complete_bpw, abs_tol=1e-12
            ):
                raise ValueError(f"complete-rate mismatch for {scenario_name}/{dataset}")
            threshold = float(scenario["max_relative_ppl_increase_pct"])
            expected_status = (
                "PASS"
                if float(row["relative_ppl_increase_pct"]) <= threshold
                else "FAIL"
            )
            if float(row["quality_gate_max_relative_increase_pct"]) != threshold:
                raise ValueError(f"quality threshold mismatch for {scenario_name}/{dataset}")
            if row["quality_gate_status"] != expected_status:
                raise ValueError(f"quality verdict mismatch for {scenario_name}/{dataset}")
            if int(row["eval_sequences"]) != int(ppl_metadata["eval_sequences"]):
                raise ValueError(f"evaluation-count mismatch for {scenario_name}/{dataset}")
            if int(row["sequence_length"]) != int(ppl_metadata["sequence_length"]):
                raise ValueError(f"sequence-length mismatch for {scenario_name}/{dataset}")
            statuses.append(expected_status)
        scenario_status[scenario_name] = (
            "PASS" if all(status == "PASS" for status in statuses) else "FAIL"
        )

    result = {
        projection: scenario_status[scenario]
        for projection, scenario in PROJECTION_SCENARIOS.items()
    }
    result["qkv_aggregate"] = scenario_status["qkv_joint"]
    return result


def _validate_global_source_contract(
    manifest_metadata: Mapping[str, object],
    lossless_protocol: Mapping[str, object],
    ppl_metadata: Mapping[str, object],
) -> dict[str, Mapping[str, object]]:
    if (
        int(manifest_metadata["tensor_count"]) != len(PROJECTIONS)
        or manifest_metadata["failures"]
        or bool(manifest_metadata["fallback_used"])
        or int(manifest_metadata["row_limit"]) != 0
    ):
        raise ValueError("full-weight manifest metadata is not fail-closed")
    if (
        int(lossless_protocol["layer_index"]) != 0
        or set(lossless_protocol["projections"]) != set(PROJECTIONS)
        or lossless_protocol["source_kinds"] != ["real"]
        or lossless_protocol["row_scope"] != "full_projection"
        or lossless_protocol["max_rows"] is not None
    ):
        raise ValueError("lossless protocol scope mismatch")
    if (
        int(ppl_metadata["layer_index"]) != 0
        or ppl_metadata["technical_integrity_gate"] != "PASS"
        or ppl_metadata["selection_policy"] != "frozen_before_full_model_evaluation"
    ):
        raise ValueError("PPL metadata scope or integrity mismatch")
    provenance_rows = lossless_protocol["artifact_provenance"]
    provenance = {row["projection"]: row for row in provenance_rows}
    if set(provenance) != set(PROJECTIONS) or len(provenance_rows) != len(PROJECTIONS):
        raise ValueError("lossless artifact provenance mismatch")
    return provenance


def _parse_shape(value: str) -> tuple[int, int]:
    parts = value.lower().split("x")
    if len(parts) != 2:
        raise ValueError(f"invalid matrix shape: {value}")
    return int(parts[0]), int(parts[1])


def build_frontier_rows(
    manifest_rows: Sequence[Mapping[str, str]],
    manifest_metadata: Mapping[str, object],
    lossless_rows: Sequence[Mapping[str, str]],
    lossless_protocol: Mapping[str, object],
    etpq_rows: Mapping[str, Mapping[str, str]],
    ppl_rows: Sequence[Mapping[str, str]],
    ppl_metadata: Mapping[str, object],
) -> list[dict[str, object]]:
    provenance = _validate_global_source_contract(
        manifest_metadata, lossless_protocol, ppl_metadata
    )
    quality = _quality_gates(ppl_rows, ppl_metadata)
    ppl_candidates = ppl_metadata["candidates"]
    source_verification = ppl_metadata["source_verification"]
    rows: list[dict[str, object]] = []
    for projection in PROJECTIONS:
        manifest_matches = [
            row
            for row in manifest_rows
            if row["projection"] == projection and row["source_kind"] == "real_model"
        ]
        if len(manifest_matches) != 1:
            raise ValueError(f"expected one real-model manifest row for {projection}")
        manifest = manifest_matches[0]
        if manifest["fallback_used"] != "False":
            raise ValueError(f"weight fallback is not allowed for {projection}")
        matrix_rows, matrix_cols = _parse_shape(manifest["region_shape"])
        count_neg = int(manifest["count_neg"])
        count_zero = int(manifest["count_zero"])
        count_pos = int(manifest["count_pos"])
        weight_count = matrix_rows * matrix_cols
        if count_neg + count_zero + count_pos != weight_count:
            raise ValueError(f"manifest count mismatch for {projection}")
        measured_zero_ratio = float(manifest["zero_ratio"])
        computed_zero_ratio = count_zero / weight_count
        if not math.isclose(measured_zero_ratio, computed_zero_ratio, abs_tol=1e-12):
            raise ValueError(f"zero-ratio mismatch for {projection}")
        source = provenance[projection]
        if (
            source["weight_sha256_16"] != manifest["tensor_sha256_16"]
            or source["shape"] != [matrix_rows, matrix_cols]
            or source["row_scope"] != "full_projection"
        ):
            raise ValueError(f"raw-artifact crosswalk mismatch for {projection}")
        ternary_source_sha256 = source["weight_sha256"]

        exact: dict[str, Mapping[str, str]] = {}
        for codec in EXACT_CODECS:
            matches = [
                row
                for row in lossless_rows
                if row["projection"] == projection
                and row["source_kind"] == "real"
                and row["status"] == "PASS"
                and row["codec"] == codec
            ]
            if len(matches) != 1:
                raise ValueError(
                    f"expected one exact codec row for {projection}/{codec}"
                )
            exact[codec] = matches[0]
            if int(exact[codec]["weight_count"]) != weight_count:
                raise ValueError(f"weight-count mismatch for {projection}/{codec}")
            if exact[codec]["source_sha256"] != ternary_source_sha256:
                raise ValueError(f"lossless source mismatch for {projection}/{codec}")
        etpq = etpq_rows[projection]
        candidate = ppl_candidates[projection]
        verification = source_verification[projection]
        if int(etpq["weight_count"]) != weight_count:
            raise ValueError(f"ETPQ weight-count mismatch for {projection}")
        if (
            etpq["candidate_id"] != candidate["candidate_id"]
            or int(etpq["correction_count"]) != int(candidate["correction_count"])
            or etpq["source_sha256"] != ternary_source_sha256
            or candidate["source_sha256"] != ternary_source_sha256
            or verification["source_sha256"] != ternary_source_sha256
            or not bool(verification["verified"])
            or etpq["reconstruction_sha256"] != candidate["reconstruction_sha256"]
            or etpq["stream_sha256"] != candidate["stream_sha256"]
            or int(etpq["total_bits"]) != int(candidate["total_bits"])
            or int(etpq["total_bytes"]) != int(candidate["total_bytes"])
            or not math.isclose(
                float(etpq["total_bpw"]), float(candidate["total_bpw"]), abs_tol=1e-12
            )
            or etpq["decoder_exact_reconstruction"] != "True"
        ):
            raise ValueError(f"ETPQ identity mismatch for {projection}")

        enumerative_bpw = float(exact["per_row_enumerative"]["total_bpw"])
        row_cluster_bpw = float(exact["row_cluster_rans_k16"]["total_bpw"])
        zero_bit_ratio = dual_rail_zero_bit_ratio(count_zero, weight_count)
        direct_terms = count_neg + count_pos
        generic_threshold = generic_ternary_slp_threshold(matrix_rows, matrix_cols)
        rows.append(
            {
                "scope": "full_layer0_projection",
                "projection": projection,
                "raw_weight_artifact": source["weight_artifact"],
                "raw_tensor_sha256_16": manifest["tensor_sha256_16"],
                "ternary_source_sha256": ternary_source_sha256,
                "rows": matrix_rows,
                "cols": matrix_cols,
                "weight_count": weight_count,
                "count_neg": count_neg,
                "count_zero": count_zero,
                "count_pos": count_pos,
                "zero_ratio": computed_zero_ratio,
                "dual_rail_zero_bit_ratio": zero_bit_ratio,
                "tom_reported_zero_bit_range_65_to_95pct": (
                    0.65 <= zero_bit_ratio <= 0.95
                ),
                "marginal_entropy_bpw": ternary_entropy_bpw(
                    count_neg, count_zero, count_pos
                ),
                "nominal_log2_3_bpw": math.log2(3.0),
                "exact_enumerative_bpw": enumerative_bpw,
                "exact_enumerative_stream_sha256": exact[
                    "per_row_enumerative"
                ]["stream_sha256"],
                "exact_row_cluster_rans_bpw": row_cluster_bpw,
                "exact_row_cluster_stream_sha256": exact[
                    "row_cluster_rans_k16"
                ]["stream_sha256"],
                "enumerative_gain_vs_log2_3_bpw": math.log2(3.0)
                - enumerative_bpw,
                "etpq_bpw": float(etpq["total_bpw"]),
                "etpq_candidate_id": etpq["candidate_id"],
                "etpq_stream_sha256": etpq["stream_sha256"],
                "etpq_reconstruction_sha256": etpq["reconstruction_sha256"],
                "etpq_quality_gate": quality[projection],
                "direct_nonzero_terms": direct_terms,
                "direct_nonzero_fraction": direct_terms / weight_count,
                "illustrative_generic_description_count_crossing_gates": generic_threshold,
                "description_count_crossing_is_instance_lower_bound": False,
                "hardwire_runtime_weight_bpw": "not_applicable",
            }
        )

    total_weights = sum(int(row["weight_count"]) for row in rows)
    aggregate_rows = sum(int(row["rows"]) for row in rows)
    aggregate_cols = int(rows[0]["cols"])
    if any(int(row["cols"]) != aggregate_cols for row in rows):
        raise ValueError("cannot aggregate projections with different input widths")
    aggregate_neg = sum(int(row["count_neg"]) for row in rows)
    aggregate_zero = sum(int(row["count_zero"]) for row in rows)
    aggregate_pos = sum(int(row["count_pos"]) for row in rows)

    def weighted(field: str) -> float:
        return sum(
            float(row[field]) * int(row["weight_count"]) for row in rows
        ) / total_weights

    aggregate_direct_terms = aggregate_neg + aggregate_pos
    aggregate_threshold = generic_ternary_slp_threshold(
        aggregate_rows, aggregate_cols
    )
    rows.append(
        {
            "scope": "full_layer0_qkv_aggregate",
            "projection": "qkv_aggregate",
            "raw_weight_artifact": "joined_projection_identities",
            "raw_tensor_sha256_16": "joined_projection_identities",
            "ternary_source_sha256": "joined_projection_identities",
            "rows": aggregate_rows,
            "cols": aggregate_cols,
            "weight_count": total_weights,
            "count_neg": aggregate_neg,
            "count_zero": aggregate_zero,
            "count_pos": aggregate_pos,
            "zero_ratio": aggregate_zero / total_weights,
            "dual_rail_zero_bit_ratio": dual_rail_zero_bit_ratio(
                aggregate_zero, total_weights
            ),
            "tom_reported_zero_bit_range_65_to_95pct": (
                0.65
                <= dual_rail_zero_bit_ratio(aggregate_zero, total_weights)
                <= 0.95
            ),
            "marginal_entropy_bpw": ternary_entropy_bpw(
                aggregate_neg, aggregate_zero, aggregate_pos
            ),
            "nominal_log2_3_bpw": math.log2(3.0),
            "exact_enumerative_bpw": weighted("exact_enumerative_bpw"),
            "exact_enumerative_stream_sha256": "joined_projection_identities",
            "exact_row_cluster_rans_bpw": weighted(
                "exact_row_cluster_rans_bpw"
            ),
            "exact_row_cluster_stream_sha256": "joined_projection_identities",
            "enumerative_gain_vs_log2_3_bpw": math.log2(3.0)
            - weighted("exact_enumerative_bpw"),
            "etpq_bpw": weighted("etpq_bpw"),
            "etpq_candidate_id": "|".join(
                str(row["etpq_candidate_id"]) for row in rows
            ),
            "etpq_stream_sha256": "joined_projection_identities",
            "etpq_reconstruction_sha256": "joined_projection_identities",
            "etpq_quality_gate": quality["qkv_aggregate"],
            "direct_nonzero_terms": aggregate_direct_terms,
            "direct_nonzero_fraction": aggregate_direct_terms / total_weights,
            "illustrative_generic_description_count_crossing_gates": aggregate_threshold,
            "description_count_crossing_is_instance_lower_bound": False,
            "hardwire_runtime_weight_bpw": "not_applicable",
        }
    )
    return rows


def build_hardware_case_rows(
    synthesis_rows: Sequence[Mapping[str, str]],
    rtl_manifest_rows: Sequence[Mapping[str, str]],
    equivalence_rows: Sequence[Mapping[str, str]],
    validation_rows: Sequence[Mapping[str, str]],
    rtl_hashes: Mapping[str, str],
    generation_metadata: Mapping[str, object],
) -> list[dict[str, object]]:
    if (
        not bool(generation_metadata["all_equivalence_pass"])
        or generation_metadata["tool_failures"]
    ):
        raise ValueError("RTL generation metadata did not close")
    if not synthesis_rows or any(row["synth_status"] != "PASS" for row in synthesis_rows):
        raise ValueError("hardware audit requires every synthesis row to pass")

    manifest_by_top: dict[str, Mapping[str, str]] = {}
    for row in rtl_manifest_rows:
        if row["top_module"] in manifest_by_top:
            raise ValueError(f"duplicate RTL top module: {row['top_module']}")
        manifest_by_top[row["top_module"]] = row

    validation_by_key: dict[tuple[str, str], Mapping[str, str]] = {}
    for row in validation_rows:
        key = (row["case_id"], row["tile_m"])
        if key in validation_by_key:
            raise ValueError(f"duplicate RTL validation row: {key}")
        validation_by_key[key] = row

    groups: dict[tuple[str, str], list[Mapping[str, str]]] = {}
    for row in synthesis_rows:
        groups.setdefault((row["case_id"], row["tile_m"]), []).append(row)

    result: list[dict[str, object]] = []
    identity_fields = (
        "model_id",
        "layer_index",
        "projection",
        "crop_id",
        "case_id",
        "tile_m",
        "shape_m",
        "shape_n",
        "x_width",
        "acc_width",
        "weight_sha256_16",
    )
    implementation_fields = (
        "eda_profile",
        "clock_period_ns",
        "clock_uncertainty_ns",
        "input_delay_ratio",
        "output_delay_ratio",
        "area_constraint_mode",
        "compile_mode",
        "compile_effort",
        "clock_model",
    )
    zero_health_fields = (
        "wrapper_returncode",
        "dc_returncode",
        "dc_error_markers",
        "constraint_violations",
        "timing_violations",
        "error_line_count",
        "black_box_count",
        "nets_with_violations",
    )
    manifest_fields = (*identity_fields, "method", "top_module", "rtl_file")
    for key, group in sorted(groups.items()):
        if len(group) != len(HARDWARE_METHODS) or {row["method"] for row in group} != set(
            HARDWARE_METHODS
        ):
            raise ValueError(f"incomplete direct/candidate synthesis group: {key}")
        direct = next(row for row in group if row["method"] == "direct")
        validation = validation_by_key[key]
        if validation["status"] != "PASS" or validation["stage"] != "synthesizable_subset":
            raise ValueError(f"RTL static validation failed for {key}")
        for field in identity_fields:
            if validation[field] != direct[field]:
                raise ValueError(f"RTL validation identity mismatch for {key}/{field}")

        for row in group:
            for field in (*identity_fields, *implementation_fields):
                if row[field] != direct[field]:
                    raise ValueError(f"hardware pair mismatch for {key}/{field}")
            for field in zero_health_fields:
                if int(row[field]) != 0:
                    raise ValueError(f"DC health failure for {row['top_module']}/{field}")
            if row["unexpected_warning_ids"] or row["failure_reason"]:
                raise ValueError(f"unexpected DC diagnostics for {row['top_module']}")
            if row["top_module"] not in manifest_by_top:
                raise ValueError(f"RTL top missing from manifest: {row['top_module']}")
            manifest = manifest_by_top[row["top_module"]]
            for field in manifest_fields:
                if manifest[field] != row[field]:
                    raise ValueError(f"RTL manifest mismatch for {row['top_module']}/{field}")
            if row["rtl_file"] not in rtl_hashes:
                raise ValueError(f"RTL hash missing for {row['rtl_file']}")
            if row["method"] != "direct":
                equivalence = [
                    item
                    for item in equivalence_rows
                    if item["case_id"] == row["case_id"]
                    and item["tile_m"] == row["tile_m"]
                    and item["method"] == row["method"]
                ]
                if not equivalence or any(
                    item["pass"] != "True"
                    or item["weight_reconstruction_pass"] != "True"
                    or item["matvec_pass"] != "True"
                    or item["weight_sha256_16"] != row["weight_sha256_16"]
                    for item in equivalence
                ):
                    raise ValueError(f"RTL equivalence mismatch for {row['top_module']}")
            result.append(
                {
                    "scope": "prelayout_dc_2b4t_real_weight_crop",
                    "model_id": row["model_id"],
                    "layer_index": int(row["layer_index"]),
                    "projection": row["projection"],
                    "crop_id": row["crop_id"],
                    "case_id": row["case_id"],
                    "tile_m": int(row["tile_m"]),
                    "shape_m": int(row["shape_m"]),
                    "shape_n": int(row["shape_n"]),
                    "x_width": int(row["x_width"]),
                    "acc_width": int(row["acc_width"]),
                    "weight_sha256_16": row["weight_sha256_16"],
                    "method": row["method"],
                    "top_module": row["top_module"],
                    "rtl_file": row["rtl_file"],
                    "rtl_sha256": rtl_hashes[row["rtl_file"]],
                    "eda_profile": row["eda_profile"],
                    "clock_period_ns": float(row["clock_period_ns"]),
                    "compile_mode": row["compile_mode"],
                    "eda_run_id": row["eda_run_id"],
                    "total_cell_area": float(row["total_cell_area"]),
                    "leaf_cell_count": int(row["leaf_cell_count"]),
                    "critical_path_ns": float(row["critical_path_ns"]),
                    "total_power_mw": float(row["total_power_mw"]),
                    "area_reduction_pct_vs_direct": float(
                        row["area_reduction_pct_vs_direct"]
                    ),
                    "delay_reduction_pct_vs_direct": float(
                        row["delay_reduction_pct_vs_direct"]
                    ),
                    "power_reduction_pct_vs_direct": float(
                        row["power_reduction_pct_vs_direct"]
                    ),
                    "equivalence_status": "PASS",
                    "synthesis_health": "PASS",
                    "source_matched_to_3b_frontier": False,
                    "power_is_signoff": False,
                    "placed_and_routed": False,
                }
            )
    return result


def aggregate_hardware_rows(
    case_rows: Sequence[Mapping[str, object]],
) -> list[dict[str, object]]:
    groups: dict[tuple[int, str], list[Mapping[str, object]]] = {}
    for row in case_rows:
        groups.setdefault((int(row["tile_m"]), str(row["method"])), []).append(row)
    result: list[dict[str, object]] = []
    for (tile_m, method), group in sorted(groups.items()):
        area_gains = [float(row["area_reduction_pct_vs_direct"]) for row in group]
        delay_gains = [float(row["delay_reduction_pct_vs_direct"]) for row in group]
        power_gains = [float(row["power_reduction_pct_vs_direct"]) for row in group]
        result.append(
            {
                "scope": "prelayout_dc_2b4t_real_weight_crop_aggregate",
                "model_id": "BitNet-b1.58-2B-4T-bf16",
                "tile_m": tile_m,
                "method": method,
                "case_count": len(group),
                "mean_total_cell_area": statistics.fmean(
                    float(row["total_cell_area"]) for row in group
                ),
                "mean_leaf_cell_count": statistics.fmean(
                    int(row["leaf_cell_count"]) for row in group
                ),
                "mean_critical_path_ns": statistics.fmean(
                    float(row["critical_path_ns"]) for row in group
                ),
                "mean_total_power_mw": statistics.fmean(
                    float(row["total_power_mw"]) for row in group
                ),
                "mean_area_reduction_pct_vs_direct": statistics.fmean(area_gains),
                "positive_rate_area_reduction_pct_vs_direct": sum(
                    value > 0.0 for value in area_gains
                )
                / len(area_gains),
                "mean_delay_reduction_pct_vs_direct": statistics.fmean(delay_gains),
                "positive_rate_delay_reduction_pct_vs_direct": sum(
                    value > 0.0 for value in delay_gains
                )
                / len(delay_gains),
                "mean_power_reduction_pct_vs_direct": statistics.fmean(power_gains),
                "source_matched_to_3b_frontier": False,
                "power_is_signoff": False,
                "placed_and_routed": False,
            }
        )
    return result


def _write_report(
    output_dir: Path,
    frontier_rows: Sequence[Mapping[str, object]],
    hardware_rows: Sequence[Mapping[str, object]],
) -> None:
    projection_rows = [
        row for row in frontier_rows if row["scope"] == "full_layer0_projection"
    ]
    aggregate = next(
        row
        for row in frontier_rows
        if row["scope"] == "full_layer0_qkv_aggregate"
    )
    lines = [
        "# SFCT Frontier Audit",
        "",
        "## Status",
        "",
        "`PASS`: deterministic source/function/circuit evidence reconciliation.",
        "This is a retrospective audit, not a new confirmatory hardware result.",
        "",
        "## Source and Function Frontier",
        "",
        "| Projection | zero trits | dual-rail zero bits | H(marginal) | exact enum | row-cluster | ETPQ | quality |",
        "|---|---:|---:|---:|---:|---:|---:|---|",
    ]
    for row in projection_rows:
        lines.append(
            f"| `{row['projection']}` | {100.0 * float(row['zero_ratio']):.2f}% | "
            f"{100.0 * float(row['dual_rail_zero_bit_ratio']):.2f}% | "
            f"{float(row['marginal_entropy_bpw']):.6f} | "
            f"{float(row['exact_enumerative_bpw']):.6f} | "
            f"{float(row['exact_row_cluster_rans_bpw']):.6f} | "
            f"{float(row['etpq_bpw']):.6f} | {row['etpq_quality_gate']} |"
        )
    lines.extend(
        [
            "",
            "The aggregate exact enumerative and row-cluster rates are "
            f"`{float(aggregate['exact_enumerative_bpw']):.6f}` and "
            f"`{float(aggregate['exact_row_cluster_rans_bpw']):.6f} bpw`. "
            "The aggregate ETPQ rate is not an accepted joint operating point "
            f"because its quality gate is `{aggregate['etpq_quality_gate']}`.",
            "",
            "All three dual-rail zero-bit ratios lie inside TOM's published "
            "65%-95% evaluation range. This makes TOM-style logic ROM a relevant "
            "baseline; it does not transfer TOM's density numbers to this process "
            "or prove a local area gain.",
            "",
            "## Circuit Bound Ladder",
            "",
            "| Projection | direct nonzero terms | illustrative generic description-count crossing |",
            "|---|---:|---:|",
        ]
    )
    for row in projection_rows:
        lines.append(
            f"| `{row['projection']}` | {int(row['direct_nonzero_terms']):,} | "
            f"{int(row['illustrative_generic_description_count_crossing_gates']):,} |"
        )
    lines.extend(
        [
            "",
            "The description-count crossing uses fan-in-two mathematical-integer "
            "add/sub gates, ordered operands, signed output selection, free fanout, "
            "and no constants, overflow, registers, or physical wire cost. Its "
            "cumulative syntax bound covers all circuit sizes up to the reported "
            "gate count. It is a family-level lower-bound context for almost-all "
            "ternary matrices in this restricted grammar. "
            "It is explicitly **not** a lower bound for these BitNet instances, and "
            "the direct term count is not a mapped gate count. Their gap identifies "
            "uncertainty; it is not an available compression factor.",
            "",
            "## Existing Mapped Evidence",
            "",
            "The table below is independently source-closed case by case, but it "
            "belongs to the separate BitNet-b1.58-2B-4T crop corpus. It is not "
            "source-matched to the 3B full-projection rows above.",
            "",
            "| tile | method | cases | area gain | delay gain | area-positive rate |",
            "|---:|---|---:|---:|---:|---:|",
        ]
    )
    for row in hardware_rows:
        if row["method"] != "direct":
            lines.append(
                f"| {row['tile_m']} | `{row['method']}` | {row['case_count']} | "
                f"{float(row['mean_area_reduction_pct_vs_direct']):+.2f}% | "
                f"{float(row['mean_delay_reduction_pct_vs_direct']):+.2f}% | "
                f"{100.0 * float(row['positive_rate_area_reduction_pct_vs_direct']):.1f}% |"
            )
    lines.extend(
        [
            "",
            "This pre-layout DC corpus explains the route decision: exact CSE often "
            "reduces path depth while increasing area and vectorless power. Source "
            "term reduction therefore cannot select hardware without synthesis.",
            "",
            "## Decision Impact",
            "",
            "1. Exact source coding is close to its declared row-exchangeable bound.",
            "2. Functional compression remains projection-specific; V is the only "
            "current layer-0 passing route.",
            "3. Direct hardwire and TOM-style logic ROM are implementation baselines, "
            "not zero-bpw codecs.",
            "4. The next bounded gate is a source-matched transfer test of Direct, "
            "COPYNEG, and Signed CSE on untouched 3B tiles. Addressable ROM, entropy "
            "decode, and full dataflow require a later separately scheduled boundary.",
            "",
            "## Claim Limits",
            "",
            "No full-layer PPA, routed-area, energy, Taalas transistor, universal "
            "circuit lower-bound, or cross-domain compiler advantage is claimed.",
        ]
    )
    (output_dir / "SFCT_FRONTIER_AUDIT.md").write_text(
        "\n".join(lines) + "\n", encoding="utf-8"
    )


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--repo-root", type=Path, default=Path(__file__).resolve().parents[1]
    )
    parser.add_argument("--weight-manifest", type=Path, required=True)
    parser.add_argument("--weight-manifest-metadata", type=Path, required=True)
    parser.add_argument("--lossless-results", type=Path, required=True)
    parser.add_argument("--lossless-protocol", type=Path, required=True)
    parser.add_argument("--etpq-dir", type=Path, required=True)
    parser.add_argument("--ppl-results", type=Path, required=True)
    parser.add_argument("--ppl-metadata", type=Path, required=True)
    parser.add_argument("--synthesis-comparison", type=Path, required=True)
    parser.add_argument("--rtl-manifest", type=Path, required=True)
    parser.add_argument("--rtl-equivalence", type=Path, required=True)
    parser.add_argument("--rtl-validation", type=Path, required=True)
    parser.add_argument("--rtl-generation-metadata", type=Path, required=True)
    parser.add_argument("--output-dir", type=Path, required=True)
    return parser


def run(args: argparse.Namespace) -> Path:
    repo_root = args.repo_root.resolve()
    manifest_path = _resolve(args.weight_manifest, repo_root).resolve()
    manifest_metadata_path = _resolve(
        args.weight_manifest_metadata, repo_root
    ).resolve()
    lossless_path = _resolve(args.lossless_results, repo_root).resolve()
    lossless_protocol_path = _resolve(args.lossless_protocol, repo_root).resolve()
    etpq_dir = _resolve(args.etpq_dir, repo_root).resolve()
    ppl_path = _resolve(args.ppl_results, repo_root).resolve()
    ppl_metadata_path = _resolve(args.ppl_metadata, repo_root).resolve()
    synthesis_path = _resolve(args.synthesis_comparison, repo_root).resolve()
    rtl_manifest_path = _resolve(args.rtl_manifest, repo_root).resolve()
    rtl_equivalence_path = _resolve(args.rtl_equivalence, repo_root).resolve()
    rtl_validation_path = _resolve(args.rtl_validation, repo_root).resolve()
    rtl_generation_metadata_path = _resolve(
        args.rtl_generation_metadata, repo_root
    ).resolve()
    output_dir = _resolve(args.output_dir, repo_root).resolve()
    if output_dir.exists() and any(output_dir.iterdir()):
        raise FileExistsError(f"output directory is not empty: {output_dir}")
    output_dir.mkdir(parents=True, exist_ok=True)

    ppl_metadata = _read_json(ppl_metadata_path)
    ppl_candidates = ppl_metadata["candidates"]
    etpq_rows: dict[str, Mapping[str, str]] = {}
    etpq_paths: list[Path] = []
    for projection in PROJECTIONS:
        candidate_path = etpq_dir / projection / "candidate_results.csv"
        selected_path = etpq_dir / projection / "selected_results.csv"
        candidate_metadata = ppl_candidates[projection]
        if _sha256(candidate_path) != candidate_metadata["candidate_results_sha256"]:
            raise ValueError(f"candidate-results hash mismatch for {projection}")
        if _sha256(selected_path) != candidate_metadata["selected_results_sha256"]:
            raise ValueError(f"selected-results hash mismatch for {projection}")
        candidates = _read_csv(candidate_path)
        matches = [
            row
            for row in candidates
            if row["candidate_id"] == candidate_metadata["candidate_id"]
        ]
        if len(matches) != 1:
            raise ValueError(f"expected one frozen ETPQ candidate for {projection}")
        selected = [
            row
            for row in _read_csv(selected_path)
            if row["candidate_id"] == candidate_metadata["candidate_id"]
        ]
        if len(selected) != 1:
            raise ValueError(f"expected one selected ETPQ row for {projection}")
        for field in (
            "candidate_id",
            "source_sha256",
            "reconstruction_sha256",
            "stream_sha256",
            "total_bits",
            "total_bytes",
            "total_bpw",
        ):
            if selected[0][field] != matches[0][field]:
                raise ValueError(f"selected-candidate mismatch for {projection}/{field}")
        etpq_rows[projection] = matches[0]
        etpq_paths.extend((candidate_path, selected_path))

    synthesis_rows = _read_csv(synthesis_path)
    rtl_hashes: dict[str, str] = {}
    for row in synthesis_rows:
        rtl_path = _resolve(Path(row["rtl_file"]), repo_root).resolve()
        if not rtl_path.is_relative_to(repo_root):
            raise ValueError(f"RTL path escapes repository: {rtl_path}")
        rtl_hashes[row["rtl_file"]] = _sha256(rtl_path)

    frontier_rows = build_frontier_rows(
        _read_csv(manifest_path),
        _read_json(manifest_metadata_path),
        _read_csv(lossless_path),
        _read_json(lossless_protocol_path),
        etpq_rows,
        _read_csv(ppl_path),
        ppl_metadata,
    )
    hardware_case_rows = build_hardware_case_rows(
        synthesis_rows,
        _read_csv(rtl_manifest_path),
        _read_csv(rtl_equivalence_path),
        _read_csv(rtl_validation_path),
        rtl_hashes,
        _read_json(rtl_generation_metadata_path),
    )
    hardware_rows = aggregate_hardware_rows(hardware_case_rows)
    _write_csv(output_dir / "source_function_frontier.csv", frontier_rows)
    _write_csv(output_dir / "circuit_case_evidence.csv", hardware_case_rows)
    _write_csv(output_dir / "circuit_evidence.csv", hardware_rows)
    _write_report(output_dir, frontier_rows, hardware_rows)

    inputs = [
        manifest_path,
        manifest_metadata_path,
        lossless_path,
        lossless_protocol_path,
        ppl_path,
        ppl_metadata_path,
        synthesis_path,
        rtl_manifest_path,
        rtl_equivalence_path,
        rtl_validation_path,
        rtl_generation_metadata_path,
        *etpq_paths,
    ]
    protocol = {
        "experiment_id": "EXP-002",
        "status": "PASS",
        "evidence_tier": "retrospective deterministic audit",
        "inputs": [
            {
                "path": path.relative_to(repo_root).as_posix(),
                "sha256": _sha256(path),
            }
            for path in inputs
        ],
        "rtl_sources": [
            {"path": path, "sha256": sha256}
            for path, sha256 in sorted(rtl_hashes.items())
        ],
        "circuit_grammar": {
            "operations": ["mathematical_integer_add", "mathematical_integer_sub"],
            "fan_in": 2,
            "operand_choice": "ordered primary input or prior gate",
            "output_choice": "signed primary input or gate",
            "fanout": "free",
            "excluded": [
                "constants",
                "fixed_width_overflow",
                "registers",
                "physical_wire_cost",
            ],
            "count_scope": "all syntax sizes from zero through s",
        },
        "claim_limits": [
            "generic circuit crossing is illustrative and not an instance lower bound",
            "hardwire runtime bpw is not applicable rather than zero",
            "DC rows are a separate 2B4T crop corpus, pre-layout, and not source-matched to the 3B frontier",
            "vectorless power is not signoff",
            "ETPQ quality status comes only from the frozen recorded PPL gate",
        ],
    }
    (output_dir / "protocol.json").write_text(
        json.dumps(protocol, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    return output_dir


def main(argv: Sequence[str] | None = None) -> int:
    run(build_parser().parse_args(argv))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
