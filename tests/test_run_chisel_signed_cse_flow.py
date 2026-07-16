from pathlib import Path
from tempfile import TemporaryDirectory
import unittest

import numpy as np

from scripts.run_chisel_signed_cse_flow import (
    cse_elaboration_data,
    normalize_emitted_rtl_files,
    pair_elaboration_data,
    reproducible_sbt_details,
    semantic_mapping,
    write_emitted_rtl_filelist,
)


class ChiselSignedCseFlowTest(unittest.TestCase):
    def setUp(self):
        self.w = np.asarray(
            [
                [1, 1, -1, 1],
                [-1, -1, 1, -1],
            ],
            dtype=np.int8,
        )

    def test_pair_elaboration_consumes_exact_pair_terms(self):
        mapping = {
            "tiles": [
                {
                    "row_start": 0,
                    "row_end": 2,
                    "pairs": [
                        {
                            "base_col": 0,
                            "target_col": 1,
                            "op": "COPY",
                        }
                    ],
                    "unmatched_cols": [2, 3],
                }
            ]
        }
        expressions, uses, direct = pair_elaboration_data(self.w, mapping)
        self.assertEqual(
            expressions,
            [{"id": 0, "col_i": 0, "col_j": 1, "op": "ADD"}],
        )
        self.assertEqual(uses, [[(0, 1)], [(0, -1)]])
        self.assertEqual(direct, [[(2, -1), (3, 1)], [(2, 1), (3, -1)]])

    def test_cse_elaboration_preserves_consumer_signs_and_fallback(self):
        mapping = {
            "expressions": [
                {
                    "id": 0,
                    "col_i": 2,
                    "col_j": 3,
                    "op": "SUB",
                    "consumers": [
                        {"row": 0, "sign": -1},
                        {"row": 1, "sign": 1},
                    ],
                }
            ]
        }
        expressions, uses, direct = cse_elaboration_data(self.w, mapping)
        self.assertEqual(
            expressions,
            [{"id": 0, "col_i": 2, "col_j": 3, "op": "SUB"}],
        )
        self.assertEqual(uses, [[(0, -1)], [(0, 1)]])
        self.assertEqual(direct, [[(0, 1), (1, 1)], [(0, -1), (1, -1)]])

    def test_semantic_mapping_ignores_identity_metadata(self):
        mapping = {
            "method": "example",
            "tiles": [],
            "mapping_sha256_16": "abc",
            "case": {"case_index": 0},
            "weight_sha256_16": "def",
        }
        self.assertEqual(
            semantic_mapping(mapping),
            {"method": "example", "tiles": []},
        )

    def test_emitted_filelist_contains_all_top_level_rtl(self):
        with TemporaryDirectory() as directory:
            rtl_dir = Path(directory)
            paths = [
                rtl_dir / "Signed.sv",
                rtl_dir / "Direct.sv",
                rtl_dir / "CopyNeg.sv",
            ]
            for path in paths:
                path.write_text("module x; endmodule\n", encoding="utf-8")
            filelist = write_emitted_rtl_filelist(rtl_dir, paths)
            self.assertEqual(
                filelist.read_text(encoding="utf-8"),
                "CopyNeg.sv\nDirect.sv\nSigned.sv\n",
            )

    def test_normalize_emitted_rtl_files_removes_only_trailing_blank_lines(self):
        with TemporaryDirectory() as directory:
            rtl_path = Path(directory) / "Generated.sv"
            rtl_path.write_text(
                "module Generated;\n  logic keep_space;  \nendmodule\n\n \n",
                encoding="utf-8",
            )
            self.assertEqual(normalize_emitted_rtl_files([rtl_path]), 1)
            self.assertEqual(
                rtl_path.read_text(encoding="utf-8"),
                "module Generated;\n  logic keep_space;  \nendmodule\n",
            )
            self.assertEqual(normalize_emitted_rtl_files([rtl_path]), 0)

    def test_sbt_details_are_replayable_without_ignored_log_reference(self):
        details = reproducible_sbt_details(
            ["sbt", "-batch", "runMain bitnet.EmitAll"],
            0,
            "7.11.0",
            "2.13.18",
        )
        self.assertIn('command=sbt -batch "runMain bitnet.EmitAll"', details)
        self.assertIn("sbt=1.9.9; scala=2.13.18; chisel=7.11.0", details)
        self.assertIn("raw_log=local-only", details)
        self.assertNotIn("sbt_emit.log", details)


if __name__ == "__main__":
    unittest.main()
