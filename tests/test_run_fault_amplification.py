import unittest

import numpy as np

from scripts.run_fault_amplification import (
    cse_expression_fanouts,
    inject_cse_expression_fault,
    inject_pair_expression_fault,
    pair_expression_fanouts,
    row_term_counts,
    summarize_nodes,
)
from scripts.run_signed_cse import (
    CostConfig,
    eval_cse,
    eval_pair,
    signed_cse_mapping,
)


class FaultAmplificationTest(unittest.TestCase):
    def setUp(self):
        self.w = np.asarray(
            [
                [1, 1, -1, 0],
                [1, 1, 1, -1],
                [-1, -1, 0, 1],
            ],
            dtype=np.int8,
        )
        self.x = np.asarray([3, -2, 5, -7], dtype=np.int64)
        self.cost = CostConfig(
            x_width=8,
            acc_width=32,
            lambda_depth=0.0,
            lambda_distance=0.0,
            lambda_fanout=0.0,
            max_fanout=16,
            max_column_distance=64,
            min_cse_usage=2,
        )

    def test_summary_uses_fanout_as_unit_fault_amplification(self):
        row = summarize_nodes(
            identity={"case_index": 0},
            method="signed_cse",
            node_type="shared_cse_node",
            fanouts=[2, 4],
            signal_energy=100.0,
            fault_magnitude=1,
        )
        self.assertEqual(row["mean_A_g"], 3.0)
        self.assertEqual(row["max_A_g"], 4.0)
        self.assertAlmostEqual(row["mean_R_out"], 0.03)

    def test_copyneg_injection_matches_analytic_fanout(self):
        mapping = {
            "tiles": [
                {
                    "row_start": 0,
                    "row_end": 3,
                    "pairs": [
                        {
                            "base_col": 0,
                            "target_col": 1,
                            "op": "COPY",
                        }
                    ],
                    "unmatched_cols": [2, 3],
                }
            ]
        }
        fanouts = pair_expression_fanouts(self.w, mapping)
        self.assertTrue(fanouts)
        expected = eval_pair(self.w, mapping, self.x)
        faulty = inject_pair_expression_fault(
            self.w,
            mapping,
            self.x,
            expression_index=0,
            error=3,
        )
        delta = faulty - expected
        self.assertEqual(int(np.dot(delta, delta)), fanouts[0] * 9)

    def test_signed_cse_injection_matches_analytic_fanout(self):
        mapping = signed_cse_mapping(self.w, 3, self.cost)
        fanouts = cse_expression_fanouts(mapping)
        self.assertTrue(fanouts)
        expected = eval_cse(self.w, mapping, self.x)
        faulty = inject_cse_expression_fault(
            self.w,
            mapping,
            self.x,
            expression_index=0,
            error=-1,
        )
        delta = faulty - expected
        self.assertEqual(int(np.dot(delta, delta)), fanouts[0])

    def test_row_term_counts(self):
        direct = row_term_counts(self.w, None)
        self.assertEqual(direct.tolist(), [3, 4, 3])


if __name__ == "__main__":
    unittest.main()
