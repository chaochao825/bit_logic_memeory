from __future__ import annotations

import sys
import unittest
from pathlib import Path


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import analyze_vq_information_attribution as analysis


class AnalyzeVqInformationAttributionTest(unittest.TestCase):
    @staticmethod
    def _row(target: float, gain: float, did: float, rate: float) -> dict[str, str]:
        return {
            "projection": "q_proj",
            "null_kind": "matched_marginal_iid",
            "target_bpw": str(target),
            "real_task_pq_gain": str(gain),
            "difference_in_differences": str(did),
            "real_pq_stream_bpw": str(rate),
            "real_task_pq_stream_bpw": str(rate),
        }

    def test_representative_did_targets_keep_distinct_operating_points(self) -> None:
        rows = [
            self._row(0.75, 0.2, 0.1, 0.5),
            self._row(1.0, 0.2, 0.1, 0.5),
            self._row(1.25, 0.03, -0.01, 1.0),
            self._row(1.5, 0.03, -0.01, 1.0),
        ]
        self.assertEqual(analysis.representative_did_targets(rows), [0.75, 1.25])


if __name__ == "__main__":
    unittest.main()
