from __future__ import annotations

import csv
import json
import tempfile
import unittest
from pathlib import Path

from scripts.audit_synthesis_calibrated_v4 import (
    PROJECTIONS,
    audit_candidate_protocol,
)


def write_csv(path: Path, rows: list[dict[str, object]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", encoding="utf-8", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)


class AuditSynthesisCalibratedV4Test(unittest.TestCase):
    def test_base_and_candidate_final_test_counts_are_separate(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            cross = root / "cross_projection"
            cross.mkdir(parents=True)
            (cross / "suite_protocol.json").write_text(
                json.dumps(
                    {
                        "selection_uses_heldout": False,
                        "heldout_evaluation_policy": (
                            "predeclared_bases_plus_selected_correction"
                        ),
                        "predeclared_base_final_test_policy": (
                            "report_once_per_projection_not_used_for_selection"
                        ),
                        "correction_candidate_final_test_policy": (
                            "selected_operating_point_only"
                        ),
                    }
                ),
                encoding="utf-8",
            )
            write_csv(
                cross / "suite_summary.csv",
                [
                    {
                        "projection": projection,
                        "base_heldout_output_nmse": "0.001",
                    }
                    for projection in sorted(PROJECTIONS)
                ],
            )
            write_csv(
                cross / "suite_sparse_points.csv",
                [
                    {
                        "projection": "k_proj",
                        "heldout_output_nmse": "0.0006",
                        "final_test_evaluated": "True",
                        "measured_total_bpw": "1.525",
                    },
                    {
                        "projection": "q_proj",
                        "heldout_output_nmse": "",
                        "final_test_evaluated": "False",
                        "measured_total_bpw": "1.59",
                    },
                ],
            )
            write_csv(
                root
                / "low_rank_cross_projection"
                / "low_rank_cross_projection.csv",
                [
                    {
                        "final_test_evaluated": "False",
                        "heldout_output_nmse": "",
                    }
                ],
            )

            failures: list[str] = []
            result = audit_candidate_protocol(root, failures)

            self.assertEqual(failures, [])
            self.assertEqual(result["predeclared_base_final_test_reports"], 6)
            self.assertEqual(
                result["correction_candidate_final_test_evaluations"], 1
            )
            self.assertEqual(result["total_correction_candidate_rows"], 3)


if __name__ == "__main__":
    unittest.main()
