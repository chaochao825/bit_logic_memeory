from __future__ import annotations

import json
import sys
import tempfile
import unittest
from pathlib import Path

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import hierarchical_vq as hvq
import run_hardware_aware_pruning as pruning
import vq_core


class HardwareAwarePruningRunnerTest(unittest.TestCase):
    def test_observed_configs_reproduce_screening_attributions(self) -> None:
        payload = {
            "observed_met_timing": {
                "direct_combinational_area_per_nonzero_term_um2": 10.0,
                "proxy_terms_saved": 2.0,
                "hybrid_area_delta_um2": 80.0,
                "exact_area_delta_per_residual_coefficient_um2": 12.0,
            },
            "structural_features": {
                "hardwired_blocks": 5,
                "head_fanout_square_sum": 20,
            },
        }
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "calibration.json"
            path.write_text(json.dumps(payload), encoding="utf-8")
            configs = pruning.load_observed_configs(path)
        self.assertAlmostEqual(
            configs["observed_route_bundle"].selector_cost, 20.0
        )
        self.assertAlmostEqual(
            configs["observed_fanout_attribution"].fanout_quadratic_cost,
            5.0,
        )

    def test_screen_plan_reports_exact_residual_reconstruction(self) -> None:
        original = np.array(
            [[[1, 0]], [[1, -1]], [[1, 0]]], dtype=np.int8
        )
        plan = hvq.HardwiredHybridPlan(
            global_head_codebook=np.array([[1, 0]], dtype=np.int8),
            global_head_source_ids=np.array([0], dtype=np.int32),
            local_head_codebooks=(),
            local_head_source_ids=(),
            group_clusters=np.array([0], dtype=np.int32),
            route_kind=np.full((3, 1), hvq.ROUTE_GLOBAL, dtype=np.int8),
            route_index=np.zeros((3, 1), dtype=np.int32),
            fallback_blocks=np.zeros_like(original),
            block_error=np.array([[0.0], [1.0], [0.0]]),
            hamming_fraction=np.array([[0.0], [0.5], [0.0]]),
            selected_source_kind=np.array([hvq.ROUTE_GLOBAL], dtype=np.int8),
            selected_source_cluster=np.array([-1], dtype=np.int32),
            selected_source_id=np.array([0], dtype=np.int32),
            selected_frequency=np.array([3]),
            selected_reuse_score=np.array([2.0]),
            max_hamming_fraction=0.5,
            distortion_type="mse",
        )
        layout = vq_core.BlockLayout(
            rows=3,
            cols=2,
            vector_dim=2,
            group_count=1,
            padded_cols=2,
            valid_dims=np.array([2], dtype=np.int32),
        )
        summary, decisions = pruning.screen_plan(
            original,
            plan,
            layout,
            "unit",
            hvq.HardwareCostConfig(),
            exact_residual=True,
        )
        self.assertTrue(summary["exact_reconstruction_pass"])
        self.assertEqual(summary["exact_residual_coefficient_count"], 1)
        self.assertEqual(decisions[0]["cost_model_scope"], "structural_screening_not_ppa")


if __name__ == "__main__":
    unittest.main()
