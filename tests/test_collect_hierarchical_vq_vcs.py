from __future__ import annotations

import sys
import unittest
from pathlib import Path


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import collect_hierarchical_vq_vcs as collect


class CollectHierarchicalVqVcsTest(unittest.TestCase):
    def test_summary_parser_extracts_counts(self) -> None:
        parsed = collect.parse_sim_summary(
            "SIM_SUMMARY PASS tests=25 comparisons=800"
        )
        self.assertEqual(parsed["summary_status"], "PASS")
        self.assertEqual(parsed["tests"], 25)
        self.assertEqual(parsed["comparisons"], 800)

    def test_missing_summary_is_explicit(self) -> None:
        parsed = collect.parse_sim_summary("simulation ended")
        self.assertEqual(parsed["summary_status"], "")
        self.assertEqual(parsed["tests"], "")


if __name__ == "__main__":
    unittest.main()
