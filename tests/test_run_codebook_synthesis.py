from __future__ import annotations

import json
import sys
import tempfile
import unittest
from pathlib import Path


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import run_codebook_synthesis as synthesis


class RunCodebookSynthesisTest(unittest.TestCase):
    def test_short_parse_cache_preserves_available_local_artifacts(self) -> None:
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary).resolve()
            run_dir = root / "archive" / "run-id"
            artifacts = synthesis.synthesis_artifact_root(run_dir)
            log = artifacts / "log" / "codex_top.log"
            netlist = artifacts / "netlist" / "top.v"
            log.parent.mkdir(parents=True)
            netlist.parent.mkdir(parents=True)
            log.write_text("log\n", encoding="ascii")
            netlist.write_text("module top; endmodule\n", encoding="ascii")
            (run_dir / "payload.json").write_text(
                json.dumps({"results": [{}]}),
                encoding="ascii",
            )

            selected = synthesis.prepare_parse_run_dir(
                run_dir,
                {"top_module": "top"},
                root,
                root,
                "169",
                "/remote/results",
            )

        self.assertEqual(selected, run_dir)

    def test_malformed_payload_forces_short_parse_cache(self) -> None:
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary).resolve()
            run_dir = root / "archive" / "run-id"
            artifacts = synthesis.synthesis_artifact_root(run_dir)
            log = artifacts / "log" / "codex_top.log"
            netlist = artifacts / "netlist" / "top.v"
            log.parent.mkdir(parents=True)
            netlist.parent.mkdir(parents=True)
            log.write_text("log\n", encoding="ascii")
            netlist.write_text("module top; endmodule\n", encoding="ascii")
            (run_dir / "payload.json").write_text("", encoding="ascii")

            selected = synthesis.prepare_parse_run_dir(
                run_dir,
                {"top_module": "top"},
                root,
                root,
                "169",
                "/remote/results",
            )

        self.assertNotEqual(selected, run_dir)
        self.assertFalse(synthesis.has_valid_payload(selected))

    def test_parses_dc_optimization_stage_evidence(self) -> None:
        result = synthesis.parse_dc_optimization_evidence(
            "\n".join(
                [
                    "  Simplifying Design 'top'",
                    "  Beginning Mapping Optimizations  (Ultra High effort)",
                    "  Beginning Global Optimizations",
                    "  Beginning Delay Optimization",
                    "  Beginning Leakage Power Optimization",
                    "  Resource Sharing:                2.640793",
                    "  Mapping Optimization:            6.110916",
                    "# ungroup -flatten -all",
                ]
            )
        )
        self.assertTrue(result["dc_simplifying_design_stage"])
        self.assertTrue(result["dc_mapping_optimization_stage"])
        self.assertAlmostEqual(
            result["dc_resource_sharing_seconds"],
            2.640793,
        )
        self.assertTrue(result["flow_flatten_requested"])

    def test_selection_deduplicates_tops_and_preserves_scalar_baseline(self) -> None:
        rows = [
            {
                "design_kind": "vq_partial_tile",
                "method": "direct_plus_selector",
                "codebook_sha256_16": "abc",
                "vector_dim": "16",
                "reuse_rows": "32",
                "top_module": "vq_top",
            },
            {
                "design_kind": "vq_partial_tile",
                "method": "direct_plus_selector",
                "codebook_sha256_16": "abc",
                "vector_dim": "16",
                "reuse_rows": "32",
                "top_module": "vq_top",
            },
            {
                "design_kind": "scalar_partial_tile",
                "method": "scalar_runtime_ternary",
                "codebook_sha256_16": "",
                "vector_dim": "16",
                "reuse_rows": "32",
                "top_module": "scalar_top",
            },
        ]
        selected = synthesis.select_rows(
            rows,
            {"vq_partial_tile", "scalar_partial_tile"},
            set(),
            {"abc"},
            {16},
            {32},
        )
        self.assertEqual(
            [row["top_module"] for row in selected],
            ["scalar_top", "vq_top"],
        )

    def test_comparison_marks_area_break_even(self) -> None:
        rows = [
            {
                "design_kind": "scalar_partial_tile",
                "method": "scalar_runtime_ternary",
                "vector_dim": "16",
                "reuse_rows": "32",
                "clock_period_ns": "2.0",
                "total_cell_area": "1000",
                "critical_path_ns": "1.5",
                "synth_status": "PASS",
            },
            {
                "design_kind": "vq_partial_tile",
                "method": "width_aware_cse_plus_selector",
                "vector_dim": "16",
                "reuse_rows": "32",
                "clock_period_ns": "2.0",
                "total_cell_area": "800",
                "critical_path_ns": "1.8",
                "synth_status": "PASS",
            },
        ]
        synthesis.add_comparisons(rows)
        self.assertTrue(rows[1]["area_break_even_pass"])
        self.assertAlmostEqual(rows[1]["area_reduction_vs_scalar_pct"], 20.0)
        self.assertAlmostEqual(rows[1]["delay_change_vs_scalar_pct"], 20.0)

    def test_generated_warning_classifier_rejects_cross_lane_alias(self) -> None:
        row = {
            "design_kind": "codebook_engine",
            "partial_width": "4",
            "codebook_size": "2",
            "vector_dim": "2",
            "x_width": "8",
            "rtl_file": "unused.sv",
        }
        log = (
            "Warning: In design 'x', output port 'o_partial_flat[4]' "
            "is connected directly to output port 'o_partial_flat[3]'. "
            "(LINT-31)\n"
        )
        result = synthesis.classify_generated_output_warnings(
            log, row, Path.cwd()
        )
        self.assertFalse(result["generated_output_warning_expected"])
        self.assertEqual(
            result["generated_output_warning_classification"],
            "cross_lane_output_alias",
        )

    def test_generated_warning_classifier_accepts_proven_codebook_bit_sharing(
        self,
    ) -> None:
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary).resolve()
            source = root / "engine.sv"
            source.write_text(
                "\n".join(
                    [
                        "// codebook_sha256_16=abc123",
                        "module engine;",
                        "assign o_partial_flat[0*PW +: PW] = $unsigned(sum_0);",
                        "assign o_partial_flat[1*PW +: PW] = $unsigned(sum_1);",
                        "endmodule",
                    ]
                ),
                encoding="ascii",
            )
            row = {
                "design_kind": "codebook_engine",
                "top_module": "engine",
                "partial_width": "4",
                "codebook_size": "2",
                "vector_dim": "2",
                "x_width": "8",
                "codebook_sha256_16": "abc123",
                "rtl_file": "engine.sv",
            }
            log = "\n".join(
                [
                    "Warning: In design 'engine_XW8_PW4', output port "
                    "'o_partial_flat[4]' is connected directly to output port "
                    "'o_partial_flat[0]'. (LINT-31)",
                    "Warning: In design 'engine_XW8_PW4', input port "
                    "'i_x_flat[0]' is connected directly to output port "
                    "'o_partial_flat[4]'. (LINT-29)",
                ]
            )
            result = synthesis.classify_generated_output_warnings(
                log, row, root
            )
        self.assertTrue(result["generated_output_warning_expected"])
        self.assertEqual(
            result["generated_output_warning_classification"],
            "audited_codebook_bit_sharing_and_complete_zero_lanes",
        )
        self.assertEqual(result["generated_input_feedthrough_count"], 1)

    def test_generated_warning_classifier_accepts_concrete_width_zero_lane(
        self,
    ) -> None:
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary).resolve()
            source = root / "width.sv"
            source.write_text(
                "\n".join(
                    [
                        "wire signed [12:0] wc_sum_r0_zero = '0;",
                        "assign o_partial_flat[0*PW +: PW] = "
                        "$unsigned($signed(wc_sum_r0_zero));",
                    ]
                ),
                encoding="ascii",
            )
            row = {
                "design_kind": "codebook_engine",
                "partial_width": "13",
                "codebook_size": "1",
                "rtl_file": "width.sv",
            }
            lint52 = "\n".join(
                "Warning: output port 'o_partial_flat"
                f"[{bit}]' is connected directly to 'logic 0'. (LINT-52)"
                for bit in range(13)
            )
            result = synthesis.classify_generated_output_warnings(
                lint52, row, root
            )
        self.assertTrue(result["generated_output_warning_expected"])
        self.assertEqual(
            result["generated_output_warning_classification"],
            "same_lane_aliases_and_complete_zero_lanes",
        )

    def test_vq_hierarchy_classifier_accepts_only_audited_pruning(self) -> None:
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary).resolve()
            for name in ("engine.sv", "selector.sv", "top.sv"):
                (root / name).write_text("module x; endmodule\n", encoding="ascii")
            row = {
                "design_kind": "vq_partial_tile",
                "top_module": "top",
                "codebook_size": "4",
                "partial_width": "3",
                "reuse_rows": "2",
                "rtl_file": "engine.sv,selector.sv,top.sv",
            }
            log = "\n".join(
                [
                    "Warning: In design 'engine_XW8_PW3', port "
                    "'o_partial_flat[11]' is not connected to any nets. "
                    "(LINT-28)",
                    "Warning: In design 'top', the same net is connected to "
                    "more than one pin on submodule 'u_selector'. (LINT-33)",
                    "Warning: /tmp/selector.sv:12: DEFAULT branch of CASE "
                    "statement cannot be reached. (ELAB-311)",
                    "Warning: /tmp/selector.sv:20: DEFAULT branch of CASE "
                    "statement cannot be reached. (ELAB-311)",
                    "Warning: Verilog writer has added 1 nets to module top "
                    "using SYNOPSYS_UNCONNECTED_ as prefix. Please rename. "
                    "(VO-11)",
                ]
            )
            result = synthesis.classify_vq_hierarchy_warnings(
                log, row, root
            )
        self.assertTrue(result["vq_hierarchy_warning_expected"])
        self.assertEqual(
            result["vq_hierarchy_warning_classification"],
            "audited_child_output_pruning",
        )

    def test_vq_hierarchy_classifier_rejects_top_output_pruning(self) -> None:
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary).resolve()
            for name in ("engine.sv", "selector.sv", "top.sv"):
                (root / name).write_text("module x; endmodule\n", encoding="ascii")
            row = {
                "design_kind": "vq_partial_tile",
                "top_module": "top",
                "codebook_size": "4",
                "partial_width": "3",
                "reuse_rows": "2",
                "rtl_file": "engine.sv,selector.sv,top.sv",
            }
            log = (
                "Warning: In design 'top', port 'o_partial_flat[0]' is not "
                "connected to any nets. (LINT-28)"
            )
            result = synthesis.classify_vq_hierarchy_warnings(
                log, row, root
            )
        self.assertFalse(result["vq_hierarchy_warning_expected"])

    def test_selector_classifier_accepts_only_lane_sign_extension(self) -> None:
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary).resolve()
            for name in ("engine.sv", "selector.sv", "top.sv"):
                (root / name).write_text("module x; endmodule\n", encoding="ascii")
            row = {
                "design_kind": "vq_partial_tile",
                "top_module": "top",
                "partial_width": "4",
                "reuse_rows": "2",
                "rtl_file": "engine.sv,selector.sv,top.sv",
            }
            log = "\n".join(
                [
                    "Warning: In design 'selector_PW4', output port "
                    "'o_selected_flat[3]' is connected directly to output "
                    "port 'o_selected_flat[2]'. (LINT-31)",
                    "Warning: In design 'selector_PW4', output port "
                    "'o_selected_flat[7]' is connected directly to output "
                    "port 'o_selected_flat[6]'. (LINT-31)",
                ]
            )
            result = synthesis.classify_selector_output_warnings(
                log, row, root
            )
        self.assertTrue(result["selector_output_warning_expected"])
        self.assertEqual(
            result["selector_output_warning_classification"],
            "audited_lane_sign_extension",
        )

    def test_selector_classifier_rejects_cross_lane_alias(self) -> None:
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary).resolve()
            for name in ("engine.sv", "selector.sv", "top.sv"):
                (root / name).write_text("module x; endmodule\n", encoding="ascii")
            row = {
                "design_kind": "vq_partial_tile",
                "top_module": "top",
                "partial_width": "4",
                "reuse_rows": "1",
                "rtl_file": "engine.sv,selector.sv,top.sv",
            }
            log = (
                "Warning: In design 'selector_PW4', output port "
                "'o_selected_flat[3]' is connected directly to output port "
                "'o_selected_flat[0]'. (LINT-31)"
            )
            result = synthesis.classify_selector_output_warnings(
                log, row, root
            )
        self.assertFalse(result["selector_output_warning_expected"])


if __name__ == "__main__":
    unittest.main()
