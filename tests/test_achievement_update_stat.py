"""Closed Achievement verification policy and compiler object ownership checks."""

from copy import deepcopy
from dataclasses import replace
import json
from pathlib import Path
from struct import pack, pack_into
import unittest
from unittest.mock import patch

from tools import achievement_update_stat as stat, build
from tools.elf import EM_ARM, ET_REL, SHN_ABS, ElfFile, Section, Symbol
from tools.project import digest


ROOT = Path(__file__).resolve().parents[1]


def compiler_fixture():
    body = bytearray(stat.SIZE)
    symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol(Path(stat.SOURCE).name, 0, 0, 4, 0, SHN_ABS),
               *[Symbol(name, where, 0, 0, 0, 1) for name, where in stat.MAPPING],
               Symbol(stat.SELECTED, 1, stat.SIZE, 0x12, 0, 1)]
    relocations = []
    for offset, (kind, target, word) in stat.ROLES.items():
        body[offset:offset + 4] = word
        relocations.append(pack("<II", offset, len(symbols) << 8 | kind))
        symbols.append(Symbol(target, 0, 0, 0x10, 0, 0))
    sections = [Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0),
                Section(1, stat.INPUT, 1, 6, 0, 0, stat.SIZE, 0, 0, 4, 0),
                Section(2, ".symtab", 2, 0, 0, 0, len(symbols) * 16, 0, 0, 4, 16),
                Section(3, ".rel" + stat.INPUT, 9, 0, 0, stat.SIZE, 24, 2, 1, 4, 8)]
    return ElfFile("synthetic", bytes(body) + b"".join(relocations), e_type=ET_REL, e_machine=EM_ARM,
                   e_flags=0x05000000, sections=sections, symbols=symbols)


