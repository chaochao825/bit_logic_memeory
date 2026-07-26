from __future__ import annotations

import json
import sys
import tempfile
import unittest
from pathlib import Path


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import run_chisel_hvq_yosys_sweep as sweep


class ChiselHvqYosysSweepTest(unittest.TestCase):
    def test_load_project_requires_exact_three_top_source_closure(self) -> None:
        status = {
            "direct_top": "Direct",
            "hybrid_top": "Hybrid",
            "exact_residual_top": "Exact",
            "testbench_top": "tb",
        }
        with tempfile.TemporaryDirectory() as directory:
            project = Path(directory)
            (project / "results").mkdir()
            (project / "generated" / "rtl").mkdir(parents=True)
            (project / "generated" / "tb").mkdir(parents=True)
            (project / "results" / "flow_status.json").write_text(
                json.dumps(status), encoding="utf-8"
            )
            for name in ("Direct", "Hybrid", "Exact"):
                (project / "generated" / "rtl" / f"{name}.sv").write_text(
                    f"module {name}; endmodule\n", encoding="ascii"
                )
            (project / "generated" / "tb" / "tb.sv").write_text(
                "module tb; endmodule\n", encoding="ascii"
            )
            loaded, sources, testbench = sweep.load_project(project)
        self.assertEqual(loaded["testbench_top"], "tb")
        self.assertEqual(set(sources), set(sweep.ROLES))
        self.assertEqual(testbench.name, "tb.sv")

    def test_tool_environment_sets_verilator_root(self) -> None:
        env = sweep.tool_environment(Path("D:/tools/oss"))
        self.assertTrue(env["VERILATOR_ROOT"].replace("\\", "/").endswith("share/verilator"))
        self.assertTrue(env["YOSYSHQ_ROOT"].endswith(("/", "\\")))


if __name__ == "__main__":
    unittest.main()
