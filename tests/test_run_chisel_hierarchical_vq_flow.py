from __future__ import annotations

import sys
import tempfile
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
        self.assertIn("exactResidualModuleName", text)
        self.assertIn("residualBlocks", text)
        self.assertIn("expectedDirect", text)
        self.assertIn("expectedHybrid", text)
        self.assertIn("expectedResidualExact", text)
        self.assertIn("private def originalBlocksPlane0", text)
        self.assertIn("private def inputsRow0", text)
        self.assertIn(
            "lazy val originalBlocks: Seq[Seq[Seq[Int]]]", text
        )
        self.assertIn("lazy val inputs: Seq[Seq[Int]]", text)

    def test_hardware_is_compile_time_fixed_and_streaming(self) -> None:
        text = flow.render_hardware("unit")
        self.assertIn("final class DirectStreamingLayer", text)
        self.assertIn("final class HybridStreamingLayer", text)
        self.assertIn("final class ExactResidualHybridStreamingLayer", text)
        self.assertIn("case 2", text)
        self.assertIn("case -2", text)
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
        self.assertIn("expectedResidualExact", text)
        self.assertIn("o_r_valid.expect(true.B)", text)

    def test_exact_residual_blocks_reconstruct_original(self) -> None:
        reconstructed = hvq.reconstruct_hybrid_blocks(
            self.original, self.plan
        )
        residual = flow.exact_residual_blocks(
            self.original, reconstructed, self.plan.route_kind
        )
        np.testing.assert_array_equal(
            reconstructed.astype(np.int16) + residual.astype(np.int16),
            self.original,
        )
        self.assertTrue(
            np.all(residual[self.plan.route_kind == hvq.ROUTE_FALLBACK] == 0)
        )

    def test_write_project_connects_three_tops_to_independent_testbench(self) -> None:
        reconstructed = hvq.reconstruct_hybrid_blocks(
            self.original, self.plan
        )
        with tempfile.TemporaryDirectory() as temporary:
            project = Path(temporary)
            names = flow.write_project(
                project,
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
            self.assertEqual(
                names,
                (
                    "ChiselHvqDirect_unit",
                    "ChiselHvqHybrid_unit",
                    "ChiselHvqExactResidual_unit",
                    "tb_chisel_hvq_unit",
                ),
            )
            testbench = (
                project / "generated" / "tb" / "tb_chisel_hvq_unit.sv"
            ).read_text(encoding="ascii")
            self.assertIn(
                "ChiselHvqExactResidual_unit u_exact_residual", testbench
            )
            self.assertIn("EXACT_RESIDUAL_MISMATCH", testbench)

    def test_parser_accepts_local_weight_artifact_mirror(self) -> None:
        args = flow.build_parser().parse_args(
            [
                "--artifact",
                "remote_model.npz",
                "--weight-artifact",
                "local_weight.npz",
            ]
        )
        self.assertEqual(args.weight_artifact, Path("local_weight.npz"))

    def test_parser_accepts_nonzero_crop_offsets(self) -> None:
        args = flow.build_parser().parse_args(
            [
                "--artifact",
                "model.npz",
                "--row-start",
                "16",
                "--group-start",
                "24",
            ]
        )
        self.assertEqual(args.row_start, 16)
        self.assertEqual(args.group_start, 24)


if __name__ == "__main__":
    unittest.main()
