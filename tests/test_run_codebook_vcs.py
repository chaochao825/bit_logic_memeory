from __future__ import annotations

import json
import sys
import tempfile
import unittest
from pathlib import Path


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import run_codebook_vcs as vcs


class RunCodebookVcsTest(unittest.TestCase):
    def write_source(self, path: Path, module: str) -> None:
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(f"module {module}; endmodule\n", encoding="ascii")

    def test_discovers_python_and_chisel_cases(self) -> None:
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            self.write_source(
                root / "rtl" / "codebook_direct" / "direct.sv",
                "direct_mod",
            )
            self.write_source(
                root / "rtl" / "codebook_signed_cse" / "cse.sv",
                "cse_mod",
            )
            self.write_source(
                root / "rtl" / "codebook_signed_cse" / "width.sv",
                "width_mod",
            )
            python_tb = root / "sim" / "vq_codebook" / "tb_case.sv"
            python_tb.parent.mkdir(parents=True)
            python_tb.write_text(
                "\n".join(
                    [
                        "module tb_case;",
                        "localparam integer K = 4;",
                        "direct_mod u_direct ();",
                        "cse_mod u_cse ();",
                        "width_mod u_width ();",
                        'initial $display("SIM_SUMMARY PASS tests=%0d", 3);',
                        "endmodule",
                    ]
                ),
                encoding="ascii",
            )

            chisel_rtl = root / "chisel_vq_codebook" / "generated" / "rtl"
            self.write_source(chisel_rtl / "d.sv", "chisel_direct")
            self.write_source(chisel_rtl / "c.sv", "chisel_cse")
            self.write_source(chisel_rtl / "s.sv", "chisel_selector")
            chisel_tb = (
                root
                / "chisel_vq_codebook"
                / "generated"
                / "tb"
                / "tb_chisel_vq_case.sv"
            )
            chisel_tb.parent.mkdir(parents=True)
            chisel_tb.write_text(
                "\n".join(
                    [
                        "module tb_chisel_vq_case;",
                        "localparam integer K = 4;",
                        "localparam integer R = 3;",
                        "chisel_direct u_direct ();",
                        "chisel_cse u_cse ();",
                        "chisel_selector u_selector ();",
                        'initial $display("SIM_SUMMARY PASS tests=2 '
                        'comparisons=%0d", comparisons);',
                        "endmodule",
                    ]
                ),
                encoding="ascii",
            )

            cases = vcs.discover_cases(root, {"python", "chisel"})

        self.assertEqual(len(cases), 2)
        by_kind = {case.implementation: case for case in cases}
        self.assertEqual(by_kind["python_generated"].expected_tests, 3)
        self.assertEqual(
            by_kind["python_generated"].expected_comparisons,
            36,
        )
        self.assertEqual(by_kind["chisel"].expected_tests, 2)
        self.assertEqual(by_kind["chisel"].expected_comparisons, 22)

    def test_collect_run_keeps_functional_pass_separate_from_warnings(self) -> None:
        with tempfile.TemporaryDirectory() as temporary:
            run_dir = Path(temporary) / "run"
            run_dir.mkdir()
            payload = {
                "results": [
                    {
                        "execution": {
                            "returncode": 0,
                            "error_markers": 0,
                            "warning_markers": 2,
                            "stdout_tail": (
                                "SIM_SUMMARY PASS tests=2 comparisons=22"
                            ),
                        },
                        "analysis": {"has_pass_marker": True},
                    }
                ]
            }
            (run_dir / "payload.json").write_text(
                json.dumps(payload),
                encoding="utf-8",
            )
            case = vcs.ValidationCase(
                suite_id="case",
                implementation="chisel",
                testbench=Path("tb.sv"),
                testbench_top="tb",
                top_module="dut",
                sources=(Path("dut.sv"),),
                expected_tests=2,
                expected_comparisons=22,
            )
            row = vcs.collect_run(
                case,
                run_dir,
                0,
                "169",
                "vq/dut.sv",
                "vq/tb.sv",
            )

        self.assertEqual(row["functional_status"], "PASS")
        self.assertEqual(row["validation_status"], "WARN")
        self.assertEqual(row["reported_comparisons"], 22)

    def test_collect_run_publishes_repo_relative_paths(self) -> None:
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary).resolve()
            run_dir = root / "eda" / "run"
            run_dir.mkdir(parents=True)
            (run_dir / "payload.json").write_text(
                json.dumps(
                    {
                        "results": [
                            {
                                "execution": {
                                    "returncode": 0,
                                    "error_markers": 0,
                                    "warning_markers": 0,
                                },
                                "analysis": {"has_pass_marker": True},
                            }
                        ]
                    }
                ),
                encoding="utf-8",
            )
            case = vcs.ValidationCase(
                suite_id="case",
                implementation="python_generated",
                testbench=root / "sim" / "tb.sv",
                testbench_top="tb",
                top_module="dut",
                sources=(root / "rtl" / "dut.sv",),
                expected_tests=1,
                expected_comparisons=1,
            )
            row = vcs.collect_run(
                case,
                run_dir,
                0,
                "169",
                "vq/dut.sv",
                "vq/tb.sv",
                "SIM_SUMMARY PASS tests=1 comparisons=1",
                repo_root=root,
            )

        self.assertEqual(row["testbench"], "sim/tb.sv")
        self.assertEqual(row["rtl_sources"], "rtl/dut.sv")

    def test_updates_python_generation_manifest(self) -> None:
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            results = root / "results"
            results.mkdir()
            (results / "codebook_rtl_generation.csv").write_text(
                "testbench,status\n"
                "sim/vq_codebook/tb_case.sv,GENERATED_NOT_SIMULATED\n",
                encoding="ascii",
            )
            vcs.update_python_generation_status(
                root,
                [
                    {
                        "suite_id": "python_case",
                        "implementation": "python_generated",
                        "functional_status": "PASS",
                        "validation_status": "WARN",
                        "eda_run_id": "run-id",
                        "expected_comparisons": 12,
                    }
                ],
            )
            rows = (results / "codebook_rtl_generation.csv").read_text(
                encoding="utf-8"
            )

        self.assertIn("VCS_PASS", rows)
        self.assertIn("GENERATED_NOT_SIMULATED", rows)
        self.assertIn("run-id", rows)


if __name__ == "__main__":
    unittest.main()
