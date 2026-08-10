from __future__ import annotations

import sys
import tempfile
import unittest
from pathlib import Path


SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

import run_hvq_multicase_dc as dc


class HvqMulticaseDcTest(unittest.TestCase):
    def test_case_parser_preserves_remote_relative_source_directory(self) -> None:
        projection, project, remote = dc.parse_case(
            "k_proj=chisel/k_proj=synthesis_calibrated_vq_v3/k_proj"
        )
        self.assertEqual(projection, "k_proj")
        self.assertEqual(project, Path("chisel/k_proj"))
        self.assertEqual(remote, "synthesis_calibrated_vq_v3/k_proj")

    def test_select_new_archive_ignores_preexisting_run(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            old = root / "20260101-syn-Top-areanone"
            new = root / "20260102-syn-Top-areanone"
            old.mkdir()
            previous = {old.name}
            new.mkdir()
            (new / "payload.json").write_text("{}", encoding="utf-8")
            (new / "summary.txt").write_text("PASS\n", encoding="utf-8")
            (new / "remote_bundle").mkdir()
            selected = dc.select_new_archive(
                root, top="Top", previous=previous
            )
        self.assertEqual(selected.name, new.name)

    def test_select_new_archive_rejects_network_timeout_stub(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            stub = root / "20260102-syn-Top-areanone"
            stub.mkdir()
            (stub / "remote_output.txt").write_text(
                "Network error", encoding="utf-8"
            )
            selected = dc.select_new_archive(root, top="Top", previous=set())
        self.assertIsNone(selected)

    def test_archived_compile_command_proves_compile_ultra(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            archive = Path(directory)
            tcl_dir = (
                archive
                / "remote_bundle/stages/syn/artifacts/temp_tcl"
            )
            tcl_dir.mkdir(parents=True)
            (tcl_dir / "run.tcl").write_text(
                "set TOP_MODULE {Top}\n"
                "compile_ultra -no_autoungroup\n"
                "exit\n",
                encoding="utf-8",
            )
            command = dc.archived_compile_command(archive)
        self.assertEqual(command, "compile_ultra -no_autoungroup")
        self.assertEqual(dc.compile_mode_from_command(command), "compile_ultra")

    def test_archived_compile_command_rejects_ambiguous_tcl(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            archive = Path(directory)
            tcl_dir = (
                archive
                / "remote_bundle/stages/syn/artifacts/temp_tcl"
            )
            tcl_dir.mkdir(parents=True)
            (tcl_dir / "run.tcl").write_text(
                "compile\ncompile_ultra -no_autoungroup\n",
                encoding="utf-8",
            )
            command = dc.archived_compile_command(archive)
        self.assertEqual(command, "")
        self.assertEqual(dc.compile_mode_from_command(command), "unknown")


if __name__ == "__main__":
    unittest.main()
