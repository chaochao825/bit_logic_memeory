from __future__ import annotations

import argparse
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

import run_vq_information_attribution as runner


class RunVqInformationAttributionTest(unittest.TestCase):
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

    @staticmethod
    def _write_signal(path: Path, metadata: dict[str, object]) -> None:
        np.savez_compressed(
            path,
            activations=np.arange(72, dtype=np.float32).reshape(12, 6),
            row_importance=np.arange(1, 6, dtype=np.float32),
            metadata_json=np.asarray(json.dumps(metadata)),
        )

    def test_load_signal_enforces_calibration_only_provenance(self) -> None:
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp) / "signal.npz"
            self._write_signal(path, self._signal_metadata())
            calibration, selection, heldout, importance, metadata = runner.load_signal(
                path,
                expected_projection="q_proj",
                expected_layer_index=0,
                expected_cols=6,
                row_indices=np.asarray([0, 2, 4]),
                calibration_samples=4,
                selection_samples=4,
                final_test_samples=4,
            )
            self.assertEqual(calibration.shape, (4, 6))
            self.assertEqual(selection.shape, (4, 6))
            self.assertEqual(heldout.shape, (4, 6))
            self.assertEqual(importance.shape, (3,))
            self.assertIn("activation_sha256_16", metadata)
            self.assertIn("row_importance_sha256_16", metadata)

    def test_load_signal_rejects_untrusted_split_metadata(self) -> None:
        mutations = {
            "row_importance_scope": "full_dataset",
            "sequence_disjoint_calibration_selection_heldout": False,
            "projection": "k_proj",
            "activation_split": {
                "calibration": [0, 5],
                "selection": [5, 8],
                "heldout": [8, 12],
            },
        }
        with tempfile.TemporaryDirectory() as temp:
            for key, value in mutations.items():
                with self.subTest(key=key):
                    metadata = self._signal_metadata()
                    metadata[key] = value
                    path = Path(temp) / f"{key}.npz"
                    self._write_signal(path, metadata)
                    with self.assertRaises(ValueError):
                        runner.load_signal(
                            path,
                            expected_projection="q_proj",
                            expected_layer_index=0,
                            expected_cols=6,
                            row_indices=np.asarray([0, 2, 4]),
                            calibration_samples=4,
                            selection_samples=4,
                            final_test_samples=4,
                        )

    @staticmethod
    def _summary_rows(null_seed_count: int) -> list[dict[str, object]]:
        common = {
            "projection": "q_proj",
            "method": "pq",
            "selection_track": "weight_mse",
            "target_bpw": 1.0,
            "selection_status": "SELECTED_ON_SELECTION_SPLIT",
        }
        rows = [
            {
                **common,
                "source_kind": "real",
                "source_seed": 0,
                "final_test_weight_mse": 0.0,
            }
        ]
        for index in range(null_seed_count):
            for source_kind in runner.vq_attribution.SOURCE_KINDS[1:]:
                rows.append(
                    {
                        **common,
                        "source_kind": source_kind,
                        "source_seed": index + 1,
                        "final_test_weight_mse": 1.0 + 0.01 * index,
                    }
                )
        return rows

    def test_four_seed_z_flag_is_not_a_formal_expansion_gate(self) -> None:
        summaries = runner.summarize_attribution(self._summary_rows(4))
        self.assertTrue(all(row["exploratory_z_le_minus_2"] for row in summaries))
        self.assertFalse(any(row["formal_expansion_gate"] for row in summaries))

    def test_eight_seed_z_flag_can_fire_formal_expansion_gate(self) -> None:
        summaries = runner.summarize_attribution(self._summary_rows(8))
        self.assertTrue(all(row["formal_expansion_gate"] for row in summaries))

    def test_source_case_keeps_final_test_out_of_candidate_table(self) -> None:
        rng = np.random.default_rng(7)
        weights = rng.integers(-1, 2, size=(6, 12), dtype=np.int8)
        calibration = rng.normal(size=(8, 12))
        selection = rng.normal(size=(5, 12))
        final_test = rng.normal(size=(5, 12))
        importance = np.linspace(0.5, 1.5, weights.shape[0])
        args = argparse.Namespace(
            vector_dim=4,
            pq_subvector_dim=2,
            methods=["scalar", "vq", "pq", "task_pq"],
            vq_codebook_sizes=[2],
            pq_codebook_sizes=[2],
            rate_targets=[100.0],
            null_seed_base=101,
            max_iterations=3,
            max_train_blocks=0,
            chunk_size=64,
            restarts=1,
        )
        with tempfile.TemporaryDirectory() as temp:
            candidates, matched, exact, audit = runner.run_source_case(
                projection="q_proj",
                projection_index=0,
                reference=weights,
                source_kind="per_row_shuffle",
                source_seed=101,
                calibration=calibration,
                selection=selection,
                final_test=final_test,
                row_importance=importance,
                output_dir=Path(temp),
                args=args,
            )
            self.assertTrue(candidates)
            self.assertTrue(matched)
            self.assertTrue(exact)
            self.assertTrue(audit["invariant_pass"])
            self.assertFalse(any("final_test_output_nmse" in row for row in candidates))
            selected = [
                row
                for row in matched
                if row["selection_status"] == "SELECTED_ON_SELECTION_SPLIT"
            ]
            self.assertTrue(selected)
            self.assertTrue(all("final_test_output_nmse" in row for row in selected))

            candidate_path = next(Path(temp).glob("cases/*/candidate_results.csv"))
            with candidate_path.open(newline="", encoding="utf-8") as handle:
                fieldnames = csv.DictReader(handle).fieldnames or []
            self.assertFalse(any(name.startswith("final_test_") for name in fieldnames))


if __name__ == "__main__":
    unittest.main()
