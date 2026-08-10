from __future__ import annotations

import sys
import tempfile
import unittest
from pathlib import Path

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import summarize_hvq_multicase_hardware as summary


class SummarizeHvqMulticaseHardwareTest(unittest.TestCase):
    def test_complete_archive_rejects_transport_stub(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            run = root / "run"
            run.mkdir()
            row = {"run_id": "run", "wrapper_returncode": 0}
            self.assertFalse(summary.complete_archive(root, row))
            (run / "payload.json").write_text("{}", encoding="utf-8")
            (run / "summary.txt").write_text("PASS", encoding="utf-8")
            (run / "remote_bundle").mkdir()
            self.assertTrue(summary.complete_archive(root, row))

    def test_nonnegative_ridge_recovers_nonnegative_direction(self) -> None:
        x = np.array([[1.0, 0.0], [0.0, 1.0], [1.0, 1.0]])
        y = np.array([2.0, 3.0, 5.0])
        coefficients = summary.fit_nonnegative_ridge(x, y, alpha=1e-9)
        self.assertTrue(np.all(coefficients >= 0.0))
        np.testing.assert_allclose(coefficients, np.array([2.0, 3.0]), atol=1e-6)


if __name__ == "__main__":
    unittest.main()
