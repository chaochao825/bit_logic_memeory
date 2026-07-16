from __future__ import annotations

import sys
import unittest
from pathlib import Path


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import merge_vq_results as merge


class MergeVqResultsTest(unittest.TestCase):
    def test_merge_is_sorted_and_deduplicated(self) -> None:
        rows = merge.merge_rows(
            [
                [
                    {"artifact_id": "b", "escape_fraction_requested": "0.0"},
                    {"artifact_id": "a", "escape_fraction_requested": "0.1"},
                ],
                [{"artifact_id": "b", "escape_fraction_requested": "0.0"}],
            ],
            ("artifact_id", "escape_fraction_requested"),
        )
        self.assertEqual([row["artifact_id"] for row in rows], ["a", "b"])

    def test_conflicting_duplicate_is_rejected(self) -> None:
        with self.assertRaises(ValueError):
            merge.merge_rows(
                [
                    [{"artifact_id": "a", "value": "1"}],
                    [{"artifact_id": "a", "value": "2"}],
                ],
                ("artifact_id",),
            )


if __name__ == "__main__":
    unittest.main()
