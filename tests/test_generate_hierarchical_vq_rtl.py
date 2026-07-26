from __future__ import annotations

import sys
import unittest
from pathlib import Path

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import generate_hierarchical_vq_rtl as rtl
import hierarchical_vq as hvq


class GenerateHierarchicalVqRtlTest(unittest.TestCase):
    def setUp(self) -> None:
        self.blocks = np.array(
            [
                [[1, 0, -1, 1], [1, 1, 0, -1]],
                [[1, 0, -1, 1], [-1, 0, 1, 0]],
            ],
            dtype=np.int8,
        )
        self.plan = hvq.HardwiredHybridPlan(
            global_head_codebook=np.array([[1, 0, -1, 1]], dtype=np.int8),
            global_head_source_ids=np.array([0], dtype=np.int32),
            local_head_codebooks=(
                np.zeros((0, 4), dtype=np.int8),
                np.array([[-1, 0, 1, 0]], dtype=np.int8),
            ),
            local_head_source_ids=(
                np.zeros(0, dtype=np.int32),
                np.array([0], dtype=np.int32),
            ),
            group_clusters=np.array([0, 1], dtype=np.int32),
            route_kind=np.array(
                [[hvq.ROUTE_GLOBAL, hvq.ROUTE_FALLBACK], [hvq.ROUTE_GLOBAL, hvq.ROUTE_LOCAL]],
                dtype=np.int8,
            ),
            route_index=np.zeros((2, 2), dtype=np.int32),
            fallback_blocks=np.array(
                [[[0, 0, 0, 0], [1, 1, 0, -1]], [[0, 0, 0, 0], [0, 0, 0, 0]]],
                dtype=np.int8,
            ),
            block_error=np.zeros((2, 2), dtype=np.float64),
            hamming_fraction=np.zeros((2, 2), dtype=np.float64),
            selected_source_kind=np.array([hvq.ROUTE_GLOBAL, hvq.ROUTE_LOCAL], dtype=np.int8),
            selected_source_cluster=np.array([-1, 1], dtype=np.int32),
            selected_source_id=np.array([0, 0], dtype=np.int32),
            selected_frequency=np.array([2, 1], dtype=np.int64),
            selected_reuse_score=np.array([5.0, 1.0]),
            max_hamming_fraction=0.0,
            distortion_type="mse",
        )

    def test_width_covers_negative_activation_times_negative_weight(self) -> None:
        self.assertEqual(rtl.signed_sum_width(4, 8), 11)
        self.assertEqual(rtl.signed_sum_width(8, 8), 12)

    def test_direct_and_hybrid_rtl_are_synthesizable_by_construction(self) -> None:
        direct, direct_stats = rtl.generate_direct_streaming_layer(
            "direct_test", self.blocks, x_width=8, acc_width=16
        )
        hybrid, hybrid_stats = rtl.generate_hybrid_streaming_layer(
            "hybrid_test",
            self.blocks,
            self.plan,
            x_width=8,
            acc_width=16,
        )
        for text in (direct, hybrid):
            self.assertEqual(rtl.static_rtl_scan(text), [])
            self.assertNotIn("initial begin", text)
            self.assertNotIn("$read", text)
            self.assertIn("always @(posedge gg_clk or negedge gg_rst_n)", text)
            self.assertIn("o_r_valid <= 1'b1", text)
            self.assertIn(
                "localparam signed [PW-1:0] PW_ZERO = $signed({PW{1'b0}});",
                text,
            )
            self.assertIn(
                "localparam signed [ACCW-1:0] ACC_ZERO = $signed({ACCW{1'b0}});",
                text,
            )
            self.assertNotIn("r_acc_0 <= {ACCW{1'b0}};", text)
            self.assertNotIn("w_contrib_0 = {PW{1'b0}};", text)
            self.assertLess(
                text.index("wire [GW-1:0] w_group"),
                text.index("always @*"),
            )
        self.assertEqual(direct_stats["fallback_blocks"], 4)
        self.assertEqual(hybrid_stats["head_entries"], 2)
        self.assertEqual(hybrid_stats["fallback_blocks"], 1)

    def test_generated_testbench_is_self_checking(self) -> None:
        reconstructed = hvq.reconstruct_hybrid_blocks(self.blocks, self.plan)
        testbench = rtl.generate_testbench(
            "tb_test",
            "direct_test",
            "hybrid_test",
            self.blocks,
            reconstructed,
            x_width=8,
            acc_width=16,
            random_count=2,
            seed=5,
        )
        self.assertIn("SIM_SUMMARY PASS", testbench)
        self.assertIn("DIRECT_MISMATCH", testbench)
        self.assertIn("HYBRID_MISMATCH", testbench)
        self.assertIn("$fatal(1)", testbench)

    def test_generated_testbench_checks_optional_exact_residual_top(self) -> None:
        reconstructed = hvq.reconstruct_hybrid_blocks(self.blocks, self.plan)
        testbench = rtl.generate_testbench(
            "tb_test",
            "direct_test",
            "hybrid_test",
            self.blocks,
            reconstructed,
            exact_residual_module="exact_residual_test",
            exact_residual_blocks=self.blocks,
            x_width=8,
            acc_width=16,
            random_count=2,
            seed=5,
        )
        self.assertIn("exact_residual_test u_exact_residual", testbench)
        self.assertIn("EXACT_RESIDUAL_MISMATCH", testbench)
        self.assertIn("exact_residual_valid !== 1'b1", testbench)
        self.assertIn("exact_residual_valid !== 1'b0", testbench)

    def test_exact_residual_testbench_arguments_must_be_paired(self) -> None:
        reconstructed = hvq.reconstruct_hybrid_blocks(self.blocks, self.plan)
        with self.assertRaisesRegex(ValueError, "both be provided"):
            rtl.generate_testbench(
                "tb_test",
                "direct_test",
                "hybrid_test",
                self.blocks,
                reconstructed,
                exact_residual_module="exact_residual_test",
                x_width=8,
                acc_width=16,
            )

    def test_crop_compacts_unused_head_entries(self) -> None:
        expanded = hvq.HardwiredHybridPlan(
            **{
                **self.plan.__dict__,
                "global_head_codebook": np.array(
                    [[1, 0, -1, 1], [0, 1, 0, 1]], dtype=np.int8
                ),
                "global_head_source_ids": np.array([0, 1], dtype=np.int32),
            }
        )
        cropped = rtl.compact_plan_for_crop(
            expanded,
            self.blocks,
            rows=2,
            groups=1,
        )
        self.assertEqual(cropped.global_head_codebook.shape, (1, 4))
        self.assertEqual(cropped.route_kind.shape, (2, 1))

    def test_crop_offsets_preserve_routes_clusters_and_fallback(self) -> None:
        cropped = rtl.compact_plan_for_crop(
            self.plan,
            self.blocks,
            rows=1,
            groups=1,
            row_start=0,
            group_start=1,
        )
        self.assertEqual(cropped.route_kind.shape, (1, 1))
        self.assertEqual(
            int(cropped.route_kind[0, 0]), int(self.plan.route_kind[0, 1])
        )
        np.testing.assert_array_equal(
            cropped.fallback_blocks[0, 0], self.blocks[0, 1]
        )

    def test_crop_rejects_out_of_bounds_offsets(self) -> None:
        with self.assertRaisesRegex(ValueError, "beyond"):
            rtl.compact_plan_for_crop(
                self.plan,
                self.blocks,
                rows=2,
                groups=2,
                row_start=1,
            )


if __name__ == "__main__":
    unittest.main()
