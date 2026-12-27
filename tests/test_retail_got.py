"""Pure-Python regression fixtures for pinned GOT context generation."""

import copy
import json
import struct
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from tools import retail_got as got
from tools.elf import ElfFile, Section, Symbol
from tools.project import Relocation, digest


def section(index, name, address, offset, size, flags=3):
    return Section(index, name, 1, flags, address, offset, size, 0, 0, 4, 0)


def fixture():
    data = bytearray(512)
    struct.pack_into("<III", data, 20, 0xe28fca01, 0xe28cceff, 0xe5bcf000)
    struct.pack_into("<IIIIII", data, 128, 0x2000, 0, 0, 0x1000, 0x4000, 0)
    struct.pack_into("<I", data, 192, 0x12345678)
    elf = ElfFile("retail.so", bytes(data), 3, 40, 0, 0x5000000)
    elf.sections = [section(0, "", 0, 0, 0, 0), section(1, ".plt", 0x1000, 0, 32, 6),
                    section(2, ".dynamic", 0x2000, 64, 8), section(3, ".got", 0x3000, 128, 24),
                    section(4, ".data.rel.ro", 0x4000, 192, 4)]
    elf.symbols = [Symbol("", 0, 0, 0, 0, 0, ".dynsym"),
                   Symbol("imported_fn", 0, 0, 0x12, 0, 0, ".dynsym"),
                   Symbol("imported_data", 0, 0, 0x11, 0, 0, ".dynsym"),
                   Symbol("imported_fn", 0, 0, 0x12, 0, 0),
                   Symbol("observed", 0x4000, 4, 0x11, 0, 4),
                   Symbol("imported_data", 0, 0, 0x11, 0, 0),
                   Symbol("_GLOBAL_OFFSET_TABLE_", 0x3000, 0, 1, 2, 0xfff1)]
    elf.test_relocations = [Relocation(".rel.plt", ".dynsym", None, 0x300c, 22, 1, None),
                            Relocation(".rel.dyn", ".dynsym", None, 0x3010, 23, 0, None),
                            Relocation(".rel.dyn", ".dynsym", None, 0x3014, 21, 2, None)]
    elf.needed_libraries = lambda: ["test.so"]
    selected = ElfFile("constructor.o", b"selected", 1, 40, 0, 0x5000000)
    selected.symbols = [Symbol("constructor", 1, 4, 0x12, 0, 1),
                        Symbol("observed", 0, 0, 0x10, 0, 0)]
    selected.test_relocations = [Relocation(".rel.text", ".symtab", 1, 0, 26, 1, None)]
    dso = ElfFile("test.so", b"dso", 3, 40, 0, 0x4000000)
    dso.soname = lambda: "test.so"
    return elf, selected, dso


