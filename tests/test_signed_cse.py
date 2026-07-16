from __future__ import annotations

import sys
import unittest
from pathlib import Path

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import run_signed_cse as cse


class SignedCseTest(unittest.TestCase):
    def setUp(self) -> None:
        self.cost = cse.CostConfig(
            x_width=8,
            acc_width=32,
            lambda_depth=0.0,
            lambda_distance=0.0,
            lambda_fanout=0.0,
            max_fanout=16,
            max_column_distance=64,
            min_cse_usage=2,
        )

    @unittest.skipIf(cse.nx is None, "networkx is not installed")
    def test_cost_aware_copyneg_is_exact(self) -> None:
        a = np.array([1, 0, -1, 1], dtype=np.int8)
        b = np.array([0, 1, 1, -1], dtype=np.int8)
        w = np.column_stack([a, a, -a, b, -b])
        mapping = cse.cost_aware_copyneg_mapping(w, tile_m=4, cost=self.cost)
        recon = cse.reconstruct_pair(w, mapping)
        self.assertTrue(np.array_equal(recon, w))
        used = [
            col
            for tile in mapping["tiles"]
            for pair in tile["pairs"]
            for col in (pair["base_col"], pair["target_col"])
        ]
        self.assertEqual(len(used), len(set(used)))

    def test_partial_row_signed_cse_is_exact(self) -> None:
        w = np.array(
            [
                [1, 1, 1, 0],
                [1, 1, 0, 1],
                [-1, -1, 1, 0],
                [1, -1, 0, 1],
            ],
            dtype=np.int8,
        )
        mapping = cse.signed_cse_mapping(w, tile_m=4, cost=self.cost)
        recon = cse.reconstruct_cse(w, mapping)
        self.assertTrue(np.array_equal(recon, w))
        self.assertGreaterEqual(len(mapping["expressions"]), 1)
        add_01 = [
            expr
            for expr in mapping["expressions"]
            if expr["col_i"] == 0 and expr["col_j"] == 1 and expr["op"] == "ADD"
        ]
        self.assertEqual(len(add_01), 1)
        self.assertEqual(add_01[0]["fanout"], 3)

    def test_cse_matvec_matches_direct(self) -> None:
        rng = np.random.default_rng(19)
        w = rng.choice(
            np.array([-1, 0, 1], dtype=np.int8),
            size=(16, 24),
            p=(0.25, 0.5, 0.25),
        )
        mapping = cse.signed_cse_mapping(w, tile_m=8, cost=self.cost)
        for _ in range(10):
            x = rng.integers(-32768, 32768, size=w.shape[1], dtype=np.int64)
            expected = w.astype(np.int64) @ x
            actual = cse.eval_cse(w, mapping, x)
            self.assertTrue(np.array_equal(expected, actual))

    def test_conflict_constraint(self) -> None:
        w = np.ones((8, 6), dtype=np.int8)
        mapping = cse.signed_cse_mapping(w, tile_m=8, cost=self.cost)
        consumed = cse.cse_consumed_mask(w, mapping)
        self.assertTrue(np.all(np.count_nonzero(consumed, axis=1) <= w.shape[1]))
        for row in range(w.shape[0]):
            consumed_cols = []
            for expression in mapping["expressions"]:
                if row in [consumer["row"] for consumer in expression["consumers"]]:
                    consumed_cols.extend([expression["col_i"], expression["col_j"]])
            self.assertEqual(len(consumed_cols), len(set(consumed_cols)))

    def test_mapping_hash_is_stable(self) -> None:
        mapping = {"method": "test", "shape": [2, 3]}
        first = cse.mapping_hash(mapping)
        mapping["mapping_sha256_16"] = first
        self.assertEqual(cse.mapping_hash(mapping), first)


if __name__ == "__main__":
    unittest.main()
