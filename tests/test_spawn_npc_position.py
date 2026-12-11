"""Closed positional NPC verification and storage identity checks."""

from dataclasses import replace
import struct
from types import SimpleNamespace
import unittest
from unittest.mock import patch

from tools import spawn_npc_position as spawn
from tools.elf import Symbol
from tools.project import Relocation, digest


class SpawnNpcPositionTests(unittest.TestCase):
    def setUp(self):
        self.spec = spawn.unit_spec()
        self.record = spawn.validate_spec(self.spec)

    def test_record_and_type_table_require_exact_types(self):
        for bad in ({}, {spawn.TABLE: {"address": "0x6772f8"}},
                    {spawn.TABLE: spawn.storage_descriptor() | {"size": 256.0}}):
            with self.subTest(storage=bad), self.assertRaisesRegex(ValueError, "closed unit specification"):
                spawn.validate_spec(self.spec | {"external_globals": bad})
        runtime = {"origin": "game", "section": ".text", "size": spawn.SIZE, "sha256": spawn.RETAIL_SHA,
                   "verification": "got_linked_code", "external_functions": spawn.CALLS,
                   "external_globals": {spawn.TABLE: spawn.storage_descriptor()},
                   "context_profile": spawn.PROFILE, "context_sha256": spawn.CONTEXT_SHA}
        self.assertEqual(spawn.check_record(self.spec, runtime, self.record), spawn.CALLS)
        for bad in ({"size": 140.0}, {"data_bytes": 256}, {"external_functions": {}},
                    {"external_globals": {spawn.TABLE: spawn.storage_descriptor() | {"binding": True}}}):
            with self.subTest(record=bad), self.assertRaisesRegex(ValueError, "verification record"):
                spawn.check_record(self.spec, runtime | bad, self.record)

    def test_compact_context_replays_exact_sources(self):
        context = spawn.expand(self.record)
        rows = {row[0]: row for row in context["context_symbols"]}
        self.assertNotIn(spawn.SELECTED, rows)
        self.assertEqual(rows[spawn.TABLE], [spawn.TABLE, "0x6772f8", 256, 1, 1, 0, False])
        self.assertEqual(rows[spawn.COUNTERPART[0]], spawn.COUNTERPART)
        self.assertEqual(context["credit"], spawn.ZERO)
        self.assertEqual((len(context["got"]["relocations"]), len(context["global_references"]),
                          len(context["plt_imports"]), len(context["imports"])), (3497, 3194, 303, 310))
        for role, (name, text) in spawn.render(context).items():
            raw = text.encode("ascii")
            self.assertEqual(self.record["artifacts"][role], {"name": name, "size": len(raw), "sha256": digest(raw)})
        with self.assertRaisesRegex(ValueError, "selected/counterpart"):
            spawn.expand(self.record | {"restored_anchor_caller_index": 11448})

    def storage_fixture(self):
        desc = spawn.storage_descriptor()
        symbols = [Symbol(spawn.TABLE, spawn.TABLE_ADDRESS, spawn.TABLE_SIZE, 0x11, 0, 15, name)
                   for name in (".symtab", ".dynsym")]
        symbols.append(Symbol(**desc["storage"]["mapping_symbol"]))
        section = SimpleNamespace(name=".data", index=15, sh_type=1, sh_flags=3, sh_addr=0x677238,
                                  sh_offset=0x676238, sh_size=40472, sh_addralign=4, is_alloc=True)
        data = bytearray(0x6762f8 + spawn.TABLE_SIZE)
        struct.pack_into("<I", data, 28, 52)
        struct.pack_into("<HH", data, 42, 32, 5)
        struct.pack_into("<8I", data, 116, 1, 0x63bbdc, 0x63cbdc, 0x63cbdc, 0x44474, 0x4a5c24, 6, 0x1000)
        data[0x6762f8] = 0xff
        elf = SimpleNamespace(symbols=symbols, section=lambda _: section, sections=[section], data=data)
        elf.defined_symbols = lambda: elf.symbols
        return elf

    def test_exact_mapping_marker_is_not_a_storage_alias(self):
        elf = self.storage_fixture()
        marker = elf.symbols[-1]
        original = list(elf.symbols)
        variants = (original[:-1], original + [replace(marker, name="another_table")],
                    original[:-1] + [replace(marker, st_size=1)],
                    original[:-1] + [replace(marker, st_info=0x10)])
        with patch.object(spawn, "relocations", return_value=[]):
            spawn.verify_storage(elf)
            for rows in variants:
                elf.symbols = rows
                with self.assertRaisesRegex(ValueError, "mapping symbol or storage alias"):
                    spawn.verify_storage(elf)

    def test_loader_and_relocation_must_not_overlay_table(self):
        elf = self.storage_fixture()
        overlapping = Relocation(".rel.dyn", ".dynsym", None, spawn.TABLE_ADDRESS - 1, 23, 0, None)
        with patch.object(spawn, "relocations", return_value=[overlapping]):
            with self.assertRaisesRegex(ValueError, "effective relocation overlaps"):
                spawn.verify_storage(elf)
        elf.data[148:180] = elf.data[116:148]
        with patch.object(spawn, "relocations", return_value=[]):
            with self.assertRaisesRegex(ValueError, "one stored LOAD owner"):
                spawn.verify_storage(elf)

    def test_signed_lookup_and_got_context(self):
        body = bytearray(spawn.SIZE)
        operands = {30: 0x4d19, 46: 0x447d, 48: 0x6c5b, 58: 0x6edb, 62: 0x69a3, 72: 0x6ddb,
                    94: 0x6edb, 98: 0x4b09, 102: 0x58ea, 104: 0x2324, 106: 0x5ce3, 108: 0x56d1}
        for offset, value in operands.items():
            struct.pack_into("<H", body, offset, value)
        for off, name in spawn.CALL_SITES.items():
            dest = int(spawn.CALLS[name]["address"], 16) & ~1
            delta = dest - (spawn.START + off + 4)
            struct.pack_into("<HH", body, off, 0xf000 | ((delta >> 12) & 0x7ff), 0xf800 | ((delta >> 1) & 0x7ff))
        struct.pack_into("<II", body, 132, spawn.GOT - spawn.START - 50, spawn.SLOT - spawn.GOT)
        got = SimpleNamespace(sh_addr=spawn.GOT, sh_size=14000)
        elf = SimpleNamespace(section=lambda _: got, read_at=lambda offset, size: struct.pack("<I", spawn.TABLE_ADDRESS))
        site = Relocation(".rel.dyn", ".dynsym", None, spawn.SLOT, 23, 0, None)
        with patch.object(spawn, "relocations", return_value=[site]) as rels:
            spawn.validate_consumers(elf, body)
            rels.return_value = [replace(site, symbol_index=1)]
            with self.assertRaisesRegex(ValueError, "anonymous GOT relocation"):
                spawn.validate_consumers(elf, body)
            rels.return_value = [site]
            body[109] = 0x5c
            with self.assertRaisesRegex(ValueError, "signed table consumer"):
                spawn.validate_consumers(elf, body)

    def test_wrong_native_placement_is_rejected_before_launch(self):
        with self.assertRaisesRegex(ValueError, "canonical linker placement"):
            spawn.build_context("unused.o", "unused.elf", {spawn.INPUT: spawn.START + 2}, self.spec,
                                tool=lambda *args, **kwargs: self.fail("Unexpected native process"))


if __name__ == "__main__":
    unittest.main()
