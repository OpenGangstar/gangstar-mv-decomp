"""Pure CarSounds profile tests using synthetic ELF and map inputs."""

from copy import deepcopy
from dataclasses import replace
import json
from pathlib import Path
import struct
import unittest
from unittest.mock import patch

from tools import build
from tools import car_sounds_unregister as car
from tools.elf import ElfFile, Section, Symbol
from tools.project import Relocation, digest

ROOT = Path(__file__).resolve().parents[1]


class CarSoundsUnregisterTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.spec = json.loads((ROOT / "config/android-arm.json").read_bytes())["units"][car.UNIT]
        cls.context = car.read_manifest(cls.spec, ROOT)

    def test_registry_owns_only_the_selected_function(self):
        self.assertEqual(build.verification_mode(self.spec), car.MODE)
        for changed in ({"verification_mode": "default"}, {"verification_mode": build.GOT_MODE},
                        {"symbols": {}}, {"symbols": self.spec["symbols"] | {"other": {}}}):
            with self.subTest(changed=changed), self.assertRaises(ValueError):
                build.verification_mode(self.spec | changed)
        self.assertEqual(build.got_manifest(self.spec), self.context)
        altered = deepcopy(self.spec)
        altered["external_globals"][car.CALLBACKS]["size"] = 20.0
        with self.assertRaisesRegex(ValueError, "closed unit specification"):
            car.read_manifest(altered, ROOT)

    def test_exact_replay_record_and_generated_input_pins(self):
        runtime = {"origin": "game", "section": ".text", "size": car.SIZE, "verification": "got_linked_code",
                   "external_functions": self.context["external_functions"], "external_globals": self.context["external_globals"],
                   "context_sha256": car.CONTEXT_SHA, "context_profile": car.PROFILE,
                   "sha256": self.context["selected"]["retail_sha256"]}
        self.assertEqual(car.check_record(self.spec, runtime, self.context), self.context["external_functions"])
        for changed in ({"size": 44.0}, {"raw_objdiff_percent": 100}, {"external_globals": {}}):
            with self.subTest(changed=changed), self.assertRaisesRegex(ValueError, "verification record differs"):
                car.check_record(self.spec, runtime | changed, self.context)
        expanded = car.expand(self.context)
        self.assertEqual(len(expanded["context_symbols"]), 26629)
        self.assertNotIn(car.SELECTED, {row[0] for row in expanded["context_symbols"]})
        for role, (name, text) in car.render(expanded).items():
            raw = text.encode("ascii")
            self.assertEqual(self.context["artifacts"][role], {"name": name, "size": len(raw), "sha256": digest(raw)})
        altered = deepcopy(self.context)
        altered["declarations"]["insert_rows_at_final_indexes"][1][0] -= 1
        with self.assertRaisesRegex(ValueError, "declaration order"):
            car.expand(altered)
        altered = deepcopy(self.context)
        altered["external_got_slot"]["value"] = "0xaa9458"
        with self.assertRaisesRegex(ValueError, "callback GOT anchor"):
            car.expand(altered)

    def test_original_mapping_direct_call_roles_and_addends(self):
        body = bytearray(car.SIZE)
        roles = self.context["original_object"]["relocations"]
        symbols = [Symbol("", 0, 0, 0, 0, 0),
                   Symbol(Path(car.SOURCE).name, 0, 0, 4, 0, 0xFFF1),
                   Symbol("$t", 0, 0, 0, 0, 1), Symbol("$d", 36, 0, 0, 0, 1),
                   Symbol(car.SELECTED, 1, car.SIZE, 18, 0, 1)]
        rel_name = ".rel" + car.INPUT_SECTION
        sites = []
        for offset_text, (kind, target, word) in roles.items():
            offset = int(offset_text)
            body[offset:offset + 4] = bytes.fromhex(word)
            sites.append(Relocation(rel_name, ".symtab", 1, offset, kind, len(symbols), None))
            symbols.append(Symbol(target, 0, 0, 16, 0, 0))
        sections = [Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0),
                    Section(1, car.INPUT_SECTION, 1, 6, 0, 0, car.SIZE, 0, 0, 4, 0),
                    Section(2, rel_name, 9, 0, 0, car.SIZE, 40, 3, 1, 4, 8)]
        elf = ElfFile("fixture", bytes(body), e_type=1, e_machine=40, e_flags=0x05000000,
                      sections=sections, symbols=symbols)
        context = self.context | {"original_object": self.context["original_object"] | {
            "selected_sha256": digest(elf.data), "size": len(elf.data), "sha256": digest(elf.data)}}
        with patch.object(car, "relocations", return_value=sites):
            car.validate_object(elf, context)
            changed = deepcopy(elf)
            changed.symbols[3].st_value = 38
            with self.assertRaisesRegex(ValueError, "Thumb/data mapping"):
                car.validate_object(changed, context)
            changed = deepcopy(elf)
            changed.data = elf.data[:36] + bytes.fromhex("14000000") + elf.data[40:]
            with self.assertRaisesRegex(ValueError, "canonical original REL role"):
                car.validate_object(changed, context)
        for bad, diagnostic in ((replace(sites[0], symbol_index=sites[1].symbol_index), "canonical original REL role"),
                                (replace(sites[0], location=12), "original REL sites")):
            with self.subTest(bad=bad), patch.object(car, "relocations", return_value=[bad, *sites[1:]]):
                with self.assertRaisesRegex(ValueError, diagnostic):
                    car.validate_object(elf, context)

    def test_writable_twenty_byte_nobits_identity_and_loader_tail(self):
        descriptor = self.context["external_globals"][car.CALLBACKS]
        storage = descriptor["storage"]
        indices = range(storage["section_index"] + 1)
        sections = [Section(i, "", 0, 0, 0, 0, 0, 0, 0, 0, 0) for i in indices]
        sections[-1] = Section(storage["section_index"], ".bss", 8, 3, int(storage["section_address"], 16),
                               0, storage["section_size"], 0, 0, 8, 0)
        symbols = [Symbol(car.CALLBACKS, car.STORAGE, 20, 17, 0, sections[-1].index, table)
                   for table in (".symtab", ".dynsym")]
        load = tuple(storage["program_header_words"])
        elf = ElfFile("fixture", bytes(load[1] + load[4]), e_type=3, e_machine=40, e_flags=0x05000002,
                      sections=sections, symbols=symbols)
        loads = [tuple([0] * 8), tuple([0] * 8), load]
        with patch.object(car, "program_headers", return_value=loads):
            with patch.object(ElfFile, "read_at", side_effect=AssertionError("NOBITS has no file payload")):
                car.validate_storage(elf, descriptor)
            for field, value in (("st_size", 4), ("st_info", 33), ("st_other", 2)):
                changed = deepcopy(elf)
                setattr(changed.symbols[-1], field, value)
                with self.subTest(field=field), self.assertRaisesRegex(ValueError, "symbol identity"):
                    car.validate_storage(changed, descriptor)
        with patch.object(car, "program_headers", return_value=[*loads[:2], (*load[:6], 4, load[7])]):
            with self.assertRaisesRegex(ValueError, "writable zero-fill"):
                car.validate_storage(elf, descriptor)

    def test_callback_got_consumer_requires_the_measured_slot_and_relocation(self):
        body = bytearray(car.SIZE)
        for offset, literal, register in ((8, 36, 4), (14, 40, 3)):
            immediate = (car.START + literal - ((car.START + offset + 4) & ~3)) // 4
            struct.pack_into("<H", body, offset, 0x4800 | register << 8 | immediate)
        body[16:18] = bytes.fromhex("7c44")
        body[20:22] = bytes.fromhex("e058")
        struct.pack_into("<II", body, 36, car.GOT - car.START - 20, car.SLOT - car.GOT)
        site = Relocation(".rel.dyn", ".dynsym", None, car.SLOT, 23, 0, None)
        elf = ElfFile("fixture", struct.pack("<I", car.STORAGE), e_type=3, e_machine=40, e_flags=0x05000002,
                      sections=[Section(0, ".got", 1, 3, car.SLOT, 0, 4, 0, 0, 4, 4)], symbols=[])
        destinations = [(4, 0xF000D000, int(entry["address"], 16) & ~1)
                        for entry in self.context["external_functions"].values()]
        for adjusted, relocation, error in ((body, site, None),
                (body, replace(site, symbol_index=2), "slot relocation"),
                (body[:-4] + struct.pack("<I", car.SLOT - car.GOT + 4), site, "GOT consumer")):
            with patch.object(car, "direct_branch", side_effect=destinations), patch.object(
                    car, "relocations", return_value=[relocation]):
                if error is None:
                    car.validate_consumers(elf, adjusted, self.context)
                else:
                    with self.assertRaisesRegex(ValueError, error):
                        car.validate_consumers(elf, adjusted, self.context)

    def test_map_rejects_extra_code_and_foreign_owner(self):
        row = car.placement()
        lines = ["Linker script and memory map",
                 f'{row["output"]} {car.START:#x} {car.SIZE:#x}', f' {row["owner"]}({row["input"]})',
                 f' {row["input"]} {car.START:#x} {car.SIZE:#x} {row["owner"]}',
                 f' {car.START:#x} {row["display"]}']
        for entry in ("*fill*", ".text.stub"):
            malformed = "\n".join(lines[:4] + [f" {entry} {car.START:#x} 0x4"] + lines[4:]).encode()
            with self.assertRaisesRegex(ValueError, "Unexpected symbol map lines"):
                car.map_proof(malformed, [row], {}, None)
        lines[3] = lines[3].replace(row["owner"], "other.o")
        with self.assertRaisesRegex(ValueError, "map contribution"):
            car.map_proof("\n".join(lines).encode(), [row], {}, None)

    def test_linked_loader_pins_extent_permissions_and_owned_padding(self):
        rows = [[1, 0x80, 0x1000, 0x1000, 16, 16, 5, 16],
                [1, 0xA0, 0x2000, 0x2000, 16, 16, 4, 16]]
        raw = bytearray(0xC0)
        struct.pack_into("<I", raw, 28, 52)
        struct.pack_into("<HH", raw, 42, 32, len(rows))
        for index, row in enumerate(rows):
            struct.pack_into("<8I", raw, 52 + index * 32, *row)
        elf = ElfFile("fixture", bytes(raw), e_type=3, e_machine=40, e_flags=0x05000002, sections=[], symbols=[])
        expected = {"program_headers": rows,
                    "load_file_sha256": [digest(raw[row[1]:row[1] + row[4]]) for row in rows]}
        car.validate_loader(elf, expected)
        for fields, replacement in (((4, 5), (20, 20)), ((6,), (7,))):
            altered = bytearray(raw)
            for field, value in zip(fields, replacement, strict=True):
                struct.pack_into("<I", altered, 52 + field * 4, value)
            changed = replace(elf, data=bytes(altered))
            with self.subTest(fields=fields), self.assertRaisesRegex(ValueError, "program headers differ"):
                car.validate_loader(changed, expected)
        raw[0x8F] = 1
        with self.assertRaisesRegex(ValueError, "complete linked LOAD bytes differ"):
            car.validate_loader(replace(elf, data=bytes(raw)), expected)


if __name__ == "__main__":
    unittest.main()
