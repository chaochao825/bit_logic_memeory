from __future__ import annotations

import csv
import sys
import tempfile
import unittest
from pathlib import Path

import numpy as np


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import benchmark_lossless_deployment as benchmark
import lossless_entropy_codecs as codecs


class BenchmarkLosslessDeploymentTests(unittest.TestCase):
    def test_small_row_cluster_benchmark_is_exact_and_accounts_offset_index(self) -> None:
        rng = np.random.default_rng(9)
        weights = rng.integers(-1, 2, size=(16, 32), dtype=np.int8)
        encoded = codecs.encode(weights, "row_cluster_rans_k16")
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            stream_path = root / "streams" / "row_cluster_rans_k16.blmec"
            stream_path.parent.mkdir()
            stream_path.write_bytes(encoded.stream)
            results_path = root / "lossless_codec_results.csv"
            with results_path.open("w", newline="", encoding="utf-8") as handle:
                writer = csv.DictWriter(
                    handle,
                    fieldnames=(
                        "projection",
                        "source_kind",
                        "codec",
                        "status",
                        "exact_roundtrip",
                        "rows",
                        "cols",
                        "weight_count",
                        "total_bpw",
                        "stream_path",
                    ),
                )
                writer.writeheader()
                writer.writerow(
                    {
                        "projection": "q_proj",
                        "source_kind": "real",
                        "codec": "row_cluster_rans_k16",
                        "status": "PASS",
                        "exact_roundtrip": True,
                        "rows": weights.shape[0],
                        "cols": weights.shape[1],
                        "weight_count": weights.size,
                        "total_bpw": encoded.accounting["total_bpw"],
                        "stream_path": stream_path.relative_to(root).as_posix(),
                    }
                )
            output = root / "benchmark"
            exit_code = benchmark.main(
                [
                    "--repo-root",
                    str(root),
                    "--codec-results",
                    str(results_path),
                    "--output-dir",
                    str(output),
                    "--codecs",
                    "row_cluster_rans_k16",
                    "--warmups",
                    "0",
                    "--repeats",
                    "1",
                ]
            )
            self.assertEqual(exit_code, 0)
            with (output / "lossless_deployment_benchmark.csv").open(
                newline="", encoding="utf-8"
            ) as handle:
                row = next(csv.DictReader(handle))
            self.assertEqual(row["status"], "PASS")
            self.assertEqual(row["native_access_granularity"], "row stream")
            self.assertAlmostEqual(
                float(row["optional_offset_index_bpw"]),
                32 * (weights.shape[0] + 1) / weights.size,
            )
            self.assertTrue((output / "LOSSLESS_DEPLOYMENT_BASELINE.md").exists())


if __name__ == "__main__":
    unittest.main()
