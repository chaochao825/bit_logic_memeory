from __future__ import annotations

import sys
import unittest
from pathlib import Path


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import collect_vq_task_signals as signals


class CollectVqTaskSignalsTest(unittest.TestCase):
    def test_schedule_keeps_calibration_sequences_disjoint(self) -> None:
        schedule, calibration_sequences = signals.split_sample_schedule(
            total_samples=512,
            importance_samples=256,
            sequence_count=8,
            sequence_capacity=255,
        )
        self.assertEqual(calibration_sequences, 4)
        self.assertEqual(schedule, [64] * 8)
        self.assertEqual(sum(schedule[:calibration_sequences]), 256)
        self.assertEqual(sum(schedule[calibration_sequences:]), 256)

    def test_schedule_handles_uneven_budgets_without_context_overlap(self) -> None:
        schedule, calibration_sequences = signals.split_sample_schedule(
            total_samples=17,
            importance_samples=7,
            sequence_count=5,
            sequence_capacity=6,
        )
        self.assertEqual(sum(schedule[:calibration_sequences]), 7)
        self.assertEqual(sum(schedule[calibration_sequences:]), 10)
        self.assertLessEqual(max(schedule), 6)

    def test_schedule_rejects_impossible_capacity(self) -> None:
        with self.assertRaises(ValueError):
            signals.split_sample_schedule(
                total_samples=20,
                importance_samples=10,
                sequence_count=3,
                sequence_capacity=5,
            )

    def test_three_way_schedule_uses_disjoint_full_sequence_groups(self) -> None:
        schedule, calibration_sequences, selection_sequences = (
            signals.split_sample_schedule_three_way(
                total_samples=512,
                importance_samples=256,
                selection_samples=128,
                sequence_count=8,
                sequence_capacity=255,
            )
        )
        self.assertEqual(schedule, [64] * 8)
        self.assertEqual(calibration_sequences, 4)
        self.assertEqual(selection_sequences, 2)
        self.assertEqual(sum(schedule[:4]), 256)
        self.assertEqual(sum(schedule[4:6]), 128)
        self.assertEqual(sum(schedule[6:]), 128)

    def test_three_way_schedule_rejects_empty_test_split(self) -> None:
        with self.assertRaises(ValueError):
            signals.split_sample_schedule_three_way(
                total_samples=16,
                importance_samples=8,
                selection_samples=8,
                sequence_count=4,
                sequence_capacity=8,
            )


if __name__ == "__main__":
    unittest.main()
