"""Focused pair, literal and loader checks for FileManager constructor verification."""

from copy import deepcopy
import json
import struct
from types import SimpleNamespace
import unittest

from tools import file_manager_constructors as file_manager
from tools.project import ROOT, digest


class FileManagerConstructorTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.record = json.loads((ROOT / file_manager.CONTEXT).read_bytes())
        cls.spec = file_manager.unit_spec(cls.record)

    def test_pair_is_closed(self):
        self.assertEqual(file_manager.validate_spec(self.spec), self.record)
        for change in (
            {"symbols": {file_manager.SELECTED[0]: self.spec["symbols"][file_manager.SELECTED[0]]}},
            {"symbols": {name: {"kind": "code", "address": "0x281cbd"} for name in file_manager.SELECTED}},
            {"flags": self.spec["flags"][:-1]},
            {"external_globals": {}},
        ):
            with self.subTest(change=change), self.assertRaisesRegex(ValueError, "closed pair"):
                file_manager.validate_spec(self.spec | change)

    def test_runtime_record_admits_the_two_measured_extents(self):
        for row in self.record["selected"].values():
            runtime = {"origin": "game", "section": ".text", "size": 328, "sha256": row["sha256"],
                       "verification": "got_linked_code", "external_functions": self.record["external_functions"],
                       "external_globals": self.record["external_globals"], "context_profile": file_manager.PROFILE,
                       "context_sha256": file_manager.CONTEXT_SHA}
            self.assertEqual(file_manager.validate_unit_record(self.spec, runtime, self.record),
                             self.record["external_functions"])
            with self.assertRaisesRegex(ValueError, "selected evidence"):
                file_manager.validate_unit_record(self.spec, runtime | {"size": 328.0}, self.record)
            with self.assertRaisesRegex(ValueError, "selected evidence"):
                file_manager.validate_unit_record(self.spec, runtime | {"stored_data_bytes": 76}, self.record)

    def test_context_reemits_exact_metadata_without_selected_symbol_definitions(self):
        manifest = file_manager.expand(self.record)
        self.assertEqual(manifest["credit"], {"code_bytes": 0, "data_bytes": 0, "complete_units": 0})
        declarations = {row[0]: row for row in manifest["context_symbols"]}
        self.assertTrue(set(file_manager.SELECTED).isdisjoint(declarations))
        self.assertEqual(declarations["_ZTV6Stream"], ["_ZTV6Stream", "0x651610", 44, 1, 1, 0, False])
        self.assertEqual(declarations["__stack_chk_guard"], ["__stack_chk_guard", "0x0", 0, 1, 1, 0, True])
        sources = file_manager.render(manifest)
        for role, (name, content) in sources.items():
            raw = content.encode("ascii")
            self.assertEqual(self.record["artifacts"][role], {"name": name, "size": len(raw), "sha256": digest(raw)})
        with self.assertRaisesRegex(ValueError, "declaration identity"):
            file_manager.expand(self.record | {"counterparts": self.record["counterparts"][:1]})

    def test_fixed_byte_measurement_excludes_only_validated_rel_words(self):
        raw = bytes(index % 256 for index in range(328))
        roles = self.record["roles"]
        fixed = file_manager.fixed_bytes(raw, roles)
        self.assertEqual(len(fixed), 252)
        changed = bytearray(raw)
        changed[roles[-1][0]] ^= 1
        self.assertEqual(file_manager.fixed_bytes(changed, roles), fixed)
        changed[31] ^= 1
        self.assertNotEqual(file_manager.fixed_bytes(changed, roles), fixed)
        with self.assertRaisesRegex(ValueError, "fixed-byte measurement"):
            file_manager.fixed_bytes(raw, roles[:-1])

    def test_nonsection_padding_changes_full_load_fingerprint(self):
        raw = bytearray(96)
        struct.pack_into("<I", raw, 28, 52)
        struct.pack_into("<HH", raw, 42, 32, 1)
        header = (1, 0, 0x27e000, 0x27e000, len(raw), len(raw), 5, 4096)
        struct.pack_into("<8I", raw, 52, *header)
        layout = {"headers": [list(header)], "file_size": len(raw), "header_sha256": digest(raw[:52]),
                  "loads": [{"index": 0, "sha256": digest(raw), "sections": [".plt"], "zero_gaps": []}]}
        data = deepcopy(raw)
        data[-1] ^= 1
        self.assertEqual(raw[:84], data[:84])
        image = SimpleNamespace(data=bytes(data), e_entry=0xb094c0)
        with self.assertRaisesRegex(ValueError, "complete file-backed LOAD"):
            file_manager.validate_loads(image, {"layout": layout})

    def test_file_pool_shape_and_trailing_alignment_bytes(self):
        pool = b"".join(bytes.fromhex(row["bytes"]) for row in self.record["strings"]["labels"]) + bytes(3)
        shape = SimpleNamespace(sh_type=1, sh_flags=0x32, sh_addr=0, sh_size=len(pool), sh_addralign=4,
                                sh_entsize=1, sh_offset=0, is_nobits=False)
        image = SimpleNamespace(data=pool, section=lambda _: shape)
        self.assertIs(file_manager.pool(image, ".rodata.str1.4", 0, self.record), shape)
        image.data = pool[:-1] + b"\x01"
        with self.assertRaisesRegex(ValueError, "string pool or padding"):
            file_manager.pool(image, ".rodata.str1.4", 0, self.record)
