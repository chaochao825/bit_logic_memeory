from __future__ import annotations

import sys
import unittest
from pathlib import Path


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import run_synthesis_calibrated_suite as suite


class RunSynthesisCalibratedSuiteTest(unittest.TestCase):
    def test_select_quality_rate_point_uses_one_feasible_row(self) -> None:
        rows = [
            {
                "selection_output_nmse": "0.0008",
                "heldout_output_nmse": "0.00001",
                "measured_total_bpw": "1.57",
            },
            {
                "selection_output_nmse": "0.0002",
                "heldout_output_nmse": "0.00001",
                "measured_total_bpw": "1.61",
            },
            {
                "selection_output_nmse": "0.0005",
                "heldout_output_nmse": "0.5",
                "measured_total_bpw": "1.56",
            },
        ]
        selected = suite.select_quality_rate_point(rows)
        self.assertIs(selected, rows[2])

    def test_select_quality_rate_point_returns_none_when_gates_split(self) -> None:
        rows = [
            {"selection_output_nmse": "0.002", "measured_total_bpw": "1.50"},
            {"selection_output_nmse": "0.0002", "measured_total_bpw": "1.60"},
        ]
        self.assertIsNone(suite.select_quality_rate_point(rows))

    def test_heldout_values_cannot_change_operating_point_selection(self) -> None:
        rows = [
            {
                "selection_output_nmse": 5e-4,
                "heldout_output_nmse": 0.9,
                "measured_total_bpw": 1.50,
            },
            {
                "selection_output_nmse": 1e-4,
                "heldout_output_nmse": 1e-9,
                "measured_total_bpw": 1.55,
            },
        ]
        selected = suite.select_quality_rate_point(rows)
        rows[0]["heldout_output_nmse"] = 1e-12
        rows[1]["heldout_output_nmse"] = 10.0
        self.assertIs(selected, rows[0])
        self.assertIs(suite.select_quality_rate_point(rows), rows[0])

    def test_select_exact_point_prefers_smallest_stream(self) -> None:
        rows = [
            {"exact_source_reconstruction": "False", "measured_total_bpw": "1.4"},
            {"exact_source_reconstruction": "True", "measured_total_bpw": "1.55"},
            {"exact_source_reconstruction": "True", "measured_total_bpw": "1.54"},
        ]
        self.assertIs(suite.select_exact_point(rows), rows[2])


if __name__ == "__main__":
    unittest.main()
