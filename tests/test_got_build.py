"""Pinned DSO discovery, input snapshots and metadata objects; no compiler or linker."""

import copy
import os
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

from tools import got_build
from tools.elf import ElfFile, Section, Symbol, SHN_ABS
from tools.project import digest


def section(index, name, size=0, flags=0):
    return Section(index, name, 1, flags, 0, 0, size, 0, 0, 4, 0)


class GotBuildTests(unittest.TestCase):
    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.root = Path(directory.name).resolve()
        self.pins = tuple((name, digest(name.encode())) for name in
                          ("libc.so", "libGLESv2.so", "libGLESv1_CM.so", "libstdc++.so",
                           "libm.so", "libdl.so", "liblog.so"))
        pins = patch.object(got_build.retail_got, "DSO_PINS", self.pins)
        pins.start()
        self.addCleanup(pins.stop)

    def dsos(self, directory):
        directory.mkdir(parents=True)
        for name, _ in self.pins:
            (directory / name).write_bytes(name.encode())
        return [directory / name for name, _ in self.pins]

    def test_default_ndk_dso_discovery(self):
        expected = self.dsos(self.root / "ndk/build/platforms/android-8/arch-arm/usr/lib")
        compiler = self.root / "ndk/build/prebuilt/windows/arm-eabi-4.4.0/bin/arm-eabi-gcc.exe"
        with patch.object(got_build.os, "environ", {**os.environ, "MIAMI_GOT_DSO_DIR": ""}):
            self.assertEqual(got_build._dsos(compiler), expected)
            with self.assertRaisesRegex(ValueError, "cannot locate pinned"):
                got_build._dsos(self.root / "elsewhere/arm-eabi-gcc.exe")

    def test_override_directory_never_bypasses_the_dso_pins(self):
        expected = self.dsos(self.root / "dsos")
        with patch.object(got_build.os, "environ",
                          {**os.environ, "MIAMI_GOT_DSO_DIR": str(self.root / "dsos")}):
            self.assertEqual(got_build._dsos(Path("unused")), expected)
            expected[0].write_bytes(b"wrong")
            with self.assertRaisesRegex(ValueError, "pinned DSO"):
                got_build._dsos(Path("unused"))
            expected[0].unlink()
            with self.assertRaisesRegex(ValueError, "pinned DSO"):
                got_build._dsos(Path("unused"))

    def test_changed_or_missing_input_rejects_its_snapshot(self):
        path = self.root / "selected.o"
        path.write_bytes(b"selected object")
        snapshot = got_build._hashes([path])
        self.assertEqual(snapshot, {str(path): digest(b"selected object")})
        got_build._unchanged(snapshot)
        path.write_bytes(b"changed")
        with self.assertRaisesRegex(ValueError, "input changed"):
            got_build._unchanged(snapshot)
        path.unlink()
        with self.assertRaisesRegex(ValueError, "input changed"):
            got_build._unchanged(snapshot)

    def test_missing_tool_rejects(self):
        with patch.object(got_build.shutil, "which", return_value=None), \
             self.assertRaisesRegex(ValueError, "missing ARM tool"):
            got_build._binary("ld")

    def test_metadata_allocation_identity_order_and_import_values(self):
        rows = [["runtime", "0x0", 0, 1, 2, 0, True], ["global", "0x9000", 4, 1, 1, 0, False]]
        good = ElfFile("context.o", b"", e_type=1, e_machine=40, e_flags=0x05000000, sections=[section(0, "")],
                       symbols=[Symbol("runtime", 0, 0, 0x12, 0, 0), Symbol("global", 0x9000, 4, 0x11, 0, SHN_ABS)])

        def check(elf, expected=rows):
            with patch.object(got_build.ElfFile, "load", return_value=elf):
                got_build._metadata_object(self.root / "context.o", expected)

        check(good)
        with self.assertRaisesRegex(ValueError, "identity/order"):
            check(good, list(reversed(rows)))
        for reason, mutate in (
                ("allocates bytes", lambda e: e.sections.append(section(1, ".text", 4, 6))),
                ("identity/order", lambda e: setattr(e.symbols[1], "name", "same_value_wrong_name")),
                ("symbol count", lambda e: e.symbols.pop()),
                ("not absolute", lambda e: setattr(e.symbols[1], "st_shndx", 1)),
                ("EABI5", lambda e: setattr(e, "e_flags", 0x04000000)),
                ("", lambda e: setattr(e.symbols[0], "st_value", 8))):
            changed = copy.deepcopy(good)
            mutate(changed)
            with self.subTest(reason=reason), self.assertRaisesRegex(ValueError, reason):
                check(changed)


if __name__ == "__main__":
    unittest.main()