class RetailGotTests(unittest.TestCase):
    def setUp(self):
        self.retail, self.selected, self.dso = fixture()
        self.patches = [patch.object(got, "RETAIL_SHA256", digest(self.retail.data)),
                        patch.object(got, "DSO_PINS", (("test.so", digest(self.dso.data)),)),
                        patch.object(got, "relocations", side_effect=lambda elf: iter(elf.test_relocations))]
        for p in self.patches:
            p.start()
            self.addCleanup(p.stop)

    def inventory(self):
        return got.inventory(self.retail, [self.selected], [self.dso])

    def test_normalization_scans_once_per_referenced_symbol_table(self):
        class CountingSymbols(list):
            scans = 0

            def __iter__(self):
                self.scans += 1
                return super().__iter__()

        elf = self.retail
        elf.symbols = CountingSymbols(elf.symbols)
        elf.test_relocations.extend([
            Relocation(".rel.dyn", ".symtab", None, 0x3004, 2, 1, None),
            Relocation(".rel.dyn", ".symtab", None, 0x3000, 2, 2, None),
        ])
        rows = got.normalize_relocations(elf, 0x3000, 24)
        self.assertEqual(elf.symbols.scans, 2)
        self.assertEqual([(r["offset"], r["symbol_table"], r["symbol"]) for r in rows], [
            (0, ".symtab", "imported_data"), (4, ".symtab", "observed"),
            (12, ".dynsym", "imported_fn"), (16, ".dynsym", ""),
            (20, ".dynsym", "imported_data"),
        ])

    def test_normalization_reloads_changed_symbol_table_between_calls(self):
        elf = self.retail
        before = got.normalize_relocations(elf, 0x300c, 4)
        elf.symbols[1] = Symbol("replacement", 0, 0, 0x12, 0, 0, ".dynsym")
        after = got.normalize_relocations(elf, 0x300c, 4)
        self.assertEqual(before[0]["symbol"], "imported_fn")
        self.assertEqual(after[0]["symbol"], "replacement")
        del elf.symbols[:3]
        with self.assertRaisesRegex(ValueError, "invalid context relocation symbol index"):
            got.normalize_relocations(elf, 0x300c, 4)

    def test_derives_slots_imports_and_external_data_without_saved_inventory(self):
        manifest = self.inventory()
        self.assertEqual(manifest["schema_version"], 1)
        self.assertEqual(manifest["got"]["global_offset"], 16)
        self.assertEqual([r["name"] for r in manifest["global_references"]], ["observed", "imported_data"])
        self.assertEqual(manifest["plt_imports"][0]["address"], "0x1014")
        self.assertEqual(manifest["plt_imports"][0]["got_address"], "0x300c")
        self.assertEqual(manifest["external_globals"]["observed"]["sha256"], digest(bytes.fromhex("78563412")))
        self.assertEqual(manifest["credit"], {"code_bytes": 0, "data_bytes": 0, "complete_units": 0})

    def test_retail_container_filename_does_not_change_context_identity(self):
        expected = self.inventory()
        self.retail.path = "user-provided.apk"
        self.assertEqual(self.inventory(), expected)
        self.assertEqual(expected["retail"]["name"], "libGangster2.so")

    def test_rejects_retail_dso_hash_order_and_identity_tampering(self):
        self.retail.data += b"tampered"
        with self.assertRaisesRegex(ValueError, "pinned"):
            self.inventory()
        self.retail, self.selected, self.dso = fixture()
        self.dso.data += b"tampered"
        with self.assertRaisesRegex(ValueError, "pinned"):
            self.inventory()
        self.retail, self.selected, self.dso = fixture()
        self.dso.soname = lambda: "other.so"
        with self.assertRaisesRegex(ValueError, "identity/order"):
            self.inventory()
        self.dso.soname = lambda: "test.so"
        self.retail.needed_libraries = lambda: ["other.so"]
        with self.assertRaisesRegex(ValueError, "DT_NEEDED"):
            self.inventory()

    def test_rejects_holes_duplicate_and_crossing_relocations(self):
        for label in ("hole", "duplicate", "crossing"):
            with self.subTest(label=label):
                self.retail, self.selected, self.dso = fixture()
                if label == "hole":
                    self.retail.test_relocations.pop()
                elif label == "duplicate":
                    self.retail.test_relocations.append(self.retail.test_relocations[1])
                else:
                    self.retail.test_relocations.append(Relocation(".rel.dyn", ".dynsym", None, 0x2ffe, 23, 0, None))
                with self.assertRaises(ValueError):
                    self.inventory()

    def test_rejects_wrong_import_type_and_relative_symbol(self):
        self.retail.symbols[1].st_info = 0x10
        with self.assertRaisesRegex(ValueError, "import metadata"):
            self.inventory()
        self.retail, self.selected, self.dso = fixture()
        self.retail.test_relocations[1] = Relocation(".rel.dyn", ".dynsym", None, 0x3010, 23, 1, None)
        with self.assertRaisesRegex(ValueError, "symbol zero"):
            self.inventory()

    def test_rejects_ambiguous_global_values_and_duplicate_names(self):
        self.retail.symbols.append(Symbol("alias", 0x4000, 4, 0x11, 0, 4))
        with self.assertRaisesRegex(ValueError, "ambiguous global GOT"):
            self.inventory()
        self.retail, self.selected, self.dso = fixture()
        self.retail.symbols.append(copy.copy(self.retail.symbols[4]))
        with self.assertRaisesRegex(ValueError, "ambiguous.*global symbol"):
            self.inventory()

    def test_rejects_selected_preemption_and_duplicate_objects(self):
        self.selected.symbols[0].name = "imported_fn"
        with self.assertRaisesRegex(ValueError, "replace a runtime import"):
            self.inventory()
        self.retail, self.selected, self.dso = fixture()
        with self.assertRaisesRegex(ValueError, "duplicate selected object"):
            got.inventory(self.retail, [self.selected, self.selected], [self.dso])
        self.selected.symbols[0].name = "observed"
        with self.assertRaisesRegex(ValueError, "conflicts with external"):
            self.inventory()

    def test_base_record_keeps_its_original_context_pin_and_filebacked_globals(self):
        path = Path(__file__).resolve().parents[1] / "config/android-arm-got-context.json"
        manifest = json.loads(path.read_text(encoding="utf-8"))
        self.assertEqual(got.context_digest(manifest),
                         "e7f2668a3c779c07b65a3d15d18abd47a671cb0f4bbc7bb18261732ae8e85e62")
        for entry in manifest["external_globals"].values():
            self.assertIn("sha256", entry)
            self.assertNotIn("storage", entry)

    def test_metadata_preserves_thumb_weak_visibility_and_import_declarations(self):
        symbols = [Symbol("target", 0x1001, 4, 0x22, 2, 1),
                   Symbol("imported", 0, 0, 0x11, 0, 0)]
        text = got.metadata_assembly(symbols)
        self.assertIn(".weak target\n.type target, %function\n.hidden target", text)
        self.assertIn(".thumb_set target, 0x1000\n.size target, 4", text)
        self.assertIn(".global imported\n.type imported, %object", text)
        self.assertNotIn(".set imported", text)
        self.assertNotIn(".byte", text)
        self.assertNotIn(".word", text)
        symbols[1].st_value = 1
        with self.assertRaisesRegex(ValueError, "absolute value"):
            got.metadata_assembly(symbols)
        symbols[1].st_value = 0
        symbols[1].st_other = 1
        with self.assertRaisesRegex(ValueError, "internal visibility"):
            got.metadata_assembly(symbols)

    def test_deterministic_sources_and_portable_artifact_paths(self):
        with tempfile.TemporaryDirectory() as folder:
            first = got.generate_context(self.retail, [self.selected], [self.dso], Path(folder) / "first")
            second = got.generate_context(self.retail, [self.selected], [self.dso], Path(folder) / "second")
            self.assertEqual(first, second)
            self.assertEqual(json.loads((Path(folder) / "first/context-manifest.json").read_text()), first)
            for artifact in first["artifacts"].values():
                self.assertFalse(Path(artifact["path"]).is_absolute())
                self.assertEqual(digest((Path(folder) / "first" / artifact["path"]).read_bytes()), artifact["sha256"])
            early = (Path(folder) / "first/early-context.s").read_text()
            late = (Path(folder) / "first/late-context.s").read_text()
            self.assertNotIn(".set observed", early)
            self.assertIn(".set observed, 0x4000", late)
            self.assertNotIn(".set imported_data", late)
            self.assertNotIn(".global constructor", early + late)

    def replay_fixture(self, folder):
        manifest = got.generate_context(self.retail, [self.selected], [self.dso], Path(folder) / "live")
        pins = {key: value["sha256"] for key, value in manifest["artifacts"].items()}
        tables = {name: {key: value for key, value in manifest[name].items() if key != "relocations"}
                  for name in ("got", "plt")}
        return manifest, pins, tables

    def test_record_replay_needs_no_retail_and_ignores_informational_object_filename(self):
        with tempfile.TemporaryDirectory() as folder:
            manifest, pins, tables = self.replay_fixture(folder)
            self.selected.path = "different-unit.o"
            with (patch.object(got, "SOURCE_PINS", pins), patch.object(got, "TABLE_PINS", tables),
                  patch.object(got, "CONTEXT_SHA256", manifest["context_sha256"]),
                  patch.object(got, "inventory", side_effect=AssertionError("retail must not be accessed"))):
                replay = got.generate_recorded_context(manifest, [self.selected], [self.dso], Path(folder) / "replay")
            self.assertEqual(replay, manifest)
            for entry in manifest["artifacts"].values():
                self.assertEqual((Path(folder) / "live" / entry["path"]).read_bytes(),
                                 (Path(folder) / "replay" / entry["path"]).read_bytes())

    def test_record_replay_rejects_profile_flags_source_and_input_mutations(self):
        with tempfile.TemporaryDirectory() as folder:
            manifest, pins, tables = self.replay_fixture(folder)
            with (patch.object(got, "SOURCE_PINS", pins), patch.object(got, "TABLE_PINS", tables),
                  patch.object(got, "CONTEXT_SHA256", manifest["context_sha256"])):
                for label in ("version", "table", "flags", "symbol", "source_hash", "selected_hash", "dso_hash", "import"):
                    with self.subTest(label=label):
                        trial = copy.deepcopy(manifest)
                        if label == "version": trial["schema_version"] = 2
                        elif label == "table": trial["got"]["sha256"] = "0" * 64
                        elif label == "flags": trial["build_hints"]["link_flags"].append("--no-check-sections")
                        elif label == "symbol": trial["context_symbols"][0][1] = "0x1110"
                        elif label == "source_hash": trial["artifacts"]["early_metadata"]["sha256"] = "0" * 64
                        elif label == "selected_hash": trial["selected_objects"][0]["sha256"] = "0" * 64
                        elif label == "dso_hash": trial["dsos"][0]["sha256"] = "0" * 64
                        else: trial["imports"][0]["type"] = 0
                        with self.assertRaises(ValueError):
                            got.generate_recorded_context(trial, [self.selected], [self.dso], Path(folder) / label)
                        self.assertFalse((Path(folder) / label).exists())


if __name__ == "__main__":
    unittest.main()
