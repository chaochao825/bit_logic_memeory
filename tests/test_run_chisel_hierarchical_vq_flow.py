from __future__ import annotations

import sys
import unittest
from pathlib import Path

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import hierarchical_vq as hvq
import run_chisel_hierarchical_vq_flow as flow


class ChiselHierarchicalVqFlowTest(unittest.TestCase):
    def setUp(self) -> None:
        self.original = np.array(
            [
                [[1, 0, -1, 1], [1, 1, 0, -1]],
                [[1, 0, -1, 1], [-1, 0, 1, 0]],
            ],
            dtype=np.int8,
        )
        self.plan = hvq.HardwiredHybridPlan(
            global_head_codebook=np.array(
                [[1, 0, -1, 1]], dtype=np.int8
            ),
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
                [
                    [hvq.ROUTE_GLOBAL, hvq.ROUTE_FALLBACK],
                    [hvq.ROUTE_GLOBAL, hvq.ROUTE_LOCAL],
                ],
                dtype=np.int8,
            ),
            route_index=np.zeros((2, 2), dtype=np.int32),
            fallback_blocks=np.array(
                [
                    [[0, 0, 0, 0], [1, 1, 0, -1]],
                    [[0, 0, 0, 0], [0, 0, 0, 0]],
                ],
                dtype=np.int8,
            ),
            block_error=np.zeros((2, 2), dtype=np.float64),
            hamming_fraction=np.zeros((2, 2), dtype=np.float64),
            selected_source_kind=np.array(
                [hvq.ROUTE_GLOBAL, hvq.ROUTE_LOCAL], dtype=np.int8
            ),
            selected_source_cluster=np.array([-1, 1], dtype=np.int32),
            selected_source_id=np.array([0, 0], dtype=np.int32),
            selected_frequency=np.array([2, 1], dtype=np.int64),
            selected_reuse_score=np.array([5.0, 1.0]),
            max_hamming_fraction=0.0,
            distortion_type="mse",
        )
        self.metadata = {
            "layer_index": 0,
            "projection": "q_proj",
            "vector_dim": 4,
            "global_k": 1,
            "local_k": 1,
            "cluster_count": 2,
            "head_limit": 2,
            "max_hamming_fraction": 0.0,
            "task_signal_type": "unit_test",
            "seed": 7,
            "route_sha256_16": "1" * 16,
            "region_sha256_16": "2" * 16,
        }

    def test_generated_case_binds_routes_and_references(self) -> None:
        reconstructed = hvq.reconstruct_hybrid_blocks(
            self.original, self.plan
        )
        text = flow.render_generated_case(
            stem="unit",
            original_blocks=self.original,
            reconstructed_blocks=reconstructed,
            plan=self.plan,
            metadata=self.metadata,
            x_width=8,
            acc_width=16,
            random_tests=2,
            seed=5,
        )
        self.assertIn('artifactRouteHash: String = "1111111111111111"', text)
        self.assertIn("def hybridCodeword", text)
        self.assertIn("expectedDirect", text)
        self.assertIn("expectedHybrid", text)

    def test_hardware_is_compile_time_fixed_and_streaming(self) -> None:
        text = flow.render_hardware("unit")
        self.assertIn("final class DirectStreamingLayer", text)
        self.assertIn("final class HybridStreamingLayer", text)
        self.assertIn("withClock(gg_clk)", text)
        self.assertIn("when(!gg_rst_n)", text)
        self.assertIn("GeneratedCase.routeKind(row)(group) match", text)
        self.assertNotIn("SyncReadMem", text)
        self.assertNotIn("initial", text)
        self.assertNotIn("File", text)
        self.assertNotIn("printf", text)

    def test_testbench_is_independent_systemverilog(self) -> None:
        text = flow.render_test()
        self.assertIn("expectedDirect", text)
        self.assertIn("expectedHybrid", text)
        self.assertIn("o_r_valid.expect(true.B)", text)


if __name__ == "__main__":
    unittest.main()
