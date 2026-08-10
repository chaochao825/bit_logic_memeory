from __future__ import annotations

import argparse
import copy
import csv
import math
import sys
import tempfile
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
SCRIPTS = ROOT / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import build_sfct_frontier as sfct  # noqa: E402


def _source_function_fixture() -> tuple[object, ...]:
    manifest = []
    lossless = []
    etpq = {}
    provenance = []
    candidates = {}
    source_verification = {}
    ppl = []
    datasets = {"dataset_a": {}, "dataset_b": {}}
    gates = {"q_proj": "FAIL", "k_proj": "FAIL", "v_proj": "PASS"}
    relative = {"q_proj": 2.0, "k_proj": 2.0, "v_proj": 0.5}
    for index, projection in enumerate(sfct.PROJECTIONS):
        raw_hash = f"rawhash{index}"
        source_hash = f"sourcehash{index}"
        candidate_id = f"candidate{index}"
        stream_hash = f"stream{index}"
        reconstruction_hash = f"reconstruction{index}"
        manifest.append(
            {
                "projection": projection,
                "source_kind": "real_model",
                "region_shape": "2x3",
                "count_neg": "1",
                "count_zero": "3",
                "count_pos": "2",
                "zero_ratio": "0.5",
                "tensor_sha256_16": raw_hash,
                "fallback_used": "False",
            }
        )
        provenance.append(
            {
                "projection": projection,
                "weight_artifact": f"external://{projection}.npz",
                "shape": [2, 3],
                "row_scope": "full_projection",
                "weight_sha256_16": raw_hash,
                "weight_sha256": source_hash,
            }
        )
        for codec, bpw in (
            ("per_row_enumerative", "1.25"),
            ("row_cluster_rans_k16", "1.30"),
        ):
            lossless.append(
                {
                    "projection": projection,
                    "source_kind": "real",
                    "status": "PASS",
                    "codec": codec,
                    "weight_count": "6",
                    "total_bpw": bpw,
                    "source_sha256": source_hash,
                    "stream_sha256": f"{codec}_{projection}",
                }
            )
        etpq[projection] = {
            "candidate_id": candidate_id,
            "weight_count": "6",
            "correction_count": "0",
            "source_sha256": source_hash,
            "reconstruction_sha256": reconstruction_hash,
            "stream_sha256": stream_hash,
            "total_bits": "6",
            "total_bytes": "1",
            "total_bpw": "1.0",
            "decoder_exact_reconstruction": "True",
        }
        candidates[projection] = {
            "candidate_id": candidate_id,
            "correction_count": 0,
            "source_sha256": source_hash,
            "reconstruction_sha256": reconstruction_hash,
            "stream_sha256": stream_hash,
            "total_bits": 6,
            "total_bytes": 1,
            "total_bpw": 1.0,
        }
        source_verification[projection] = {
            "source_sha256": source_hash,
            "verified": True,
        }
    scenarios = [
        {"name": "q_only", "projections": ["q_proj"], "max_relative_ppl_increase_pct": 1.0},
        {"name": "k_only", "projections": ["k_proj"], "max_relative_ppl_increase_pct": 1.0},
        {"name": "v_only", "projections": ["v_proj"], "max_relative_ppl_increase_pct": 1.0},
        {
            "name": "qkv_joint",
            "projections": list(sfct.PROJECTIONS),
            "max_relative_ppl_increase_pct": 3.0,
        },
    ]
    for dataset in datasets:
        ppl.append(
            {
                "scenario": "baseline",
                "dataset": dataset,
                "projections": "",
                "candidate_ids": "",
                "complete_bits": "",
                "complete_bpw": "",
                "relative_ppl_increase_pct": "0.0",
                "quality_gate_max_relative_increase_pct": "0.0",
                "quality_gate_status": "PASS",
                "eval_sequences": "2",
                "sequence_length": "16",
            }
        )
        for projection in sfct.PROJECTIONS:
            scenario = sfct.PROJECTION_SCENARIOS[projection]
            ppl.append(
                {
                    "scenario": scenario,
                    "dataset": dataset,
                    "projections": projection,
                    "candidate_ids": candidates[projection]["candidate_id"],
                    "complete_bits": "6",
                    "complete_bpw": "1.0",
                    "relative_ppl_increase_pct": str(relative[projection]),
                    "quality_gate_max_relative_increase_pct": "1.0",
                    "quality_gate_status": gates[projection],
                    "eval_sequences": "2",
                    "sequence_length": "16",
                }
            )
        ppl.append(
            {
                "scenario": "qkv_joint",
                "dataset": dataset,
                "projections": "|".join(sfct.PROJECTIONS),
                "candidate_ids": "|".join(
                    candidates[projection]["candidate_id"]
                    for projection in sfct.PROJECTIONS
                ),
                "complete_bits": "18",
                "complete_bpw": "1.0",
                "relative_ppl_increase_pct": "4.0",
                "quality_gate_max_relative_increase_pct": "3.0",
                "quality_gate_status": "FAIL",
                "eval_sequences": "2",
                "sequence_length": "16",
            }
        )
    manifest_metadata = {
        "tensor_count": 3,
        "failures": [],
        "fallback_used": False,
        "row_limit": 0,
    }
    lossless_protocol = {
        "layer_index": 0,
        "projections": list(sfct.PROJECTIONS),
        "source_kinds": ["real"],
        "row_scope": "full_projection",
        "max_rows": None,
        "artifact_provenance": provenance,
    }
    ppl_metadata = {
        "datasets": datasets,
        "scenarios": scenarios,
        "candidates": candidates,
        "source_verification": source_verification,
        "layer_index": 0,
        "technical_integrity_gate": "PASS",
        "selection_policy": "frozen_before_full_model_evaluation",
        "eval_sequences": 2,
        "sequence_length": 16,
    }
    return (
        manifest,
        manifest_metadata,
        lossless,
        lossless_protocol,
        etpq,
        ppl,
        ppl_metadata,
    )


