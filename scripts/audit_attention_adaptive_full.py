#!/usr/bin/env python3
"""Recompute the frozen attention-adaptive full-matrix decision."""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import math
import statistics
from pathlib import Path
from typing import Mapping, Sequence

import numpy as np


QKV = {"q_proj", "k_proj", "v_proj"}


def _sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for chunk in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def _read_csv(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def _as_bool(value: object) -> bool:
    if isinstance(value, bool):
        return value
    if str(value).lower() == "true":
        return True
    if str(value).lower() == "false":
        return False
    raise ValueError(f"not a serialized boolean: {value!r}")


def _weighted_gain(rows: Sequence[Mapping[str, object]]) -> float:
    weights = sum(int(row["weight_count"]) for row in rows)
    bits = sum(int(row["physical_gain_bits"]) for row in rows)
    if weights <= 0:
        raise ValueError("cannot aggregate zero weights")
    return bits / weights


def _expected_endpoints(protocol: Mapping[str, object]) -> list[str]:
    contract = protocol["endpoint_contract"]
    layers = [int(value) for value in contract["development_layers"]] + [
        int(value) for value in contract["confirmation_layers"]
    ]
    return [
        f"layer{layer}_{projection}"
        for layer in layers
        for projection in contract["projections"]
    ]


def _load_endpoint_details(result_dir: Path) -> list[dict[str, object]]:
    paths = sorted((result_dir / "endpoint_details" / "endpoints").glob("*/result.json"))
    return [json.loads(path.read_text(encoding="utf-8")) for path in paths]


def audit(
    *,
    result_dir: Path,
    protocol_path: Path,
) -> dict[str, object]:
    result_dir = result_dir.resolve()
    protocol_path = protocol_path.resolve()
    protocol = json.loads(protocol_path.read_text(encoding="utf-8"))
    snapshot = result_dir / "protocol.json"
    gate = json.loads((result_dir / "full_gate.json").read_text(encoding="utf-8"))
    benchmark = json.loads(
        (result_dir / "benchmark_summary.json").read_text(encoding="utf-8")
    )
    sequential_benchmark = json.loads(
        (result_dir / "sequential_decode_benchmark.json").read_text(
            encoding="utf-8"
        )
    )
    endpoint_csv = _read_csv(result_dir / "endpoint_results.csv")
    control_rows = _read_csv(result_dir / "control_results.csv")
    control_aggregate_csv = _read_csv(result_dir / "control_aggregates.csv")
    details = _load_endpoint_details(result_dir)
    expected = _expected_endpoints(protocol)
    detail_by_endpoint = {str(row["endpoint"]): row for row in details}
    csv_by_endpoint = {row["endpoint"]: row for row in endpoint_csv}

    checks: dict[str, bool] = {}
    checks["protocol_snapshot_exact"] = _sha256(snapshot) == _sha256(protocol_path)
    checks["all_28_endpoint_details_present"] = (
        len(details) == 28
        and sorted(detail_by_endpoint) == sorted(expected)
        and sorted(csv_by_endpoint) == sorted(expected)
    )
    checks["no_fallback"] = all(
        row["source"].get("fallback_used") is False for row in details
    )
    checks["ternary_counts_complete"] = all(
        int(row["source"]["count_neg"])
        + int(row["source"]["count_zero"])
        + int(row["source"]["count_pos"])
        == int(row["weight_count"])
        for row in details
    )
    checks["dispatch_matches_protocol"] = all(
        str(row["dispatch_method"])
        == ("row_histogram" if str(row["projection"]) in QKV else "global")
        for row in details
    )
    checks["all_real_streams_roundtrip"] = all(
        bool(row["all_real_streams_roundtrip"])
        and bool(row["global"]["decoder_exact_reconstruction"])
        and bool(row["adaptive"]["decoder_exact_reconstruction"])
        and bool(row["global"]["canonical_codebook_provenance_pass"])
        and bool(row["adaptive"]["canonical_codebook_provenance_pass"])
        for row in details
    )
    checks["real_rate_accounting_exact"] = all(
        int(row["global"]["total_bits"]) % 8 == 0
        and int(row["adaptive"]["total_bits"]) % 8 == 0
        and int(row["global"]["total_bits"]) // 8
        == int(row["global"]["total_bytes"])
        and int(row["adaptive"]["total_bits"]) // 8
        == int(row["adaptive"]["total_bytes"])
        and int(row["physical_gain_bits"])
        == int(row["global"]["total_bits"])
        - int(row["adaptive"]["total_bits"])
        and math.isclose(
            float(row["physical_gain_bpw"]),
            int(row["physical_gain_bits"]) / int(row["weight_count"]),
            rel_tol=0.0,
            abs_tol=1e-15,
        )
        for row in details
    )
    checks["endpoint_csv_matches_details"] = all(
        math.isclose(
            float(csv_by_endpoint[str(row["endpoint"])]["physical_gain_bpw"]),
            float(row["physical_gain_bpw"]),
            rel_tol=0.0,
            abs_tol=1e-15,
        )
        and int(csv_by_endpoint[str(row["endpoint"])]["global_total_bits"])
        == int(row["global"]["total_bits"])
        and int(csv_by_endpoint[str(row["endpoint"])]["adaptive_total_bits"])
        == int(row["adaptive"]["total_bits"])
        for row in details
    )

    expected_control_count = 6 * 2 * int(
        protocol["control_contract"]["development_seed_count"]
    ) + 6 * 2 * int(protocol["control_contract"]["confirmation_seed_count"])
    checks["control_count_exact"] = len(control_rows) == expected_control_count == 144
    checks["all_control_streams_roundtrip_and_provenance"] = all(
        _as_bool(row["global_roundtrip"])
        and _as_bool(row["adaptive_roundtrip"])
        and _as_bool(row["global_codebook_provenance_pass"])
        and _as_bool(row["adaptive_codebook_provenance_pass"])
        and _as_bool(row["audit_invariant_pass"])
        for row in control_rows
    )

    recomputed_control_aggregates: list[dict[str, object]] = []
    for scope in ("development", "confirmation"):
        expected_seed_count = int(
            protocol["control_contract"][f"{scope}_seed_count"]
        )
        for kind in protocol["control_contract"]["kinds"]:
            selected = [
                row
                for row in control_rows
                if row["evaluation_scope"] == scope and row["source_kind"] == kind
            ]
            for replicate in range(expected_seed_count):
                subset = [
                    row for row in selected if int(row["replicate"]) == replicate
                ]
                weight_count = sum(int(row["weight_count"]) for row in subset)
                gain_bits = sum(
                    int(row["global_total_bits"])
                    - int(row["adaptive_total_bits"])
                    for row in subset
                )
                recomputed_control_aggregates.append(
                    {
                        "evaluation_scope": scope,
                        "source_kind": str(kind),
                        "replicate": replicate,
                        "endpoint_count": len(subset),
                        "weight_count": weight_count,
                        "aggregate_gain_bpw": gain_bits / weight_count,
                    }
                )
    aggregate_lookup = {
        (row["evaluation_scope"], row["source_kind"], int(row["replicate"])): row
        for row in control_aggregate_csv
    }
    checks["control_aggregates_recomputed"] = all(
        len(
            [
                row
                for row in control_rows
                if row["evaluation_scope"] == aggregate["evaluation_scope"]
                and row["source_kind"] == aggregate["source_kind"]
                and int(row["replicate"]) == int(aggregate["replicate"])
            ]
        )
        == 6
        and math.isclose(
            float(
                aggregate_lookup[
                    (
                        str(aggregate["evaluation_scope"]),
                        str(aggregate["source_kind"]),
                        int(aggregate["replicate"]),
                    )
                ]["aggregate_gain_bpw"]
            ),
            float(aggregate["aggregate_gain_bpw"]),
            rel_tol=0.0,
            abs_tol=1e-15,
        )
        for aggregate in recomputed_control_aggregates
    )

    confirmation = [row for row in details if row["evaluation_scope"] == "confirmation"]
    confirmation_qkv = [row for row in confirmation if row["projection"] in QKV]
    all_projection_gain = _weighted_gain(confirmation)
    qkv_gain = _weighted_gain(confirmation_qkv)
    positive_fraction = sum(
        float(row["physical_gain_bpw"]) > 0.0 for row in confirmation_qkv
    ) / len(confirmation_qkv)
    projection_medians = {
        projection: float(
            statistics.median(
                float(row["physical_gain_bpw"])
                for row in confirmation_qkv
                if row["projection"] == projection
            )
        )
        for projection in sorted(QKV)
    }
    layer_gains = {
        str(layer): _weighted_gain(
            [row for row in confirmation_qkv if int(row["layer"]) == int(layer)]
        )
        for layer in protocol["endpoint_contract"]["confirmation_layers"]
    }
    control_q95 = {
        str(kind): float(
            np.quantile(
                [
                    float(row["aggregate_gain_bpw"])
                    for row in recomputed_control_aggregates
                    if row["evaluation_scope"] == "confirmation"
                    and row["source_kind"] == kind
                ],
                0.95,
                method="linear",
            )
        )
        for kind in protocol["control_contract"]["kinds"]
    }
    margins = {kind: qkv_gain - value for kind, value in control_q95.items()}
    recomputed_gate_checks = {
        "all_frozen_endpoints_complete": checks["all_28_endpoint_details_present"],
        "all_real_and_control_streams_roundtrip": checks[
            "all_real_streams_roundtrip"
        ]
        and checks["all_control_streams_roundtrip_and_provenance"],
        "no_source_fallback": checks["no_fallback"],
        "confirmation_all_projection_gain": all_projection_gain
        >= float(
            protocol["full_gate"][
                "minimum_confirmation_all_projection_aggregate_gain_bpw"
            ]
        ),
        "confirmation_qkv_gain": qkv_gain
        >= float(protocol["full_gate"]["minimum_confirmation_qkv_aggregate_gain_bpw"]),
        "positive_qkv_endpoint_fraction": positive_fraction
        >= float(
            protocol["full_gate"][
                "minimum_positive_qkv_confirmation_endpoint_fraction"
            ]
        ),
        "positive_each_qkv_projection_median": all(
            value > 0.0 for value in projection_medians.values()
        ),
        "positive_each_confirmation_layer_qkv_aggregate": all(
            value > 0.0 for value in layer_gains.values()
        ),
        "real_above_matched_marginal_iid_q95": margins["matched_marginal_iid"]
        >= float(
            protocol["full_gate"][
                "minimum_real_qkv_gain_above_each_control_q95_bpw"
            ]
        ),
        "real_above_per_row_shuffle_q95": margins["per_row_shuffle"]
        >= float(
            protocol["full_gate"][
                "minimum_real_qkv_gain_above_each_control_q95_bpw"
            ]
        ),
    }
    checks["published_gate_metrics_recomputed"] = (
        math.isclose(
            float(gate["confirmation_all_projection_gain_bpw"]),
            all_projection_gain,
            rel_tol=0.0,
            abs_tol=1e-15,
        )
        and math.isclose(
            float(gate["confirmation_qkv_gain_bpw"]),
            qkv_gain,
            rel_tol=0.0,
            abs_tol=1e-15,
        )
        and all(
            math.isclose(
                float(gate["confirmation_control_q95_gain_bpw"][kind]),
                value,
                rel_tol=0.0,
                abs_tol=1e-15,
            )
            for kind, value in control_q95.items()
        )
    )
    checks["published_gate_checks_recomputed"] = gate["checks"] == recomputed_gate_checks
    recomputed_pass = all(recomputed_gate_checks.values())
    checks["gate_failure_and_ecvq_closure_correct"] = (
        recomputed_pass is False
        and gate["pass"] is False
        and gate["conditional_ecvq_status"] == "closed_full_gate_failed"
        and [key for key, value in recomputed_gate_checks.items() if not value]
        == ["real_above_per_row_shuffle_q95"]
    )

    global_bytes = sum(int(row["benchmark"]["global_bytes"]) for row in details)
    adaptive_bytes = sum(int(row["benchmark"]["adaptive_bytes"]) for row in details)
    global_decode = sum(
        float(row["benchmark"]["global"]["median_decode_seconds"])
        for row in details
    )
    adaptive_decode = sum(
        float(row["benchmark"]["adaptive"]["median_decode_seconds"])
        for row in details
    )
    saved_bytes = global_bytes - adaptive_bytes
    extra_decode = adaptive_decode - global_decode
    break_even = saved_bytes / extra_decode
    checks["benchmark_summary_recomputed"] = (
        global_bytes == int(benchmark["global_total_bytes"])
        and adaptive_bytes == int(benchmark["adaptive_total_bytes"])
        and saved_bytes == int(benchmark["saved_bytes"])
        and math.isclose(
            global_decode,
            float(benchmark["global_sum_median_decode_seconds"]),
            rel_tol=0.0,
            abs_tol=1e-12,
        )
        and math.isclose(
            adaptive_decode,
            float(benchmark["adaptive_sum_median_decode_seconds"]),
            rel_tol=0.0,
            abs_tol=1e-12,
        )
        and math.isclose(
            break_even,
            float(benchmark["io_break_even_bandwidth_bytes_per_second"]),
            rel_tol=0.0,
            abs_tol=1e-9,
        )
        and benchmark["inference_compute_acceleration_claimed"] is False
    )
    sequential_rows = sequential_benchmark["rows"]
    sequential_global_decode = sum(
        float(row["global_median_decode_seconds"]) for row in sequential_rows
    )
    sequential_adaptive_decode = sum(
        float(row["adaptive_median_decode_seconds"]) for row in sequential_rows
    )
    sequential_extra_decode = (
        sequential_adaptive_decode - sequential_global_decode
    )
    sequential_saved_bytes = sum(int(row["saved_bytes"]) for row in sequential_rows)
    sequential_break_even = sequential_saved_bytes / sequential_extra_decode
    checks["sequential_decode_benchmark_recomputed"] = (
        len(sequential_rows) == int(sequential_benchmark["endpoint_count"]) == 12
        and len({str(row["endpoint"]) for row in sequential_rows}) == 12
        and all(float(row["extra_adaptive_decode_seconds"]) > 0.0 for row in sequential_rows)
        and sequential_saved_bytes == saved_bytes
        and sequential_saved_bytes == int(sequential_benchmark["saved_bytes"])
        and math.isclose(
            sequential_global_decode,
            float(sequential_benchmark["sum_global_median_decode_seconds"]),
            rel_tol=0.0,
            abs_tol=1e-12,
        )
        and math.isclose(
            sequential_adaptive_decode,
            float(sequential_benchmark["sum_adaptive_median_decode_seconds"]),
            rel_tol=0.0,
            abs_tol=1e-12,
        )
        and math.isclose(
            sequential_break_even,
            float(
                sequential_benchmark["io_break_even_bandwidth_bytes_per_second"]
            ),
            rel_tol=0.0,
            abs_tol=1e-9,
        )
        and sequential_benchmark["gate_metrics_changed"] is False
        and sequential_benchmark["practical_load_acceleration_supported"] is False
        and sequential_benchmark["inference_compute_acceleration_supported"] is False
        and all(
            len(str(row["orders"]).split("|"))
            == int(sequential_benchmark["repetitions"])
            and all(
                left != right
                for left, right in zip(
                    str(row["orders"]).split("|"),
                    str(row["orders"]).split("|")[1:],
                )
            )
            for row in sequential_rows
        )
    )
    checks["no_conditional_ecvq_artifact"] = not any(
        "ecvq" in path.name.lower() for path in result_dir.rglob("*")
    )
    checks["remote_endpoint_bundle_sha256"] = (
        _sha256(result_dir / "endpoint_result_jsons.tar.gz")
        == "40b7792bfa59d606d89dbc76a405b5f224bc14c982870335d843b1daaad86135"
    )

    verdict = "PASS" if all(checks.values()) else "FAIL"
    return {
        "audit_verdict": verdict,
        "checks": checks,
        "failed_checks": [key for key, value in checks.items() if not value],
        "recomputed": {
            "confirmation_all_projection_gain_bpw": all_projection_gain,
            "confirmation_qkv_gain_bpw": qkv_gain,
            "confirmation_positive_qkv_endpoint_fraction": positive_fraction,
            "confirmation_projection_median_gain_bpw": projection_medians,
            "confirmation_layer_qkv_gain_bpw": layer_gains,
            "confirmation_control_q95_gain_bpw": control_q95,
            "real_minus_control_q95_bpw": margins,
            "gate_checks": recomputed_gate_checks,
            "gate_pass": recomputed_pass,
            "global_total_bytes": global_bytes,
            "adaptive_total_bytes": adaptive_bytes,
            "saved_bytes": saved_bytes,
            "storage_reduction_fraction": saved_bytes / global_bytes,
            "global_sum_median_decode_seconds": global_decode,
            "adaptive_sum_median_decode_seconds": adaptive_decode,
            "extra_adaptive_decode_seconds": extra_decode,
            "io_break_even_bandwidth_bytes_per_second": break_even,
            "sequential_global_sum_median_decode_seconds": sequential_global_decode,
            "sequential_adaptive_sum_median_decode_seconds": sequential_adaptive_decode,
            "sequential_extra_adaptive_decode_seconds": sequential_extra_decode,
            "sequential_io_break_even_bandwidth_bytes_per_second": sequential_break_even,
            "sequential_adaptive_slower_endpoint_count": sum(
                float(row["extra_adaptive_decode_seconds"]) > 0.0
                for row in sequential_rows
            ),
            "practical_load_acceleration_supported_by_current_python_decoder": False,
            "inference_compute_acceleration_supported": False,
        },
        "interpretation": {
            "coding_effect": "positive for every full q/k/v endpoint",
            "attribution": "under the frozen codebooks and current rate metric, row composition is sufficient to retain almost all measured gain; this is not a general distortion or task-quality claim",
            "conditional_ecvq": "not run because the frozen full gate failed",
            "runtime": "storage is smaller, but the isolated sequential benchmark finds every adaptive endpoint slower and a 0.347 MB/s I/O break-even",
        },
        "audit_scope": {
            "type": "local metadata and aggregate recomputation",
            "verified_here": "protocol digest, endpoint/control cardinality, serialized accounting, gate equations, aggregate rates, and benchmark arithmetic",
            "not_verified_here": "checkpoint tensors and remote CTXPQ payloads are not present in this compact local bundle, so their serialized round-trip and provenance booleans are trusted by this script",
        },
    }


def _markdown(report: Mapping[str, object]) -> str:
    recomputed = report["recomputed"]
    lines = [
        "# Attention-Adaptive Full-Matrix Audit",
        "",
        f"**Audit verdict: {report['audit_verdict']}**",
        "",
        "## Checks",
        "",
    ]
    for key, value in report["checks"].items():
        lines.append(f"- `{key}`: **{'PASS' if value else 'FAIL'}**")
    lines.extend(
        [
            "",
            "## Recomputed Decision",
            "",
            f"- Confirmation q/k/v gain: `{recomputed['confirmation_qkv_gain_bpw']:.9f} bpw`",
            f"- Confirmation all-projection gain: `{recomputed['confirmation_all_projection_gain_bpw']:.9f} bpw`",
            f"- Matched-marginal q95 margin: `{recomputed['real_minus_control_q95_bpw']['matched_marginal_iid']:.9f} bpw`",
            f"- Per-row-shuffle q95 margin: `{recomputed['real_minus_control_q95_bpw']['per_row_shuffle']:.9f} bpw`",
            f"- Frozen full gate: **{'PASS' if recomputed['gate_pass'] else 'FAIL'}**",
            "- Conditional ECVQ was correctly not run.",
            "",
            "## Runtime Boundary",
            "",
            f"- Complete bytes saved: `{recomputed['saved_bytes']}` (`{100.0 * recomputed['storage_reduction_fraction']:.3f}%`)",
            f"- Sequential global decode medians: `{recomputed['sequential_global_sum_median_decode_seconds']:.6f} s`",
            f"- Sequential adaptive decode medians: `{recomputed['sequential_adaptive_sum_median_decode_seconds']:.6f} s`",
            f"- Sequential adaptive overhead: `{recomputed['sequential_extra_adaptive_decode_seconds']:.6f} s`",
            f"- Sequential I/O break-even: `{recomputed['sequential_io_break_even_bandwidth_bytes_per_second'] / 1e6:.6f} MB/s`",
            f"- Adaptive-slower endpoints: `{recomputed['sequential_adaptive_slower_endpoint_count']}/12`",
            "- No inference-compute acceleration is supported by this experiment.",
            "",
            "The matched-marginal control is an empirical-count-conditional iid null implemented as a uniform permutation of all trits. The per-row shuffle preserves every row histogram. Under the frozen codebooks and current rate metric, its near-real gain shows that row composition alone is sufficient to retain almost all of the observed contextual-rate benefit; this is not a general statement about distortion or task quality.",
            "",
            "## Audit Scope",
            "",
            f"- Type: `{report['audit_scope']['type']}`",
            f"- Verified here: {report['audit_scope']['verified_here']}.",
            f"- Limitation: {report['audit_scope']['not_verified_here']}.",
        ]
    )
    return "\n".join(lines) + "\n"


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--result-dir", type=Path, required=True)
    parser.add_argument(
        "--protocol", type=Path, default=Path("configs/attention_adaptive_full_v1.json")
    )
    return parser


def main(argv: Sequence[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    report = audit(result_dir=args.result_dir, protocol_path=args.protocol)
    json_path = args.result_dir / "local_audit.json"
    markdown_path = args.result_dir / "LOCAL_AUDIT.md"
    if json_path.exists() or markdown_path.exists():
        raise FileExistsError("audit outputs already exist")
    json_path.write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    markdown_path.write_text(_markdown(report), encoding="utf-8")
    print(json.dumps(report, indent=2, sort_keys=True))
    return 0 if report["audit_verdict"] == "PASS" else 2


if __name__ == "__main__":
    raise SystemExit(main())
