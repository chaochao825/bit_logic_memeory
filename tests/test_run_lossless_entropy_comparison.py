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

import run_lossless_entropy_comparison as experiment


class LosslessEntropyExperimentTests(unittest.TestCase):
    def test_small_experiment_writes_complete_roundtrip_tables(self) -> None:
        rng = np.random.default_rng(7)
        weights = rng.choice(
            np.asarray([-1, 0, 1], dtype=np.int8),
            size=(5, 24),
            p=(0.25, 0.5, 0.25),
        )
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            weight_dir = root / "weights"
            output_dir = root / "results"
            weight_dir.mkdir()
            metadata = {
                "projection": "q_proj",
                "layer_index": 0,
                "source_shape": list(weights.shape),
                "row_selection": "full_tensor",
            }
            np.savez_compressed(
                weight_dir / "layer0_q_proj_rows5_test.npz",
                weights=weights,
                row_indices=np.arange(weights.shape[0], dtype=np.int32),
                metadata_json=np.asarray(json.dumps(metadata)),
            )
            exit_code = experiment.main(
                [
                    "--repo-root",
                    str(root),
                    "--weight-dir",
                    str(weight_dir),
                    "--output-dir",
                    str(output_dir),
                    "--projections",
                    "q_proj",
                    "--source-kinds",
                    "real",
                    "per_row_shuffle",
                    "--null-seed-count",
                    "2",
                    "--max-rows",
                    "0",
                    "--codecs",
                    "base3_zlib",
                    "per_row_arithmetic",
                    "per_row_enumerative",
                    "per_row_rans",
                    "zero_sign_arithmetic_o1",
                    "--save-streams",
                    "real",
                ]
            )
            self.assertEqual(exit_code, 0)
            with (output_dir / "lossless_codec_results.csv").open(
                newline="", encoding="utf-8"
            ) as handle:
                rows = list(csv.DictReader(handle))
            self.assertEqual(len(rows), 15)
            self.assertTrue(all(row["status"] == "PASS" for row in rows))
            self.assertTrue(all(row["exact_roundtrip"] == "True" for row in rows))
            real_streams = list((output_dir / "streams").rglob("*.blmec"))
            self.assertEqual(len(real_streams), 5)
            self.assertTrue((output_dir / "source_model_bounds.csv").exists())
            self.assertTrue((output_dir / "source_control_audit.csv").exists())
            self.assertTrue((output_dir / "LOSSLESS_ENTROPY_CODEC_REPORT.md").exists())
            protocol = json.loads((output_dir / "protocol.json").read_text())
            self.assertIsNone(protocol["max_rows"])
            self.assertEqual(protocol["row_scope"], "full_projection")
            self.assertEqual(
                protocol["artifact_provenance"][0]["shape"], list(weights.shape)
            )

    def test_focused_codec_subset_does_not_require_zlib(self) -> None:
        weights = np.asarray([[1, 0, -1, 0], [0, 1, 0, -1]], dtype=np.int8)
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            weight_dir = root / "weights"
            output_dir = root / "results"
            weight_dir.mkdir()
            np.savez_compressed(
                weight_dir / "layer0_q_proj_rows2_test.npz",
                weights=weights,
                row_indices=np.arange(2, dtype=np.int32),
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
            exit_code = experiment.main(
                [
                    "--repo-root",
                    str(root),
                    "--weight-dir",
                    str(weight_dir),
                    "--output-dir",
                    str(output_dir),
                    "--projections",
                    "q_proj",
                    "--source-kinds",
                    "real",
                    "--max-rows",
                    "0",
                    "--codecs",
                    "base3_raw",
                    "per_row_enumerative",
                    "--save-streams",
                    "none",
                ]
            )
            self.assertEqual(exit_code, 0)
            report = (output_dir / "LOSSLESS_ENTROPY_CODEC_REPORT.md").read_text()
            self.assertIn("Best base3+generic", report)
            self.assertIn("`base3_raw`", report)
            self.assertNotIn("+nan", report)
            self.assertIn("real weights only", report)
            self.assertNotIn("for all null sources", report)


if __name__ == "__main__":
    unittest.main()
