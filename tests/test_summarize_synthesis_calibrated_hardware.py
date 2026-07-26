from __future__ import annotations

import json
import sys
import tempfile
import unittest
from pathlib import Path


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import summarize_synthesis_calibrated_hardware as summary


class SummarizeSynthesisCalibratedHardwareTest(unittest.TestCase):
    def test_parses_yosys_design_statistics(self) -> None:
        payload = {
            "design": {
                "num_cells": 12,
                "num_wires": 9,
                "num_wire_bits": 42,
                "num_cells_by_type": {
                    "$_MUX_": 2,
                    "$_XOR_": 3,
                    "$_SDFFE_PN0P_": 4,
                },
            }
        }
        with tempfile.TemporaryDirectory() as temporary:
            path = Path(temporary) / "stat.json"
            path.write_text(json.dumps(payload), encoding="utf-8")
            parsed = summary.parse_yosys_stat(path)
        self.assertEqual(parsed["generic_cell_count"], 12)
        self.assertEqual(parsed["mux_cell_count"], 2)
        self.assertEqual(parsed["xor_xnor_cell_count"], 3)
        self.assertEqual(parsed["sequential_cell_count"], 4)

    def test_selects_one_controlled_dc_row(self) -> None:
        rows = [
            {
                "representation": "direct",
                "compile_mode": "compile_ultra",
                "clock_period_ns": "3.0",
            },
            {
                "representation": "direct",
                "compile_mode": "compile",
                "clock_period_ns": "6.0",
            },
        ]
        selected = summary.select_dc_row(
            rows,
            representation="direct",
            compile_mode="compile",
            clock_period_ns=6.0,
        )
        self.assertEqual(selected["clock_period_ns"], "6.0")
        with self.assertRaisesRegex(ValueError, "expected one DC row"):
            summary.select_dc_row(
                rows,
                representation="missing",
                compile_mode="compile",
                clock_period_ns=6.0,
            )

    def test_relative_delta_uses_direct_as_denominator(self) -> None:
        absolute, percent = summary.relative_delta(120.0, 100.0)
        self.assertEqual(absolute, 20.0)
        self.assertAlmostEqual(percent, 20.0)

    def test_reads_powershell_utf16_tool_logs(self) -> None:
        with tempfile.TemporaryDirectory() as temporary:
            path = Path(temporary) / "sim.log"
            path.write_bytes("SIM_SUMMARY PASS\n".encode("utf-16-le"))
            self.assertIn("SIM_SUMMARY PASS", summary.read_tool_log(path))


if __name__ == "__main__":
    unittest.main()
