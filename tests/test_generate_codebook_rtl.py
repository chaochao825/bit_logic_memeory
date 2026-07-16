from __future__ import annotations

import sys
import unittest
from pathlib import Path

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import generate_codebook_rtl as rtl
import run_signed_cse as cse


class GenerateCodebookRtlTest(unittest.TestCase):
    def setUp(self) -> None:
        self.codebook = np.array(
            [
                [1, 1, 0, -1],
                [1, 1, -1, 0],
                [-1, -1, 0, 1],
                [1, -1, 1, -1],
            ],
            dtype=np.int8,
        )
        self.cost = cse.CostConfig(
            x_width=8,
            acc_width=11,
            lambda_depth=0.0,
            lambda_distance=0.0,
            lambda_fanout=0.0,
            max_fanout=8,
            max_column_distance=4,
            min_cse_usage=2,
        )

    def test_partial_width_covers_positive_and_negative_extremes(self) -> None:
        self.assertEqual(rtl.partial_width(4, 8), 11)
        self.assertEqual(rtl.signed_width(-512, 508), 10)
        self.assertEqual(rtl.signed_width(-508, 512), 11)

    def test_direct_and_cse_generation(self) -> None:
        mapping = cse.signed_cse_mapping(
            self.codebook, tile_m=4, cost=self.cost
        )
        direct, direct_stats = rtl.generate_direct_engine(
            "cb_direct_test", self.codebook, 8
        )
        optimized, cse_stats = rtl.generate_cse_engine(
            "cb_cse_test",
            self.codebook,
            mapping,
            8,
            width_aware=False,
        )
        width_aware, width_stats = rtl.generate_cse_engine(
            "cb_width_test",
            self.codebook,
            mapping,
            8,
            width_aware=True,
        )
        for text in (direct, optimized, width_aware):
            self.assertIn("`default_nettype none", text)
            self.assertNotIn("initial begin", text)
            self.assertNotIn("$read", text)
        self.assertEqual(direct_stats["partial_width"], 11)
        self.assertGreaterEqual(cse_stats["preadders"], 1)
        self.assertLessEqual(
            width_stats["adder_width_sum"], cse_stats["adder_width_sum"]
        )

    def test_selector_has_defined_invalid_index_behavior(self) -> None:
        selector = rtl.generate_selector_module("selector_test", 3, 2, 11)
        self.assertIn("default: selected_0 = '0;", selector)
        self.assertIn("default: selected_1 = '0;", selector)
        self.assertIn("2'd0: selected_0", selector)
        self.assertNotIn("IW'd", selector)

    def test_scalar_runtime_baseline_is_synthesizable_and_complete(self) -> None:
        generated, stats = rtl.generate_scalar_dot_bank(
            "scalar_test", vector_dim=4, reuse_rows=3, x_width=8
        )
        self.assertIn("2'b00=0, 2'b01=+1, 2'b10=-1", generated)
        self.assertIn("input  wire [3*4*2-1:0] i_weight_flat", generated)
        self.assertNotIn("initial begin", generated)
        self.assertNotIn("$read", generated)
        self.assertEqual(stats["runtime_weight_bits"], 24)
        self.assertEqual(stats["ternary_select_terms"], 12)
        self.assertEqual(stats["tree_adders"], 9)

    def test_testbench_is_self_checking(self) -> None:
        testbench = rtl.generate_testbench(
            "tb_codebook",
            "direct",
            "cse",
            "width",
            self.codebook,
            8,
            7,
        )
        self.assertIn("SIM_SUMMARY PASS", testbench)
        self.assertIn("$fatal(1)", testbench)
        self.assertIn("i_x_flat[0*XW +: XW] = -128;", testbench)

    def test_testbench_checks_complete_vq_system(self) -> None:
        testbench = rtl.generate_testbench(
            "tb_codebook",
            "direct",
            "cse",
            "width",
            self.codebook,
            8,
            7,
            system_modules=("sys_direct", "sys_cse", "sys_width"),
            reuse_rows=3,
        )
        self.assertIn("sys_direct u_system_direct", testbench)
        self.assertIn("SYSTEM_WIDTH_MISMATCH", testbench)
        self.assertIn("localparam integer R = 3;", testbench)
        self.assertIn("comparisons=%0d", testbench)


if __name__ == "__main__":
    unittest.main()
