from __future__ import annotations

import sys
import tempfile
import unittest
from pathlib import Path


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import collect_hierarchical_vq_dc as collect


class CollectHierarchicalVqDcTest(unittest.TestCase):
    def test_zero_values_are_not_replaced_by_defaults(self) -> None:
        self.assertEqual(collect._int_or(0, 7), 0)
        self.assertEqual(collect._float_or(0.0, -1.0), 0.0)
        self.assertEqual(collect._int_or("", 7), 7)
        self.assertEqual(collect._float_or(None, -1.0), -1.0)

    def test_report_parsers_extract_controlled_metrics(self) -> None:
        qor = """
        Levels of Logic: 29.000000
        Critical Path Length: 1.901994
        Critical Path Slack: 0.077865
        Critical Path Clk Period: 2.000000
        Leaf Cell Count: 5507
        Buf/Inv Cell Count: 672
        Buf Cell Count: 266
        Inv Cell Count: 406
        Combinational Area: 4618.908036
        Noncombinational Area: 1029.671949
        Cell Area: 5648.579985
        Overall Compile Wall Clock Time: 37.039326
        """
        parsed = collect.parse_qor(qor)
        self.assertEqual(parsed["logic_levels"], 29.0)
        self.assertAlmostEqual(parsed["critical_path_ns"], 1.901994)
        self.assertAlmostEqual(parsed["total_cell_area"], 5648.579985)

    def test_power_parser_is_bound_to_top_name(self) -> None:
        text = """
        design_top
          0.387 1.573 12.050 1.972 100.0
        """
        parsed = collect.parse_power(text, "design_top")
        self.assertAlmostEqual(parsed["total_power_mw"], 1.972)
        self.assertAlmostEqual(parsed["leakage_power_uw"], 12.05)

    def test_warning_id_counter_distinguishes_constant_and_unused_cells(self) -> None:
        text = "\n".join(
            [
                "Warning: output is constant. (LINT-52)",
                "Warning: output is constant. (LINT-52)",
                "Warning: cell does not drive. (LINT-1)",
            ]
        )
        self.assertEqual(collect.count_warning_id(text, "LINT-52"), 2)
        self.assertEqual(collect.count_warning_id(text, "LINT-1"), 1)

    def test_only_known_min_capacitance_artifact_is_waived(self) -> None:
        known = """
        min_capacitance
        N937 (dont_touch) 0.000100 0.000000 -0.000100 (VIOLATED)
        """
        other = """
        max_transition
        N937 (dont_touch) 0.100000 0.200000 -0.100000 (VIOLATED)
        """
        repeated_known = """
        min_capacitance
        N937 (dont_touch) 0.000100 0.000000 -0.000100 (VIOLATED)
        N938 (dont_touch) 0.000100 0.000000 -0.000100 (VIOLATED)
        """
        self.assertTrue(collect.is_known_min_capacitance_waiver(known))
        self.assertTrue(
            collect.is_known_min_capacitance_waiver(repeated_known)
        )
        self.assertFalse(collect.is_known_min_capacitance_waiver(other))
        self.assertTrue(
            collect.drc_constraints_clean_or_waived(2, 2, repeated_known)
        )
        self.assertFalse(
            collect.drc_constraints_clean_or_waived(2, 1, repeated_known)
        )

    def test_artifact_root_accepts_wrapper_and_recovered_layouts(self) -> None:
        with tempfile.TemporaryDirectory() as temporary:
            run_dir = Path(temporary)
            recovered = run_dir / "stages" / "syn" / "artifacts"
            recovered.mkdir(parents=True)
            self.assertEqual(collect.synthesis_artifact_root(run_dir), recovered)

            wrapped = (
                run_dir
                / "remote_bundle"
                / "stages"
                / "syn"
                / "artifacts"
            )
            wrapped.mkdir(parents=True)
            self.assertEqual(collect.synthesis_artifact_root(run_dir), wrapped)


if __name__ == "__main__":
    unittest.main()
