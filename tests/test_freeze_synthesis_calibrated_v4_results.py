import csv
import json
import tempfile
import unittest
from pathlib import Path

from scripts.freeze_synthesis_calibrated_v4_results import (
    assert_portable,
    freeze_results,
    portable_uri,
)


class FreezeSynthesisCalibratedV4ResultsTest(unittest.TestCase):
    def test_portable_uri_recognizes_external_roots(self) -> None:
        self.assertEqual(
            portable_uri(
                "/home/wangmeiqi/bit_logic_memory/work/"
                "synthesis_calibrated_vq_v4_noleak/cross_projection/a.csv"
            ),
            "external://v4-work/cross_projection/a.csv",
        )
        self.assertEqual(
            portable_uri(
                r"E:\repo\work\synthesis_calibrated_vq_v4_noleak\a.json"
            ),
            "external://v4-work/a.json",
        )
        self.assertEqual(
            portable_uri(
                r"E:\eda_flow\results\20260727-001345-run"
            ),
            "external://eda-archive/20260727-001345-run",
        )
        self.assertEqual(
            portable_uri("work/vq_phase_a_extended/blocks/a.npz"),
            "external://repo-work/vq_phase_a_extended/blocks/a.npz",
        )

    def test_freeze_is_structured_and_text_only(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            source = root / "source"
            output = root / "output"
            (source / "nested").mkdir(parents=True)
            (source / "logs").mkdir()
            (source / "payload.npz").write_bytes(b"binary")
            (source / "logs" / "run.md").write_text("/home/private/log\n")
            (source / "nested" / "protocol.json").write_text(
                json.dumps(
                    {
                        "stream": (
                            "/home/wangmeiqi/bit_logic_memory/work/"
                            "synthesis_calibrated_vq_v4_noleak/streams/a.bin"
                        ),
                        "rate": 1.25,
                    }
                ),
                encoding="utf-8",
            )
            with (source / "points.csv").open(
                "w", encoding="utf-8", newline=""
            ) as handle:
                writer = csv.DictWriter(handle, fieldnames=["path", "nmse"])
                writer.writeheader()
                writer.writerow(
                    {
                        "path": r"E:\repo\work\synthesis_calibrated_vq_v4_noleak\x.bin",
                        "nmse": "0.001",
                    }
                )

            written = freeze_results(source, output)

            self.assertEqual(len(written), 2)
            self.assertFalse((output / "payload.npz").exists())
            self.assertFalse((output / "logs" / "run.md").exists())
            protocol = json.loads(
                (output / "nested" / "protocol.json").read_text(encoding="utf-8")
            )
            self.assertEqual(
                protocol["stream"], "external://v4-work/streams/a.bin"
            )
            with (output / "points.csv").open(encoding="utf-8") as handle:
                row = next(csv.DictReader(handle))
            self.assertEqual(row["path"], "external://v4-work/x.bin")
            self.assertEqual(row["nmse"], "0.001")
            assert_portable(output)


if __name__ == "__main__":
    unittest.main()
