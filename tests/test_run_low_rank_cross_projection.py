from __future__ import annotations

import json
import sys
import tempfile
import unittest
from pathlib import Path

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import run_low_rank_cross_projection as low_rank


def _write_metadata_npz(path: Path, metadata: dict[str, object]) -> None:
    np.savez_compressed(path, metadata_json=np.array(json.dumps(metadata)))


class RunLowRankCrossProjectionTest(unittest.TestCase):
    def test_discover_cases_matches_projection_and_region(self) -> None:
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            model_dir = root / "models"
            weight_dir = root / "weights"
            signal_dir = root / "signals"
            model_dir.mkdir()
            weight_dir.mkdir()
            signal_dir.mkdir()
            _write_metadata_npz(
                model_dir / "q_model.npz",
                {"projection": "q_proj", "region_sha256_16": "abc"},
            )
            _write_metadata_npz(
                weight_dir / "q_weights.npz",
                {"projection": "q_proj", "region_sha256_16": "abc"},
            )
            _write_metadata_npz(
                signal_dir / "q_signal.npz", {"projection": "q_proj"}
            )
            cases = low_rank.discover_cases(
                model_dir=model_dir,
                weight_dir=weight_dir,
                signal_dir=signal_dir,
            )
            self.assertEqual(len(cases), 1)
            self.assertEqual(cases[0].projection, "q_proj")
            self.assertEqual(cases[0].artifact_id, "q_model")

    def test_summarize_case_keeps_stream_and_estimate_distinct(self) -> None:
        case = low_rank.ArtifactCase(
            projection="q_proj",
            artifact_id="q",
            hybrid_path=Path("model.npz"),
            weight_path=Path("weight.npz"),
            signal_path=Path("signal.npz"),
            region_sha256_16="abc",
        )
        low_rank_rows = [
            {
                "rank": 4,
                "correction_bpw": 0.2,
                "selection_output_nmse": 0.002,
                "heldout_output_nmse": 1e-6,
            },
            {
                "rank": 8,
                "correction_bpw": 0.4,
                "selection_output_nmse": 0.0008,
                "heldout_output_nmse": 0.5,
            },
        ]
        sparse_rows = [
            {
                "selected_count": 0,
                "selection_output_nmse": 0.01,
                "heldout_output_nmse": 0.01,
                "measured_total_bpw": 1.2,
                "selected_fraction_of_weights": 0.0,
            },
            {
                "selected_count": 10,
                "selection_output_nmse": 0.0005,
                "heldout_output_nmse": 0.0005,
                "measured_total_bpw": 1.4,
                "selected_fraction_of_weights": 0.01,
            },
        ]
        row = low_rank.summarize_case(
            case=case,
            context={
                "rows": 2,
                "cols": 8,
                "source_error_count": 10,
                "base_selection_output_nmse": 0.01,
                "base_heldout_output_nmse": 0.01,
            },
            low_rank_rows=low_rank_rows,
            sparse_rows=sparse_rows,
            nmse_limit=1e-3,
        )
        self.assertEqual(row["low_rank_rank"], 8)
        self.assertAlmostEqual(float(row["low_rank_estimated_total_bpw"]), 1.6)
        self.assertEqual(row["preferred_correction_at_nmse_gate"], "sparse_residual")
        self.assertFalse(row["low_rank_estimate_is_complete_stream"])

    def test_summarize_case_allows_zero_sparse_correction(self) -> None:
        case = low_rank.ArtifactCase(
            projection="o_proj",
            artifact_id="o",
            hybrid_path=Path("model.npz"),
            weight_path=Path("weight.npz"),
            signal_path=Path("signal.npz"),
            region_sha256_16="def",
        )
        row = low_rank.summarize_case(
            case=case,
            context={
                "rows": 2,
                "cols": 8,
                "source_error_count": 1,
                "base_selection_output_nmse": 1e-5,
                "base_heldout_output_nmse": 1e-5,
            },
            low_rank_rows=[
                {
                    "rank": 1,
                    "correction_bpw": 0.5,
                    "selection_output_nmse": 5e-6,
                    "heldout_output_nmse": 5e-6,
                }
            ],
            sparse_rows=[
                {
                    "selected_count": 0,
                    "selection_output_nmse": 1e-5,
                    "heldout_output_nmse": 1e-5,
                    "measured_total_bpw": 1.5,
                    "selected_fraction_of_weights": 0.0,
                }
            ],
            nmse_limit=1e-3,
        )
        self.assertTrue(row["base_already_meets_nmse"])
        self.assertEqual(row["sparse_incremental_bpw"], 0.0)
        self.assertEqual(row["preferred_correction_at_nmse_gate"], "sparse_residual")

    def test_summary_selection_is_independent_of_heldout_ordering(self) -> None:
        case = low_rank.ArtifactCase(
            projection="v_proj",
            artifact_id="v",
            hybrid_path=Path("model.npz"),
            weight_path=Path("weight.npz"),
            signal_path=Path("signal.npz"),
            region_sha256_16="ghi",
        )
        rows = [
            {
                "rank": 4,
                "correction_bpw": 0.2,
                "selection_output_nmse": 5e-4,
                "heldout_output_nmse": 0.9,
            },
            {
                "rank": 8,
                "correction_bpw": 0.4,
                "selection_output_nmse": 1e-4,
                "heldout_output_nmse": 1e-9,
            },
        ]
        summary = low_rank.summarize_case(
            case=case,
            context={
                "rows": 2,
                "cols": 8,
                "source_error_count": 1,
                "base_selection_output_nmse": 0.1,
                "base_heldout_output_nmse": 0.1,
            },
            low_rank_rows=rows,
            sparse_rows=[
                {
                    "selected_count": 0,
                    "selection_output_nmse": 0.1,
                    "heldout_output_nmse": 0.1,
                    "measured_total_bpw": 1.0,
                    "selected_fraction_of_weights": 0.0,
                }
            ],
            nmse_limit=1e-3,
        )
        self.assertEqual(summary["low_rank_rank"], 4)
        self.assertEqual(summary["best_observed_low_rank"], 8)


if __name__ == "__main__":
    unittest.main()
