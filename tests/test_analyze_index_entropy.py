from __future__ import annotations

import math
import sys
import unittest
from pathlib import Path

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import analyze_index_entropy as entropy


class AnalyzeIndexEntropyTest(unittest.TestCase):
    def test_product_components_are_independent_index_streams(self) -> None:
        indices = np.array(
            [
                [[0, 0], [1, 1]],
                [[0, 2], [1, 3]],
            ],
            dtype=np.int32,
        )
        stats = entropy.index_stream_statistics(
            indices,
            {"vq_type": "product_mse", "product_count": 2},
            np.array([2, 4], dtype=np.int32),
        )
        component0 = indices[..., 0].reshape(-1)
        component1 = indices[..., 1].reshape(-1)
        expected_entropy = (
            entropy.vq_core.entropy_bits(component0)
            + entropy.vq_core.entropy_bits(component1)
        )
        self.assertEqual(stats["index_stream_count"], 2)
        self.assertEqual(stats["index_count"], 8)
        self.assertAlmostEqual(
            stats["global_index_entropy_bits"], expected_entropy
        )
        self.assertEqual(stats["global_index_width_bits"], 3)
        self.assertEqual(stats["used_codewords"], 6)
        self.assertEqual(stats["dead_codewords"], 0)
        self.assertEqual(stats["min_usage"], 1)
        self.assertEqual(stats["max_usage"], 2)

    def test_single_stream_matches_ordinary_entropy(self) -> None:
        indices = np.array([[0, 1, 1, 1]], dtype=np.int32)
        stats = entropy.index_stream_statistics(
            indices,
            {"vq_type": "mse"},
            np.array([2], dtype=np.int32),
        )
        self.assertEqual(stats["index_stream_count"], 1)
        self.assertAlmostEqual(
            stats["global_index_entropy_bits"],
            -(0.25 * math.log2(0.25) + 0.75 * math.log2(0.75)),
        )
        self.assertEqual(stats["global_index_width_bits"], 1)


if __name__ == "__main__":
    unittest.main()