class AchievementUpdateStatTests(unittest.TestCase):
    def setUp(self):
        self.spec = json.loads((ROOT / "config/android-arm.json").read_bytes())["units"][stat.UNIT]

    def test_closed_mode_and_typed_spec(self):
        self.assertEqual(build.verification_mode(self.spec), stat.MODE)
        for altered in (self.spec | {"verification_mode": "default"},
                        self.spec | {"verification_mode": build.GOT_MODE},
                        self.spec | {"symbols": {}}):
            with self.assertRaisesRegex(ValueError, "dedicated verification profile"):
                build.verification_mode(altered)
        self.assertEqual(stat.validate_spec(self.spec, ROOT)["profile"], stat.PROFILE)
        for field, value in (("context_sha256", "0" * 64), ("source", "src/game/meta/Other.cpp"),
                             ("external_functions", {}), ("flags", [])):
            with self.subTest(field=field), self.assertRaisesRegex(ValueError, "closed unit specification"):
                stat.validate_spec(self.spec | {field: value}, ROOT)
        altered = deepcopy(self.spec)
        altered["external_globals"][stat.STATS]["size"] = 4.0
        with self.assertRaisesRegex(ValueError, "closed unit specification"):
            stat.validate_spec(altered, ROOT)

    def test_exact_compiler_roles_and_no_duplicate_storage(self):
        elf = compiler_fixture()
        with patch.object(stat, "BODY_SHA", digest(elf.data[:stat.SIZE])):
            self.assertEqual(stat.validate_object(elf).st_size, stat.SIZE)
            injected = Section(4, ".data.extra", 1, 3, 0, 0, 4, 0, 0, 4, 0)
            with self.assertRaisesRegex(ValueError, "allocated extent"):
                stat.validate_object(replace(elf, sections=[*elf.sections, injected]))
            swapped_targets = [*elf.symbols]
            swapped_targets[-1], swapped_targets[-2] = swapped_targets[-2], swapped_targets[-1]
            with self.assertRaisesRegex(ValueError, "canonical REL role"):
                stat.validate_object(replace(elf, symbols=swapped_targets))
            bad_word = bytearray(elf.data)
            bad_word[80] ^= 1
            with self.assertRaisesRegex(ValueError, "canonical REL role"):
                stat.validate_object(replace(elf, data=bytes(bad_word)))
            bad_map = [*elf.symbols]
            bad_map[3] = replace(bad_map[3], st_value=78)
            with self.assertRaisesRegex(ValueError, "Thumb/data mapping"):
                stat.validate_object(replace(elf, symbols=bad_map))
            bad_relocation = bytearray(elf.data)
            bad_relocation[stat.SIZE + 4] = 26
            with self.assertRaisesRegex(ValueError, "canonical REL role"):
                stat.validate_object(replace(elf, data=bytes(bad_relocation)))
            changed_instruction = bytearray(elf.data)
            changed_instruction[2] ^= 1
            with self.assertRaisesRegex(ValueError, "compiler body bytes"):
                stat.validate_object(replace(elf, data=bytes(changed_instruction)))

    def test_record_cannot_replace_exact_linked_evidence(self):
        context = stat.validate_spec(self.spec, ROOT)
        record = {"origin": "game", "section": ".text", "size": stat.SIZE, "sha256": stat.RETAIL_SHA,
                  "verification": "got_linked_code", "external_functions": stat.CALLS,
                  "external_globals": context["external_globals"], "context_profile": stat.PROFILE,
                  "context_sha256": stat.CONTEXT_SHA}
        self.assertEqual(stat.validate_unit_record(self.spec, record, context), stat.CALLS)
        for changed in ({"size": 88.0}, {"section": ".bss"}, {"verification": "compiled"},
                        {"sha256": stat.BODY_SHA}, {"raw_objdiff": 100}):
            with self.subTest(changed=changed), self.assertRaisesRegex(ValueError, "verification record"):
                stat.validate_unit_record(self.spec, record | changed, context)

    def test_selected_load_rejects_writable_execution(self):
        data = bytearray(256)
        pack_into("<I", data, 28, 52)
        pack_into("<HH", data, 42, 32, 1)
        pack_into("<8I", data, 52, 1, 128, stat.START, stat.START, stat.SIZE, stat.SIZE, 5, 4)
        text = Section(1, stat.OUTPUT, 1, 6, stat.START, 128, stat.SIZE, 0, 0, 4, 0)
        elf = ElfFile("synthetic", bytes(data))
        self.assertEqual(stat.exact_file_load(elf, text, 5)["index"], 0)
        pack_into("<I", data, 52 + 24, 7)
        with self.assertRaisesRegex(ValueError, "LOAD permissions"):
            stat.exact_file_load(replace(elf, data=bytes(data)), text, 5)

    def test_map_rejects_unowned_bytes_and_veneers(self):
        owner = stat.OBJECT
        spec = {"output": stat.OUTPUT, "input": stat.INPUT, "owner": owner,
                "address": stat.START, "size": stat.SIZE, "kind": "code",
                "display": "AchievementManager::updateStat(int)"}
        lines = ["Linker script and memory map", f"{stat.OUTPUT} {stat.START:#x} 0x58",
                 f" {owner}({stat.INPUT})", f" {stat.INPUT} {stat.START:#x} 0x58 {owner}",
                 f" {stat.START:#x} AchievementManager::updateStat(int)"]
        for span in (" *fill* 0x2cd1a2 0x2", " .text.stub 0x2cd1a2 0x4 linker stubs"):
            corrupted = lines[:4] + [span] + lines[4:]
            with self.assertRaisesRegex(ValueError, "Unexpected symbol map lines"):
                stat.map_proof("\n".join(corrupted).encode(), [spec], {}, None)
        with self.assertRaisesRegex(ValueError, "map contribution differs"):
            stat.map_proof("\n".join(lines[:3] + [lines[3].replace(owner, "copy.o")] + lines[4:]).encode(),
                           [spec], {}, None)


if __name__ == "__main__":
    unittest.main()
