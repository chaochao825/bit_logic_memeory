from __future__ import annotations

import sys
import unittest
from pathlib import Path


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import summarize_vq_pareto as summary


class SummarizeVqParetoTest(unittest.TestCase):
    def test_ppl_matching_does_not_leak_plain_vq_to_escape_rows(self) -> None:
        candidates = [
            {
                "practical_bpw": "0.75",
                "relative_ppl_increase_pct": "5.0",
            }
        ]
        plain = summary.matching_ppl_rows(
            {
                "escape_fraction_requested": "0.0",
                "practical_bpw": "0.75",
            },
            candidates,
        )
        escaped = summary.matching_ppl_rows(
            {
                "escape_fraction_requested": "0.1",
                "practical_bpw": "1.0",
            },
            candidates,
        )
        self.assertEqual(len(plain), 1)
        self.assertEqual(escaped, [])

    def test_ppl_matching_accepts_explicit_escape_identity(self) -> None:
        matched = summary.matching_ppl_rows(
            {
                "escape_fraction_requested": "0.1",
                "practical_bpw": "1.0",
            },
            [
                {
                    "escape_fraction_requested": "0.1",
                    "practical_bpw": "1.0",
                }
            ],
        )
        self.assertEqual(len(matched), 1)

    def test_best_gemv_comparison_requires_matched_shape_and_clock(self) -> None:
        scalar = [
            {
                "design_kind": "scalar_partial_tile",
                "synth_status": "WARN",
                "vector_dim": "16",
                "reuse_rows": "32",
                "clock_period_ns": "2.0",
                "total_cell_area": "1000",
                "critical_path_ns": "1.5",
            },
            {
                "design_kind": "scalar_partial_tile",
                "synth_status": "PASS",
                "vector_dim": "16",
                "reuse_rows": "64",
                "clock_period_ns": "2.0",
                "total_cell_area": "2000",
                "critical_path_ns": "1.8",
            },
        ]
        vq = [
            {
                "design_kind": "vq_partial_tile",
                "method": "direct_plus_selector",
                "synth_status": "PASS",
                "vector_dim": "16",
                "reuse_rows": "32",
                "clock_period_ns": "2.0",
                "total_cell_area": "900",
                "critical_path_ns": "1.8",
            },
            {
                "design_kind": "vq_partial_tile",
                "method": "width_aware_cse_plus_selector",
                "synth_status": "PASS",
                "vector_dim": "16",
                "reuse_rows": "64",
                "clock_period_ns": "2.0",
                "total_cell_area": "1500",
                "critical_path_ns": "1.7",
            },
            {
                "design_kind": "vq_partial_tile",
                "method": "unmatched_clock",
                "synth_status": "PASS",
                "vector_dim": "16",
                "reuse_rows": "32",
                "clock_period_ns": "1.0",
                "total_cell_area": "1",
                "critical_path_ns": "0.1",
            },
        ]
        result = summary.best_gemv_comparison(vq, scalar)
        self.assertEqual(
            result["best_vq_gemv_method"],
            "width_aware_cse_plus_selector",
        )
        self.assertEqual(result["best_vq_gemv_reuse_rows"], "64")
        self.assertAlmostEqual(
            result["vq_gemv_area_reduction_vs_scalar_pct"], 25.0
        )
        self.assertTrue(result["vq_gemv_area_break_even"])

    def test_no_matched_baseline_is_not_a_break_even(self) -> None:
        result = summary.best_gemv_comparison(
            [
                {
                    "design_kind": "vq_partial_tile",
                    "synth_status": "PASS",
                    "vector_dim": "8",
                    "reuse_rows": "8",
                    "clock_period_ns": "2.0",
                    "total_cell_area": "10",
                }
            ],
            [],
        )
        self.assertFalse(result["vq_gemv_area_break_even"])
        self.assertEqual(result["best_vq_gemv_area"], "")


if __name__ == "__main__":
    unittest.main()