def _hardware_fixture() -> tuple[object, ...]:
    synthesis = []
    manifest = []
    equivalence = []
    common = {
        "model_id": "BitNet-b1.58-2B-4T-bf16",
        "layer_index": "0",
        "projection": "q_proj",
        "crop_id": "crop0",
        "case_id": "case0",
        "tile_m": "8",
        "shape_m": "16",
        "shape_n": "64",
        "x_width": "8",
        "acc_width": "32",
        "weight_sha256_16": "weight0",
    }
    for method in sfct.HARDWARE_METHODS:
        row = {
            **common,
            "method": method,
            "top_module": f"top_{method}",
            "rtl_file": f"rtl/{method}.sv",
            "eda_profile": "169",
            "clock_period_ns": "5.0",
            "clock_uncertainty_ns": "0.0",
            "input_delay_ratio": "0.0",
            "output_delay_ratio": "0.0",
            "area_constraint_mode": "none",
            "compile_mode": "compile_ultra",
            "compile_effort": "default",
            "clock_model": "virtual",
            "wrapper_returncode": "0",
            "dc_returncode": "0",
            "dc_error_markers": "0",
            "constraint_violations": "0",
            "timing_violations": "0",
            "error_line_count": "0",
            "black_box_count": "0",
            "nets_with_violations": "0",
            "unexpected_warning_ids": "",
            "failure_reason": "",
            "synth_status": "PASS",
            "eda_run_id": f"run_{method}",
            "total_cell_area": "100.0",
            "leaf_cell_count": "50",
            "critical_path_ns": "1.0",
            "total_power_mw": "2.0",
            "area_reduction_pct_vs_direct": "0.0",
            "delay_reduction_pct_vs_direct": "0.0",
            "power_reduction_pct_vs_direct": "0.0",
        }
        synthesis.append(row)
        manifest.append(
            {
                **common,
                "method": method,
                "top_module": row["top_module"],
                "rtl_file": row["rtl_file"],
            }
        )
        if method != "direct":
            equivalence.append(
                {
                    **common,
                    "method": method,
                    "pass": "True",
                    "weight_reconstruction_pass": "True",
                    "matvec_pass": "True",
                }
            )
    validation = [
        {
            **common,
            "status": "PASS",
            "stage": "synthesizable_subset",
        }
    ]
    hashes = {f"rtl/{method}.sv": f"hash_{method}" for method in sfct.HARDWARE_METHODS}
    metadata = {"all_equivalence_pass": True, "tool_failures": []}
    return synthesis, manifest, equivalence, validation, hashes, metadata


