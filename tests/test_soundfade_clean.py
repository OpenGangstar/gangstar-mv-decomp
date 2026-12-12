"""Pure SoundFade profile tests using synthetic ELF and map inputs."""

from copy import deepcopy
from dataclasses import replace
import json
from pathlib import Path
import struct
import unittest
from unittest.mock import patch

from tools import build
from tools import soundfade_clean as clean
from tools.elf import ElfFile, Section, Symbol
from tools.project import Relocation, digest

ROOT = Path(__file__).resolve().parents[1]


class SoundFadeCleanTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.spec = json.loads((ROOT / "config/android-arm.json").read_bytes())["units"][clean.UNIT]
        cls.context = clean.read_manifest(cls.spec, ROOT)

    def test_registry_owns_only_the_selected_function(self):
        self.assertEqual(build.verification_mode(self.spec), clean.MODE)
        for changed in ({"verification_mode": "default"}, {"verification_mode": build.GOT_MODE},
                        {"symbols": {}}, {"symbols": self.spec["symbols"] | {"other": {}}}):
            with self.subTest(changed=changed), self.assertRaises(ValueError):
                build.verification_mode(self.spec | changed)
        self.assertEqual(build.got_manifest(self.spec), self.context)
        altered = deepcopy(self.spec)
        altered["external_globals"][clean.GAINS]["size"] = 4.0
        with self.assertRaisesRegex(ValueError, "closed unit specification"):
            clean.read_manifest(altered, ROOT)

    def test_retail_route_checks_the_live_image(self):
        sentinel = object()
        with patch.object(clean, "validate_retail", return_value=self.context) as validate:
            self.assertEqual(build.validate_got_retail(sentinel, self.spec), self.context)
            validate.assert_called_once_with(sentinel, self.spec, self.context)

    def test_exact_replay_record_and_generated_input_pins(self):
        runtime = {"origin": "game", "section": ".text", "size": clean.SIZE, "verification": "got_linked_code",
                   "external_functions": self.context["external_functions"], "external_globals": self.context["external_globals"],
                   "context_sha256": clean.CONTEXT_SHA, "context_profile": clean.PROFILE,
                   "sha256": self.context["selected"]["retail_sha256"]}
        self.assertEqual(build.validate_unit_record(self.spec, runtime), self.context["external_functions"])
        for changed in ({"size": 36.0}, {"raw_objdiff_percent": 100}, {"external_globals": {}}):
            with self.subTest(changed=changed), self.assertRaisesRegex(ValueError, "verification record differs"):
                clean.check_record(self.spec, runtime | changed, self.context)
        expanded = clean.expand(self.context)
        self.assertEqual(len(expanded["context_symbols"]), 26629)
        self.assertNotIn(clean.SELECTED, {row[0] for row in expanded["context_symbols"]})
        for role, (name, text) in clean.render(expanded).items():
            raw = text.encode("ascii")
            self.assertEqual(self.context["artifacts"][role], {"name": name, "size": len(raw), "sha256": digest(raw)})
        altered = deepcopy(self.context)
        altered["declarations"]["insert_rows_at_final_indexes"][1][0] -= 1
        with self.assertRaisesRegex(ValueError, "declaration order"):
            clean.expand(altered)
        altered = deepcopy(self.context)
        altered["external_got_slot"]["value"] = "0xaa9458"
        with self.assertRaisesRegex(ValueError, "gain pointer GOT anchor"):
            clean.expand(altered)

    def test_original_mapping_direct_call_roles_and_addends(self):
        body = bytearray(clean.SIZE)
        roles = self.context["original_object"]["relocations"]
        symbols = [Symbol("", 0, 0, 0, 0, 0),
                   Symbol(Path(clean.SOURCE).name, 0, 0, 4, 0, 0xFFF1),
                   Symbol("$t", 0, 0, 0, 0, 1), Symbol("$d", 28, 0, 0, 0, 1),
                   Symbol(clean.SELECTED, 1, clean.SIZE, 18, 0, 1)]
        rel_name = ".rel" + clean.INPUT_SECTION
        sites = []
        for offset_text, (kind, target, word) in roles.items():
            offset = int(offset_text)
            body[offset:offset + 4] = bytes.fromhex(word)
            sites.append(Relocation(rel_name, ".symtab", 1, offset, kind, len(symbols), None))
            symbols.append(Symbol(target, 0, 0, 16, 0, 0))
        sections = [Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0),
                    Section(1, clean.INPUT_SECTION, 1, 6, 0, 0, clean.SIZE, 0, 0, 4, 0),
                    Section(2, rel_name, 9, 0, 0, clean.SIZE, 24, 3, 1, 4, 8)]
        elf = ElfFile("fixture", bytes(body), e_type=1, e_machine=40, e_flags=0x05000000,
                      sections=sections, symbols=symbols)
        context = self.context | {"original_object": self.context["original_object"] | {
            "selected_sha256": digest(elf.data), "size": len(elf.data), "sha256": digest(elf.data)}}
        with patch.object(clean, "relocations", return_value=sites):
            clean.validate_object(elf, context)
            changed = deepcopy(elf)
            changed.symbols[3].st_value = 30
            with self.assertRaisesRegex(ValueError, "Thumb/data mapping"):
                clean.validate_object(changed, context)
            changed = deepcopy(elf)
            changed.data = elf.data[:28] + bytes.fromhex("14000000") + elf.data[32:]
            with self.assertRaisesRegex(ValueError, "canonical original REL role"):
                clean.validate_object(changed, context)
        for bad, diagnostic in ((replace(sites[0], symbol_index=sites[1].symbol_index), "canonical original REL role"),
                                (replace(sites[0], location=12), "original REL sites")):
            with self.subTest(bad=bad), patch.object(clean, "relocations", return_value=[bad, *sites[1:]]):
                with self.assertRaisesRegex(ValueError, diagnostic):
                    clean.validate_object(elf, context)

    def test_writable_four_byte_nobits_identity_and_loader_tail(self):
        descriptor = self.context["external_globals"][clean.GAINS]
        storage = descriptor["storage"]
        indices = range(storage["section_index"] + 1)
        sections = [Section(i, "", 0, 0, 0, 0, 0, 0, 0, 0, 0) for i in indices]
        sections[-1] = Section(storage["section_index"], ".bss", 8, 3, int(storage["section_address"], 16),
                               0, storage["section_size"], 0, 0, 8, 0)
        symbols = [Symbol(clean.GAINS, clean.STORAGE, 4, 17, 0, sections[-1].index, table)
                   for table in (".symtab", ".dynsym")]
        load = tuple(storage["program_header_words"])
        elf = ElfFile("fixture", bytes(load[1] + load[4]), e_type=3, e_machine=40, e_flags=0x05000002,
                      sections=sections, symbols=symbols)
        loads = [tuple([0] * 8), tuple([0] * 8), load]
        with patch.object(clean, "program_headers", return_value=loads):
            with patch.object(ElfFile, "read_at", side_effect=AssertionError("NOBITS has no file payload")):
                clean.validate_storage(elf, descriptor)
            for field, value in (("st_size", 8), ("st_info", 33), ("st_other", 2)):
                changed = deepcopy(elf)
                setattr(changed.symbols[-1], field, value)
                with self.subTest(field=field), self.assertRaisesRegex(ValueError, "symbol identity"):
                    clean.validate_storage(changed, descriptor)
        with patch.object(clean, "program_headers", return_value=[*loads[:2], (*load[:6], 4, load[7])]):
            with self.assertRaisesRegex(ValueError, "writable zero-fill"):
                clean.validate_storage(elf, descriptor)

    def test_gain_pointer_got_consumer_requires_the_measured_slot_and_relocation(self):
        body = bytearray(clean.SIZE)
        for offset, literal, register in ((2, 28, 4), (4, 32, 5)):
            immediate = (clean.START + literal - ((clean.START + offset + 4) & ~3)) // 4
            struct.pack_into("<H", body, offset, 0x4800 | register << 8 | immediate)
        body[6:8] = bytes.fromhex("7c44")
        body[8:10] = body[20:22] = bytes.fromhex("6359")
        struct.pack_into("<II", body, 28, clean.GOT - clean.START - 10, clean.SLOT - clean.GOT)
        site = Relocation(".rel.dyn", ".dynsym", None, clean.SLOT, 23, 0, None)
        elf = ElfFile("fixture", struct.pack("<I", clean.STORAGE), e_type=3, e_machine=40, e_flags=0x05000002,
                      sections=[Section(0, ".got", 1, 3, clean.SLOT, 0, 4, 0, 0, 4, 4)], symbols=[])
        destinations = [(4, 0xF000D000, int(entry["address"], 16) & ~1)
                        for entry in self.context["external_functions"].values()]
        for adjusted, relocation, error in ((body, site, None),
                (body, replace(site, symbol_index=2), "slot relocation"),
                (body[:-4] + struct.pack("<I", clean.SLOT - clean.GOT + 4), site, "GOT consumer")):
            with patch.object(clean, "direct_branch", side_effect=destinations), patch.object(
                    clean, "relocations", return_value=[relocation]):
                if error is None:
                    clean.validate_consumers(elf, adjusted, self.context)
                else:
                    with self.assertRaisesRegex(ValueError, error):
                        clean.validate_consumers(elf, adjusted, self.context)

    def test_map_rejects_extra_code_and_foreign_owner(self):
        row = clean.placement()
        lines = ["Linker script and memory map",
                 f'{row["output"]} {clean.START:#x} {clean.SIZE:#x}', f' {row["owner"]}({row["input"]})',
                 f' {row["input"]} {clean.START:#x} {clean.SIZE:#x} {row["owner"]}',
                 f' {clean.START:#x} {row["display"]}']
        for entry in ("*fill*", ".text.stub"):
            malformed = "\n".join(lines[:4] + [f" {entry} {clean.START:#x} 0x4"] + lines[4:]).encode()
            with self.assertRaisesRegex(ValueError, "Unexpected symbol map lines"):
                clean.map_proof(malformed, [row], {}, None)
        lines[3] = lines[3].replace(row["owner"], "other.o")
        with self.assertRaisesRegex(ValueError, "map contribution"):
            clean.map_proof("\n".join(lines).encode(), [row], {}, None)

    def test_delete_array_branch_and_gain_pointer_reload(self):
        # Exercise the real Thumb BL decoder even when a slot is valid.
        body = bytearray(clean.SIZE)
        body[2:10] = bytes.fromhex("064c064d7c446359")
        body[16:22] = bytes.fromhex("16f778f86359")
        struct.pack_into("<II", body, 28, clean.GOT - clean.START - 10, clean.SLOT - clean.GOT)
        site = Relocation(".rel.dyn", ".dynsym", None, clean.SLOT, 23, 0, None)
        elf = ElfFile("fixture", struct.pack("<I", clean.STORAGE), e_type=3, e_machine=40, e_flags=0x05000002,
                      sections=[Section(0, ".got", 1, 3, clean.SLOT, 0, 4, 0, 0, 4, 4)], symbols=[])
        with patch.object(clean, "relocations", return_value=[site]):
            clean.validate_consumers(elf, body, self.context)
            for offset in (2, 4, 6, 8, 18, 20, 28, 32):
                changed = body.copy()
                changed[offset] ^= 1
                with self.subTest(offset=offset), self.assertRaises(ValueError):
                    clean.validate_consumers(elf, changed, self.context)


if __name__ == "__main__":
    unittest.main()
