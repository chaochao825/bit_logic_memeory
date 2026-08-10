from __future__ import annotations

import sys
import unittest
from pathlib import Path


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import build_system_boundary_accounting as accounting


class BuildSystemBoundaryAccountingTests(unittest.TestCase):
    def test_hardwire_uses_not_applicable_bpw_and_zero_runtime_stream(self) -> None:
        lossless = []
        etpq = {}
        ppl = []
        for projection, scenario, gate in (
            ("q_proj", "q_only", "FAIL"),
            ("k_proj", "k_only", "FAIL"),
            ("v_proj", "v_only", "PASS"),
        ):
            for codec, total_bytes, bpw in (
                ("per_row_enumerative", 80, 1.25),
                ("row_cluster_rans_k16", 82, 1.28125),
            ):
                lossless.append(
                    {
                        "projection": projection,
                        "source_kind": "real",
                        "status": "PASS",
                        "codec": codec,
                        "weight_count": "512",
                        "total_bytes": str(total_bytes),
                        "total_bpw": str(bpw),
                    }
                )
            etpq[projection] = {
                "weight_count": "512",
                "total_bytes": "64",
                "total_bpw": "1.0",
            }
            ppl.extend(
                {
                    "scenario": scenario,
                    "quality_gate_status": gate,
                }
                for _ in range(2)
            )
        ppl.extend(
            {"scenario": "qkv_joint", "quality_gate_status": "FAIL"}
            for _ in range(2)
        )
        rows = accounting.build_rows(lossless, etpq, ppl)
        hardwired = next(
            row
            for row in rows
            if row["scope"] == "qkv_aggregate"
            and row["representation"] == "direct_hardwired_topology"
        )
        self.assertEqual(hardwired["runtime_weight_stream_bytes"], 0.0)
        self.assertEqual(hardwired["complete_bpw"], "not_applicable")
        etpq_joint = next(
            row
            for row in rows
            if row["scope"] == "qkv_aggregate"
            and row["representation"] == "entropy_task_pq_c0"
        )
        self.assertEqual(etpq_joint["quality_gate"], "FAIL")


if __name__ == "__main__":
    unittest.main()