class BuildSfctFrontierTests(unittest.TestCase):
    def test_entropy_and_dual_rail_zero_ratio(self) -> None:
        self.assertAlmostEqual(sfct.ternary_entropy_bpw(1, 1, 1), math.log2(3.0))
        self.assertEqual(sfct.ternary_entropy_bpw(0, 3, 0), 0.0)
        self.assertEqual(sfct.dual_rail_zero_bit_ratio(3, 6), 0.75)

    def test_generic_threshold_crosses_cumulative_description_target(self) -> None:
        rows = 4
        cols = 8
        threshold = sfct.generic_ternary_slp_threshold(rows, cols)
        target = rows * cols * math.log2(3.0)
        self.assertGreaterEqual(
            sfct.circuit_description_bits(threshold, cols, rows), target
        )
        self.assertLess(
            sfct.circuit_description_bits(threshold - 1, cols, rows), target
        )

    def test_frontier_reconciles_frozen_identity_and_quality(self) -> None:
        fixture = _source_function_fixture()
        rows = sfct.build_frontier_rows(*fixture)
        self.assertEqual(len(rows), 4)
        v_row = next(row for row in rows if row["projection"] == "v_proj")
        self.assertEqual(v_row["etpq_quality_gate"], "PASS")
        self.assertEqual(v_row["hardwire_runtime_weight_bpw"], "not_applicable")
        self.assertFalse(
            v_row["description_count_crossing_is_instance_lower_bound"]
        )
        aggregate = next(
            row for row in rows if row["projection"] == "qkv_aggregate"
        )
        self.assertEqual(aggregate["etpq_quality_gate"], "FAIL")
        self.assertAlmostEqual(aggregate["exact_enumerative_bpw"], 1.25)

    def test_frontier_rejects_source_hash_drift(self) -> None:
        fixture = list(_source_function_fixture())
        fixture[4] = copy.deepcopy(fixture[4])
        fixture[4]["v_proj"]["source_sha256"] = "wrong"
        with self.assertRaisesRegex(ValueError, "ETPQ identity mismatch"):
            sfct.build_frontier_rows(*fixture)

    def test_frontier_rejects_candidate_or_dataset_drift(self) -> None:
        fixture = list(_source_function_fixture())
        fixture[5] = copy.deepcopy(fixture[5])
        fixture[5][2]["candidate_ids"] = "wrong"
        with self.assertRaisesRegex(ValueError, "candidate identity mismatch"):
            sfct.build_frontier_rows(*fixture)
        fixture = list(_source_function_fixture())
        fixture[5] = fixture[5][:-1]
        with self.assertRaisesRegex(ValueError, "PPL scenario/dataset mismatch"):
            sfct.build_frontier_rows(*fixture)

    def test_frontier_rejects_duplicate_codec_or_wrong_scope(self) -> None:
        fixture = list(_source_function_fixture())
        fixture[2] = [*fixture[2], copy.deepcopy(fixture[2][0])]
        with self.assertRaisesRegex(ValueError, "expected one exact codec row"):
            sfct.build_frontier_rows(*fixture)
        fixture = list(_source_function_fixture())
        fixture[3] = copy.deepcopy(fixture[3])
        fixture[3]["row_scope"] = "crop"
        with self.assertRaisesRegex(ValueError, "lossless protocol scope mismatch"):
            sfct.build_frontier_rows(*fixture)

    def test_hardware_cases_require_pairing_equivalence_and_dc_health(self) -> None:
        fixture = _hardware_fixture()
        rows = sfct.build_hardware_case_rows(*fixture)
        self.assertEqual(len(rows), 3)
        self.assertTrue(all(row["source_matched_to_3b_frontier"] is False for row in rows))
        broken = list(_hardware_fixture())
        broken[0] = copy.deepcopy(broken[0])
        broken[0][1]["dc_returncode"] = "1"
        with self.assertRaisesRegex(ValueError, "DC health failure"):
            sfct.build_hardware_case_rows(*broken)

    def test_real_artifacts_reproduce_golden_aggregate(self) -> None:
        with tempfile.TemporaryDirectory() as temporary:
            args = argparse.Namespace(
                repo_root=ROOT,
                weight_manifest=Path("results/mainline_full_projection_v1/remote_snapshot_v3/results/full_weight_manifest.csv"),
                weight_manifest_metadata=Path("results/mainline_full_projection_v1/remote_snapshot_v3/results/full_weight_manifest.metadata.json"),
                lossless_results=Path("results/mainline_full_projection_v1/remote_snapshot_v3/lossless/full_qkv/lossless_codec_results.csv"),
                lossless_protocol=Path("results/mainline_full_projection_v1/remote_snapshot_v3/lossless/full_qkv/protocol.json"),
                etpq_dir=Path("results/mainline_full_projection_v1/remote_snapshot_v3/etpq"),
                ppl_results=Path("results/mainline_full_projection_v1/remote_snapshot_v3/results/etpq_full_projection_ppl.csv"),
                ppl_metadata=Path("results/mainline_full_projection_v1/remote_snapshot_v3/results/etpq_full_projection_ppl.metadata.json"),
                synthesis_comparison=Path("results/synthesis_comparison.csv"),
                rtl_manifest=Path("results/rtl_design_manifest.csv"),
                rtl_equivalence=Path("results/rtl_equivalence.csv"),
                rtl_validation=Path("results/rtl_generation_validation.csv"),
                rtl_generation_metadata=Path("results/rtl_generation_metadata.json"),
                output_dir=Path(temporary) / "audit",
            )
            output = sfct.run(args)
            with (output / "source_function_frontier.csv").open(
                newline="", encoding="utf-8"
            ) as handle:
                rows = list(csv.DictReader(handle))
            aggregate = next(
                row for row in rows if row["projection"] == "qkv_aggregate"
            )
            self.assertAlmostEqual(float(aggregate["exact_enumerative_bpw"]), 1.2639640625)
            self.assertAlmostEqual(
                float(aggregate["exact_row_cluster_rans_bpw"]),
                1.2800731770833333,
            )
            with (output / "circuit_case_evidence.csv").open(
                newline="", encoding="utf-8"
            ) as handle:
                self.assertEqual(len(list(csv.DictReader(handle))), 54)


if __name__ == "__main__":
    unittest.main()
