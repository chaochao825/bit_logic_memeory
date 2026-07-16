from __future__ import annotations

import csv
import json
import sys
import tempfile
import unittest
from pathlib import Path


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import run_signed_cse as cse
import verify_mapping_artifacts as verify


def write_csv(path: Path, fieldnames: list[str], rows: list[dict[str, object]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)


class VerifyMappingArtifactsTest(unittest.TestCase):
    def test_repair_rehashes_final_mapping_and_result_rows(self) -> None:
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            mapping_path = root / "mapping" / "example.json"
            mapping_path.parent.mkdir(parents=True)
            mapping = {
                "method": "signed_cse",
                "shape": [2, 3],
                "mapping_sha256_16": "stale",
                "case": {"case_id": "example"},
                "weight_sha256_16": "deadbeef",
            }
            mapping_path.write_text(json.dumps(mapping), encoding="utf-8")

            analysis_path = root / "results" / "analysis.csv"
            equivalence_path = root / "results" / "equivalence.csv"
            fields = [
                "case_id",
                "tile_m",
                "method",
                "mapping_file",
                "mapping_sha256_16",
            ]
            write_csv(
                analysis_path,
                fields,
                [
                    {
                        "case_id": "example",
                        "tile_m": 8,
                        "method": "signed_cse",
                        "mapping_file": "mapping/example.json",
                        "mapping_sha256_16": "stale",
                    }
                ],
            )
            write_csv(
                equivalence_path,
                fields,
                [
                    {
                        "case_id": "example",
                        "tile_m": 8,
                        "method": "signed_cse",
                        "mapping_file": "",
                        "mapping_sha256_16": "stale",
                    }
                ],
            )

            result = verify.repair_artifacts(
                root,
                analysis_path,
                equivalence_path,
                repair=True,
            )
            self.assertEqual(result["stale_json_hashes"], 1)
            repaired = json.loads(mapping_path.read_text(encoding="utf-8"))
            expected = cse.mapping_hash(repaired)
            self.assertEqual(repaired["mapping_sha256_16"], expected)
            _, analysis_rows = verify.read_csv(analysis_path)
            _, equivalence_rows = verify.read_csv(equivalence_path)
            self.assertEqual(analysis_rows[0]["mapping_sha256_16"], expected)
            self.assertEqual(equivalence_rows[0]["mapping_sha256_16"], expected)


if __name__ == "__main__":
    unittest.main()
