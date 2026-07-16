from __future__ import annotations

import sys
import unittest
from pathlib import Path


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import run_vq_yosys_analysis as analysis


class RunVqYosysAnalysisTest(unittest.TestCase):
    def test_summarizes_generic_netlist(self) -> None:
        result = analysis.summarize_module(
            {
                "ports": {
                    "a": {"bits": [1, 2]},
                    "y": {"bits": [3]},
                },
                "netnames": {
                    "a": {"bits": [1, 2]},
                    "y": {"bits": [3]},
                },
                "cells": {
                    "n0": {"type": "$_NOT_"},
                    "n1": {"type": "$_MUX_"},
                    "n2": {"type": "$_XOR_"},
                },
            }
        )
        self.assertEqual(result["generic_cell_count"], 3)
        self.assertEqual(result["not_cell_count"], 1)
        self.assertEqual(result["mux_cell_count"], 1)
        self.assertEqual(result["xor_xnor_cell_count"], 1)
        self.assertEqual(result["port_bits"], 3)

    def test_adds_chisel_python_comparison(self) -> None:
        rows = [
            {"design_id": "python_direct", "generic_cell_count": 100},
            {"design_id": "chisel_direct", "generic_cell_count": 110},
        ]
        analysis.add_comparisons(rows)
        self.assertEqual(rows[1]["matched_python_generic_cells"], 100)
        self.assertAlmostEqual(
            rows[1]["generic_cell_change_vs_python_pct"],
            10.0,
        )


if __name__ == "__main__":
    unittest.main()
