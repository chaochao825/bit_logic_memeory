import unittest

from scripts.summarize_synthesis import (
    aggregate_rows,
    build_full_layer_estimate,
    describe,
    full_layer_table,
    optimization_table,
)


class SummarizeSynthesisTest(unittest.TestCase):
    def test_describe(self):
        result = describe([-10.0, 10.0, 20.0])
        self.assertAlmostEqual(result["mean"], 20.0 / 3.0)
        self.assertEqual(result["median"], 10.0)
        self.assertAlmostEqual(result["positive_rate"], 2.0 / 3.0)

    def test_aggregate_ignores_nonpassing_rows(self):
        base = {
            "tile_m": "16",
            "method": "signed_cse",
            "total_cell_area": "90",
            "leaf_cell_count": "80",
            "critical_path_ns": "1.8",
            "total_power_mw": "0.9",
            "logic_levels": "10",
            "buffer_cell_count": "4",
            "inverter_cell_count": "6",
            "area_reduction_pct_vs_direct": "10",
            "cell_reduction_pct_vs_direct": "20",
            "delay_reduction_pct_vs_direct": "10",
            "power_reduction_pct_vs_direct": "10",
        }
        rows = [
            {**base, "synth_status": "PASS"},
            {**base, "synth_status": "FAIL"},
        ]
        aggregate = aggregate_rows(rows)
        self.assertEqual(len(aggregate), 1)
        self.assertEqual(aggregate[0]["case_count"], 1)
        self.assertEqual(
            aggregate[0]["mean_area_reduction_pct_vs_direct"],
            10.0,
        )

    def test_full_layer_estimate_preserves_negative_delta_direction(self):
        probe_rows = [
            {
                "synth_status": "PASS",
                "method": "direct",
                "total_cell_area": "100",
                "leaf_cell_count": "80",
                "critical_path_ns": "2",
                "total_power_mw": "1.5",
            }
        ]
        metadata = {
            "model_id": "example",
            "tensor_key": "layer.weight",
            "tensor_shape": [2560, 2560],
            "shape": [1, 2560],
        }
        aggregate = [
            {
                "tile_m": 16,
                "method": "signed_cse",
                "mean_area_reduction_pct_vs_direct": -3.0,
                "mean_cell_reduction_pct_vs_direct": -4.0,
                "mean_delay_reduction_pct_vs_direct": 10.0,
                "mean_power_reduction_pct_vs_direct": -5.0,
            }
        ]
        rows = build_full_layer_estimate(probe_rows, metadata, aggregate)
        self.assertEqual(len(rows), 2)
        self.assertEqual(rows[0]["estimated_full_layer_cell_area"], 256000.0)
        self.assertEqual(rows[1]["estimated_full_layer_cell_area"], 263680.0)
        self.assertEqual(rows[1]["estimated_full_layer_cell_count"], 212992.0)
        self.assertAlmostEqual(
            rows[1]["estimated_full_layer_vectorless_power_mw"],
            4032.0,
        )
        self.assertAlmostEqual(rows[1]["logic_only_delay_lower_bound_ns"], 1.8)
        self.assertIn("heuristic", rows[1]["claim_boundary"])

    def test_optimization_table_uses_mapped_structure_metrics(self):
        table = optimization_table(
            [
                {
                    "tile_m": 8,
                    "method": "signed_cse",
                    "mean_logic_levels": 33,
                    "mean_buffer_cell_count": 310.5,
                    "mean_inverter_cell_count": 2271.5,
                }
            ]
        )
        self.assertIn("| 8 | signed_cse | 33.00 | 310.50 | 2271.50 |", table)

    def test_full_layer_table_labels_estimates(self):
        table = full_layer_table(
            [
                {
                    "method": "direct",
                    "estimated_full_layer_cell_area": 1000,
                    "estimated_full_layer_cell_count": 800,
                    "estimated_full_layer_vectorless_power_mw": 12.5,
                    "logic_only_delay_lower_bound_ns": 1.75,
                }
            ]
        )
        self.assertIn("| direct | 1000.000 | 800 | 12.500 mW | 1.750 ns |", table)


if __name__ == "__main__":
    unittest.main()
