from __future__ import annotations

import csv
import json
import sys
import tempfile
import unittest
from pathlib import Path

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import entropy_task_pq
import audit_entropy_task_pq_results as result_audit
import run_entropy_task_pq as runner


class RunEntropyTaskPqTests(unittest.TestCase):
    @staticmethod
    def _signal_metadata() -> dict[str, object]:
        return {
            "signal_type": "calibration_lm_loss_gradient_fisher_diag",
            "projection": "q_proj",
            "layer_index": 0,
            "activation_samples": 12,
            "gradient_samples": 4,
            "importance_activation_samples": 4,
            "selection_activation_samples": 4,
            "heldout_activation_samples": 4,
            "importance_sequence_count": 1,
            "selection_sequence_count": 1,
            "calibration_sequences": 3,
            "row_importance_scope": "calibration_only",
            "importance_loss_scope": "selected_calibration_positions",
            "sequence_disjoint_calibration": True,
            "sequence_disjoint_calibration_selection_heldout": True,
            "activation_split": {
                "calibration": [0, 4],
                "selection": [4, 8],
                "heldout": [8, 12],
            },
            "sequence_split": {
                "calibration": [0, 1],
                "selection": [1, 2],
                "heldout": [2, 3],
            },
        }

    def test_small_end_to_end_run_keeps_final_test_out_of_candidates(self) -> None:
        rng = np.random.default_rng(17)
        weights = rng.integers(-1, 2, size=(5, 8), dtype=np.int8)
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            weight_dir = root / "weights"
            signal_dir = root / "signals"
            output_dir = root / "output"
            weight_dir.mkdir()
            signal_dir.mkdir()
            (root / "scripts").mkdir()
            (root / "results").mkdir()
            np.savez_compressed(
                weight_dir / "layer0_q_proj_rows5_test.npz",
                weights=weights,
                row_indices=np.arange(weights.shape[0], dtype=np.int32),
                metadata_json=np.asarray(
                    json.dumps(
                        {
                            "projection": "q_proj",
                            "layer_index": 0,
                            "source_shape": list(weights.shape),
                            "row_selection": "full_tensor",
                        }
                    )
                ),
            )
            np.savez_compressed(
                signal_dir / "layer0_q_proj_task_signals.npz",
                activations=rng.normal(size=(12, 8)).astype(np.float32),
                row_importance=np.linspace(1.0, 2.0, 5, dtype=np.float32),
                metadata_json=np.asarray(json.dumps(self._signal_metadata())),
            )
            lossless = root / "lossless.csv"
            source_sha = runner.vq_attribution.matrix_sha256_16(weights)
            with lossless.open("w", newline="", encoding="utf-8") as handle:
                writer = csv.DictWriter(
                    handle,
                    fieldnames=(
                        "projection",
                        "source_kind",
                        "status",
                        "exact_roundtrip",
                        "codec",
                        "probability_model",
                        "entropy_engine",
                        "rows",
                        "cols",
                        "weight_count",
                        "source_sha256_16",
                        "source_sha256",
                        "header_bits",
                        "checksum_bits",
                        "probability_model_bits",
                        "framing_bits",
                        "payload_bits",
                        "padding_bits",
                        "total_bits",
                        "total_bytes",
                        "total_bpw",
                    ),
                )
                writer.writeheader()
                common = {
                    "projection": "q_proj",
                    "source_kind": "real",
                    "status": "PASS",
                    "exact_roundtrip": True,
                    "rows": 5,
                    "cols": 8,
                    "weight_count": 40,
                    "source_sha256_16": source_sha,
                    "source_sha256": runner.vq_attribution.matrix_digest(
                        weights
                    ).hex(),
                    "header_bits": 8,
                    "checksum_bits": 8,
                    "probability_model_bits": 8,
                    "framing_bits": 8,
                    "padding_bits": 0,
                }
                writer.writerow(
                    {
                        **common,
                        "codec": "base3_raw",
                        "probability_model": "fixed radix 3",
                        "entropy_engine": "radix packing",
                        "payload_bits": 32,
                        "total_bits": 64,
                        "total_bytes": 8,
                        "total_bpw": 1.6,
                    }
                )
                writer.writerow(
                    {
                        **common,
                        "codec": "per_row_enumerative",
                        "probability_model": "row type class",
                        "entropy_engine": "enumerative",
                        "payload_bits": 24,
                        "total_bits": 56,
                        "total_bytes": 7,
                        "total_bpw": 1.4,
                    }
                )
            exit_code = runner.main(
                [
                    "--repo-root",
                    str(root),
                    "--weight-dir",
                    str(weight_dir),
                    "--signal-dir",
                    str(signal_dir),
                    "--lossless-results",
                    str(lossless),
                    "--output-dir",
                    str(output_dir),
                    "--projections",
                    "q_proj",
                    "--max-rows",
                    "0",
                    "--vector-dim",
                    "4",
                    "--subvector-dim",
                    "2",
                    "--codebook-sizes",
                    "2",
                    "--lambda-ratios",
                    "0",
                    "0.1",
                    "--correction-counts",
                    "0",
                    "1",
                    "2",
                    "--rate-targets",
                    "100",
                    "--nmse-targets",
                    "1",
                    "--calibration-samples",
                    "4",
                    "--selection-samples",
                    "4",
                    "--final-test-samples",
                    "4",
                    "--restarts",
                    "1",
                    "--max-iterations",
                    "3",
                    "--max-train-blocks",
                    "0",
                    "--chunk-size",
                    "64",
                ]
            )
            self.assertEqual(exit_code, 0)
            with (output_dir / "candidate_results.csv").open(
                newline="", encoding="utf-8"
            ) as handle:
                candidates = list(csv.DictReader(handle))
            with (output_dir / "selected_results.csv").open(
                newline="", encoding="utf-8"
            ) as handle:
                selected = list(csv.DictReader(handle))
            self.assertGreaterEqual(len(candidates), 2)
            self.assertFalse(
                any(key.startswith("final_test_") for key in candidates[0])
            )
            selected_pass = [
                row
                for row in selected
                if row["selection_status"] == "SELECTED_ON_SELECTION_SPLIT"
            ]
            self.assertTrue(selected_pass)
            self.assertTrue(
                all(row["final_test_evaluated_after_selection"] == "True" for row in selected_pass)
            )
            streams = list((output_dir / "streams").rglob("*.etpq"))
            self.assertEqual(len(streams), len(candidates))
            for path in streams:
                entropy_task_pq.decode_entropy_pq_stream(path.read_bytes())
            self.assertTrue((output_dir / "pareto_results.csv").exists())
            with (output_dir / "lossless_baselines.csv").open(
                newline="", encoding="utf-8"
            ) as handle:
                lossless_rows = list(csv.DictReader(handle))
            self.assertEqual(len(lossless_rows), 2)
            self.assertEqual(lossless_rows[0]["same_source_verified"], "True")
            self.assertEqual(lossless_rows[0]["codec"], "per_row_enumerative")
            with (output_dir / "unified_rate_distortion.csv").open(
                newline="", encoding="utf-8"
            ) as handle:
                unified = list(csv.DictReader(handle))
            exact_rows = [row for row in unified if row["point_kind"] == "exact_lossless"]
            lossy_rows = [
                row
                for row in unified
                if row["point_kind"] == "lossy_entropy_task_pq"
            ]
            self.assertEqual(len(exact_rows), 2)
            self.assertEqual(len(lossy_rows), len(candidates))
            self.assertTrue(
                all(float(row[runner.PRIMARY_DISTORTION]) == 0.0 for row in exact_rows)
            )
            self.assertTrue((output_dir / "protocol.json").exists())
            protocol = json.loads((output_dir / "protocol.json").read_text())
            self.assertIsNone(protocol["max_rows"])
            self.assertEqual(protocol["row_scope"], "full_projection")
            self.assertIn("full-projection", protocol["claim_limit"])
            self.assertTrue((output_dir / "ENTROPY_TASK_PQ_REPORT.md").exists())
            audit = result_audit.audit(output_dir)
            self.assertEqual(audit["status"], "PASS")
            self.assertEqual(audit["stream_count"], len(candidates))
            self.assertTrue((output_dir / "audit_summary.json").exists())
            self.assertTrue(
                (output_dir / "ENTROPY_TASK_PQ_RESULT_AUDIT.md").exists()
            )

    def test_lossless_baseline_must_match_source_digest(self) -> None:
        weights = np.zeros((2, 4), dtype=np.int8)
        row = {
            "codec": "base3_raw",
            "rows": "2",
            "cols": "4",
            "weight_count": "8",
            "source_sha256_16": "0" * 16,
            "source_sha256": "0" * 64,
            "total_bits": "16",
            "total_bytes": "2",
            "total_bpw": "2.0",
        }
        with self.assertRaisesRegex(ValueError, "source digest mismatch"):
            runner._validate_lossless_source([row], weights, "q_proj")


if __name__ == "__main__":
    unittest.main()
