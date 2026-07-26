from __future__ import annotations

import sys
import unittest
from pathlib import Path

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import hierarchical_vq as hvq
import scan_hvq_hardware_windows as scan


class ScanHvqHardwareWindowsTest(unittest.TestCase):
    def test_scan_window_reports_exact_residual_and_routing(self) -> None:
        blocks = np.array(
            [
                [[1, 0], [1, 0]],
                [[1, -1], [1, 0]],
            ],
            dtype=np.int8,
        )
        plan = hvq.HardwiredHybridPlan(
            global_head_codebook=np.array([[1, 0]], dtype=np.int8),
            global_head_source_ids=np.array([0], dtype=np.int32),
            local_head_codebooks=(),
            local_head_source_ids=(),
            group_clusters=np.array([0, 0], dtype=np.int32),
            route_kind=np.full((2, 2), hvq.ROUTE_GLOBAL, dtype=np.int8),
            route_index=np.zeros((2, 2), dtype=np.int32),
            fallback_blocks=np.zeros_like(blocks),
            block_error=np.zeros((2, 2)),
            hamming_fraction=np.zeros((2, 2)),
            selected_source_kind=np.array([hvq.ROUTE_GLOBAL], dtype=np.int8),
            selected_source_cluster=np.array([-1], dtype=np.int32),
            selected_source_id=np.array([0], dtype=np.int32),
            selected_frequency=np.array([4]),
            selected_reuse_score=np.array([3.0]),
            max_hamming_fraction=0.5,
            distortion_type="mse",
        )
        row = scan.scan_window(
            blocks,
            plan,
            row_start=0,
            group_start=0,
            rows=2,
            groups=2,
        )
        self.assertEqual(row["hardwired_blocks"], 4)
        self.assertEqual(row["residual_nonzero_coefficients"], 1)
        self.assertEqual(row["head_fanout_square_sum"], 16)
        self.assertTrue(row["exact_reconstruction_pass"])
        self.assertEqual(row["cost_scope"], "structural_proxy_not_synthesis_ppa")


if __name__ == "__main__":
    unittest.main()
