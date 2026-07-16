from __future__ import annotations

import sys
import unittest
from pathlib import Path

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import run_entropy_reuse_analysis as analysis


class EntropyReuseAnalysisTest(unittest.TestCase):
    def test_entropy_and_theory(self) -> None:
        w = np.array([-1, 0, 0, 1], dtype=np.int8).reshape(2, 2)
        metrics = analysis.entropy_metrics(w)
        self.assertAlmostEqual(metrics["h1_bits"], 1.5)
        self.assertAlmostEqual(metrics["collision_mass"], 0.375)
        self.assertAlmostEqual(metrics["h2_bits"], -np.log2(0.375))

        theory = analysis.theoretical_probabilities(0.25, 0.5, 0.25, 8)
        self.assertAlmostEqual(
            theory["p_copy_or_negate"],
            theory["p_copy"] + theory["p_negate"] - theory["p_all_zero_overlap"],
        )

    def test_signed_equivalence_matching(self) -> None:
        a = np.array([1, 0, -1, 1], dtype=np.int8)
        w = np.column_stack([a, a, -a, np.zeros_like(a)])
        result = analysis.analyze_matrix(w, tile_m=4)
        self.assertEqual(result["candidate_copy_pairs"], 1)
        self.assertEqual(result["candidate_neg_pairs"], 2)
        self.assertEqual(result["candidate_union_pairs"], 3)
        self.assertEqual(result["matched_pairs"], 1)
        self.assertEqual(result["matched_copy_pairs"], 1)
        self.assertEqual(result["matched_neg_pairs"], 0)
        self.assertEqual(result["eliminated_nonzero_terms"], 3)
        self.assertAlmostEqual(result["reuse_ratio"], 0.5)
        self.assertAlmostEqual(result["nonzero_weighted_reuse"], 1.0 / 3.0)

    def test_zero_overlap_is_not_double_counted(self) -> None:
        w = np.zeros((8, 4), dtype=np.int8)
        result = analysis.analyze_matrix(w, tile_m=8)
        self.assertEqual(result["candidate_copy_pairs"], 6)
        self.assertEqual(result["candidate_neg_pairs"], 6)
        self.assertEqual(result["candidate_all_zero_overlap_pairs"], 6)
        self.assertEqual(result["candidate_union_pairs"], 6)
        self.assertEqual(result["matched_pairs"], 2)
        self.assertEqual(result["eliminated_nonzero_terms"], 0)
        self.assertEqual(result["nonzero_weighted_reuse"], 0.0)

    def test_null_model_invariants(self) -> None:
        w = np.array(
            [
                [-1, 0, 1, 0, 1],
                [0, 0, -1, 1, 1],
                [1, -1, 0, 0, -1],
            ],
            dtype=np.int8,
        )
        for index, (name, fn) in enumerate(analysis.NULL_MODELS.items()):
            shuffled = fn(w, np.random.default_rng(100 + index))
            self.assertTrue(
                np.array_equal(np.sort(shuffled.reshape(-1)), np.sort(w.reshape(-1))),
                name,
            )

        row_order = analysis.row_order_shuffle(w, np.random.default_rng(17))
        self.assertEqual(
            sorted(tuple(row) for row in row_order.tolist()),
            sorted(tuple(row) for row in w.tolist()),
        )

        sign_shuffle = analysis.zero_mask_sign_shuffle(w, np.random.default_rng(18))
        self.assertTrue(np.array_equal(sign_shuffle == 0, w == 0))

        per_row = analysis.per_row_trit_shuffle(w, np.random.default_rng(19))
        for row in range(w.shape[0]):
            self.assertTrue(np.array_equal(np.sort(per_row[row]), np.sort(w[row])))

    def test_representative_crops_are_deterministic(self) -> None:
        first = analysis.representative_crops((640, 2560), 3, 256, 512, 123, "layer0_q")
        second = analysis.representative_crops((640, 2560), 3, 256, 512, 123, "layer0_q")
        self.assertEqual(first, second)
        self.assertEqual(len(first), 3)
        self.assertEqual(len({(crop.row_start, crop.col_start) for crop in first}), 3)

    def test_public_metadata_hides_model_roots(self) -> None:
        root = "/home/example/private/BitNet"
        argv = ["run.py", "--model-roots", root, "--seed", "7"]
        self.assertEqual(
            analysis.public_argv(argv, [root]),
            [
                "run.py",
                "--model-roots",
                "external://models/BitNet",
                "--seed",
                "7",
            ],
        )

    def test_public_path_prefers_repo_relative(self) -> None:
        repo = Path(__file__).resolve().parents[1]
        self.assertEqual(
            analysis.public_path(repo / "results" / "example.csv", repo),
            "results/example.csv",
        )


if __name__ == "__main__":
    unittest.main()
