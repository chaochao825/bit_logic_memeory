from __future__ import annotations

import sys
import tempfile
import unittest
from pathlib import Path
from unittest import mock

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import run_chisel_vq_codebook_flow as flow
import run_signed_cse as cse


class ChiselVqCodebookFlowTest(unittest.TestCase):
    def test_emit_rebuilds_complete_split_verilog_filelist(self) -> None:
        text = flow.render_emit()
        self.assertIn("Files.list(rtlDir)", text)
        self.assertIn('.filter(_.endsWith(".sv"))', text)
        self.assertIn('rtlDir.resolve("filelist.f")', text)

    def test_rendered_hardware_is_elaboration_time_codebook(self) -> None:
        text = flow.render_hardware("demo")
        self.assertIn("final class DirectCodebookEngine", text)
        self.assertIn("final class SignedCseCodebookEngine", text)
        self.assertIn("final class CodebookSelector", text)
        self.assertNotIn("SyncReadMem", text)
        self.assertNotIn("printf", text)

    def test_chiselsim_uses_legacy_verilator_compatible_parallelism(self) -> None:
        text = flow.render_test()
        self.assertIn("withParallelism", text)
        self.assertIn(".withNum(1)", text)
        self.assertIn('withDisabledWarnings(Seq("UNOPTFLAT"))', text)

    def test_generated_case_contains_hashes_and_expected_vectors(self) -> None:
        codebook = np.array(
            [[1, 0, -1, 1], [1, 0, -1, -1], [-1, 0, 1, 1]],
            dtype=np.int8,
        )
        mapping = cse.signed_cse_mapping(
            codebook,
            tile_m=3,
            cost=cse.CostConfig(
                x_width=8,
                acc_width=11,
                lambda_depth=0.0,
                lambda_distance=0.0,
                lambda_fanout=0.0,
                max_fanout=8,
                max_column_distance=4,
                min_cse_usage=2,
            ),
        )
        metadata = {
            "model_checkpoint": "external://synthetic",
            "tensor_sha256_16": "0123456789abcdef",
            "codebook_sha256_16": "fedcba9876543210",
        }
        text = flow.render_generated_case(
            codebook,
            mapping,
            metadata,
            x_width=8,
            reuse_rows=4,
            seed=7,
            stem="demo",
        )
        self.assertIn("fedcba9876543210", text)
        self.assertIn("val expected", text)
        self.assertIn("val codebook", text)

    def test_vcs_testbench_checks_direct_cse_and_selector(self) -> None:
        codebook = np.array(
            [[1, 0, -1, 1], [1, 0, -1, -1], [-1, 0, 1, 1]],
            dtype=np.int8,
        )
        text = flow.render_vcs_testbench(
            codebook,
            x_width=8,
            reuse_rows=4,
            seed=7,
            stem="demo",
        )
        self.assertIn("ChiselCbDirect_demo u_direct", text)
        self.assertIn("ChiselCbCSE_demo u_cse", text)
        self.assertIn("ChiselCbSelector_demo u_selector", text)
        self.assertIn("DIRECT_MISMATCH", text)
        self.assertIn("CSE_MISMATCH", text)
        self.assertIn("SELECTOR_MISMATCH", text)
        self.assertIn("SIM_SUMMARY PASS", text)
        self.assertNotIn("$read", text)

    def test_run_command_decodes_tool_output_without_locale_failure(self) -> None:
        completed = mock.Mock(returncode=0, stdout="compile \ufffd output")
        with tempfile.TemporaryDirectory() as temporary:
            with mock.patch.object(
                flow.subprocess, "run", return_value=completed
            ) as run:
                rc, output = flow.run_command(
                    ["sbt", "-batch", "test"], Path(temporary), 10
                )
        self.assertEqual(rc, 0)
        self.assertIn("compile", output)
        self.assertEqual(run.call_args.kwargs["encoding"], "utf-8")
        self.assertEqual(run.call_args.kwargs["errors"], "replace")


if __name__ == "__main__":
    unittest.main()
