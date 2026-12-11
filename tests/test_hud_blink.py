"""Pure checks for the closed HUD blink object and original-address context."""
from copy import deepcopy
from dataclasses import replace
import json
from pathlib import Path
import struct
import unittest
from unittest.mock import patch

from tools import hud_blink as hud
from tools.elf import ElfFile, Section, Symbol
from tools.project import Relocation, digest


class HudBlinkTests(unittest.TestCase):
    def setUp(self):
        record = json.loads((hud.ROOT / hud.CONTEXT).read_bytes())
        self.spec = hud.unit_spec(record)
        self.record = hud.validate_spec(self.spec)

    def test_closed_spec_and_record(self):
        for update in ({"flags": []}, {"external_globals": {"unrelated": {}}}, {"symbols": {}},
                       {"context_sha256": "0" * 64}, {"verification_mode": "default"}):
            with self.subTest(update=update), self.assertRaisesRegex(ValueError, "closed verification"):
                hud.validate_spec(self.spec | update)
        row = {"origin": "game", "section": ".text", "size": 204, "sha256": self.record["selected"]["sha256"],
               "verification": "got_linked_code", "external_functions": self.record["external_functions"],
               "external_globals": {}, "context_profile": hud.PROFILE, "context_sha256": hud.CONTEXT_SHA}
        self.assertEqual(hud.validate_unit_record(self.spec, row, self.record), self.record["external_functions"])
        with self.assertRaisesRegex(ValueError, "recorded proof"):
            hud.validate_unit_record(self.spec, row | {"size": 204.0}, self.record)

    def test_all_five_rendered_artifacts_and_declaration_order(self):
        expanded = hud.expand(self.record)
        self.assertEqual(len(expanded["context_symbols"]), 26629)
        self.assertNotIn(hud.SELECTED, {row[0] for row in expanded["context_symbols"]})
        for role, (name, content) in hud.render(expanded).items():
            raw = content.encode("ascii")
            self.assertEqual(self.record["artifacts"][role], {"name": name, "size": len(raw), "sha256": digest(raw)})
        reordered = deepcopy(self.record)
        reordered["counterparts"][1][0] += 1
        with self.assertRaisesRegex(ValueError, "declaration identity or order"):
            hud.expand(reordered)

    def original_fixture(self):
        record = deepcopy(self.record)
        code = bytearray(hud.SIZE)
        calls = record["selected"]["call_relocations"]
        for offset in calls:
            code[offset:offset + 4] = bytes.fromhex("fff7feff")
        struct.pack_into("<II", code, 196, 0xba, 0)
        table = struct.pack("<10I", *record["switch_table"]["rel32_implicit_addends"])
        rel_text, rel_table = ".rel" + hud.INPUT, ".rel" + hud.TABLE_INPUT
        sections = [
            Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0),
            Section(1, hud.INPUT, 1, 6, 0, 0, 204, 0, 0, 4, 0),
            Section(2, hud.TABLE_INPUT, 1, 2, 0, 204, 40, 0, 0, 4, 0),
            Section(3, rel_text, 9, 0, 0, 244, 136, 5, 1, 4, 8),
            Section(4, rel_table, 9, 0, 0, 380, 80, 5, 2, 4, 8),
            Section(5, ".symtab", 2, 0, 0, 460, 0, 0, 0, 4, 16),
        ]
        symbols = [
            Symbol("", 0, 0, 0, 0, 0), Symbol(Path(hud.SOURCE).name, 0, 0, 4, 0, 0xfff1),
            Symbol("", 0, 0, 3, 0, 1), Symbol("$t", 0, 0, 0, 0, 1), Symbol("$d", 196, 0, 0, 0, 1),
            Symbol(".L13", 0, 0, 0, 0, 2), Symbol("$d", 0, 0, 0, 0, 2),
            Symbol(hud.SELECTED, 1, hud.SIZE, 18, 0, 1), Symbol(hud.HELPER, 0, 0, 16, 0, 0),
            Symbol("_GLOBAL_OFFSET_TABLE_", 0, 0, 16, 0, 0),
        ]
        sites = [Relocation(rel_text, ".symtab", 1, offset, 10, 8, None) for offset in calls]
        sites.extend((Relocation(rel_text, ".symtab", 1, 196, 25, 9, None),
                      Relocation(rel_text, ".symtab", 1, 200, 24, 5, None)))
        sites.extend(Relocation(rel_table, ".symtab", 2, i * 4, 3, 2, None) for i in range(10))
        elf = ElfFile("synthetic", bytes(code) + table, e_type=1, e_machine=40, e_flags=0x05000000,
                      sections=sections, symbols=symbols)
        record["selected"]["original_body_sha256"] = digest(code)
        record["selected"]["fixed_text_sha256"] = digest(bytes(136))
        record["compiler_original"] = {"size": len(elf.data), "sha256": digest(elf.data)}
        return record, elf, sites

    def test_original_rel_roles_and_allocation(self):
        record, elf, sites = self.original_fixture()
        with patch.object(hud, "relocations", return_value=sites):
            hud.validate_object(elf, record)
            changed = deepcopy(elf)
            changed.sections[2].sh_flags |= 1
            with self.assertRaisesRegex(ValueError, "owned allocation"):
                hud.validate_object(changed, record)
            changed = deepcopy(elf)
            changed.symbols[6].st_other = 2
            with self.assertRaisesRegex(ValueError, "mapping or ownership"):
                hud.validate_object(changed, record)
            modified = replace(elf, data=b"\x01" + elf.data[1:])
            with self.assertRaisesRegex(ValueError, "fixed text"):
                hud.validate_object(modified, record)
        for index, fields, failure in ((0, {"location": 0x20}, "original text REL"),
                                        (16, {"symbol_index": 2}, "local table anchor"),
                                        (17, {"type_id": 2}, "switch REL32 role"),
                                        (26, {"symbol_index": 8}, "switch REL32 role")):
            changed = sites.copy()
            changed[index] = replace(sites[index], **fields)
            with self.subTest(index=index), patch.object(hud, "relocations", return_value=changed):
                with self.assertRaisesRegex(ValueError, failure):
                    hud.validate_object(elf, record)

    def test_switch_addend_and_relative_targets(self):
        record, elf, sites = self.original_fixture()
        first, = struct.unpack_from("<I", elf.data, 204)
        altered = elf.data[:204] + struct.pack("<I", first + 2) + elf.data[208:]
        with patch.object(hud, "relocations", return_value=sites):
            with self.assertRaisesRegex(ValueError, "REL32 addends"):
                hud.validate_object(replace(elf, data=altered), record)
        body = bytearray(204)
        struct.pack_into("<II", body, 196, hud.GOT - hud.START - 10, (hud.TABLE - hud.GOT) & 0xffffffff)
        targets = [int(addr, 16) - hud.TABLE for addr in record["switch_table"]["targets"]]
        table = struct.pack("<10i", *targets)
        with patch.object(hud, "direct_branch", return_value=(4, 0xf000d000, hud.HELPER_ADDRESS & ~1)):
            hud.validate_consumers(body, table, record)
            targets[-1] += 2
            with self.assertRaisesRegex(ValueError, "decision targets"):
                hud.validate_consumers(body, struct.pack("<10i", *targets), record)

    def test_canonical_elf_header_rejects_shifted_program_table_and_bad_entry(self):
        header = self.record["linked"]["elf_header"]
        canonical = struct.pack("<16sHHIIIIIHHHHHH", bytes.fromhex(header["ident_hex"]), header["file_type"],
                                header["machine"], header["version"], header["entry"], header["program_header_offset"],
                                header["section_header_offset"], header["flags"], header["file_header_size"],
                                header["program_header_entry_size"], header["program_header_count"],
                                header["section_header_entry_size"], header["section_header_count"],
                                header["section_names_index"])
        hud.validate_header(ElfFile("fixture", canonical), header)
        for offset, change in ((9, b"\x01"), (24, struct.pack("<I", 0)), (28, struct.pack("<I", 0x1210))):
            invalid = canonical[:offset] + change + canonical[offset + len(change):]
            with self.subTest(offset=offset), self.assertRaisesRegex(ValueError, "canonical ELF header"):
                hud.validate_header(ElfFile("fixture", invalid), header)

    def test_table_map_rejects_padding_and_foreign_owner(self):
        placement = {"output": hud.TABLE_OUTPUT, "input": hud.TABLE_INPUT, "owner": hud.OBJECT,
                     "address": hud.TABLE, "size": hud.TABLE_SIZE, "display": None, "kind": "data"}
        lines = ["Linker script and memory map", f"{hud.TABLE_OUTPUT} {hud.TABLE:#x} {hud.TABLE_SIZE:#x}",
                 f" {hud.OBJECT}({hud.TABLE_INPUT})", f" {hud.TABLE_INPUT} {hud.TABLE:#x} {hud.TABLE_SIZE:#x} {hud.OBJECT}"]
        with self.assertRaisesRegex(ValueError, "Unexpected string map lines"):
            hud.map_proof("\n".join([*lines, " *fill* 0x5b97d4 0x4"]).encode(), [placement], {}, None)
        lines[-1] = lines[-1].replace(hud.OBJECT, "foreign.o")
        with self.assertRaisesRegex(ValueError, "map contribution"):
            hud.map_proof("\n".join(lines).encode(), [placement], {}, None)


if __name__ == "__main__":
    unittest.main()
