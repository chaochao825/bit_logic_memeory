from __future__ import annotations

import sys
import unittest
from pathlib import Path


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import compare_exact_residual_to_lossless as comparison


class ExactResidualRebaselineTests(unittest.TestCase):
    def test_matches_source_and_selects_lowest_complete_rate(self) -> None:
        source = {
            "projection": "q_proj",
            "source_kind": "real",
            "source_seed": "0",
            "source_sha256_16": "abc",
        }
        exact = [
            {
                **source,
                "method": "pq",
                "exact_exact_source_reconstruction": "1.0",
                "exact_zlib_stream_bpw": "1.25",
            }
        ]
        direct = [
            {
                **source,
                "codec": "base3_zlib",
                "status": "PASS",
                "exact_roundtrip": "True",
                "total_bpw": "1.30",
            },
            {
                **source,
                "codec": "per_row_enumerative",
                "status": "PASS",
                "exact_roundtrip": "True",
                "total_bpw": "1.20",
            },
        ]
        rows = comparison.compare(exact, direct)
        self.assertEqual(rows[0]["best_direct_codec"], "per_row_enumerative")
        self.assertAlmostEqual(rows[0]["exact_zlib_vs_best_direct_bpw"], 0.05)
        self.assertFalse(rows[0]["beats_best_direct"])

    def test_rejects_nonexact_candidate(self) -> None:
        source = {
            "projection": "q_proj",
            "source_kind": "real",
            "source_seed": "0",
            "source_sha256_16": "abc",
        }
        exact = [
            {
                **source,
                "exact_exact_source_reconstruction": "0.0",
                "exact_zlib_stream_bpw": "1.0",
            }
        ]
        direct = [
            {
                **source,
                "codec": "direct",
                "status": "PASS",
                "exact_roundtrip": "True",
                "total_bpw": "1.2",
            }
        ]
        with self.assertRaises(ValueError):
            comparison.compare(exact, direct)


if __name__ == "__main__":
    unittest.main()
