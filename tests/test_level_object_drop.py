"""Pure tests for the dedicated LevelObject verification contract."""
from copy import deepcopy
from dataclasses import replace
import struct
from types import SimpleNamespace
from unittest import TestCase

from tools import build
from tools.elf import Symbol
from tools.level_object_drop import (
    CONTEXT_SHA256, EXTERNAL_FUNCTIONS, INPUT, PROFILE, ROLES, SELECTED_SHA256,
    START, TARGET, UNIT, check_record, validate_roles,
)
from tools.level_object_drop_context import map_ownership, stored_loads, validate_manifest
from tools.project import CONFIG, Relocation


def fixture_roles():
    # Synthetic frame used only to exercise the relocation validator.
    code = bytearray(100)
    symbols = [Symbol("", 0, 0, 0, 0, 0)]
    entries = []
    for index, (offset, kind, name, addend) in enumerate(ROLES, 1):
        if kind == 10:
            code[offset:offset + 4] = bytes.fromhex("fff7feff")
        else:
            struct.pack_into("<i", code, offset, addend)
        entries.append(Relocation(".rel" + INPUT, ".symtab", 4, offset, kind, index, None, 4))
        symbols.append(Symbol(name, 0, 0, 0x10, 0, 0))
    return code, entries, symbols


def example_map():
    return f"""Linker script and memory map

.level_object_drop
                {START:#x} 0x64
 {UNIT}.o({INPUT})
 {INPUT}
                {START:#x} 0x64 {UNIT}.o
                {START:#x} LevelObject::dropSceneNode()

.dynamic        0x673aa0 0xd0
""".encode()


def example_loads():
    raw = bytearray(0x400)
    struct.pack_into("<I", raw, 28, 52)
    struct.pack_into("<HH", raw, 42, 32, 2)
    struct.pack_into("<8I", raw, 52, 1, 0x100, START, START, 100, 100, 5, 4)
    # An unrelated stored segment stays entirely before the original array.
    struct.pack_into("<8I", raw, 84, 1, 0x200, 0x6773e0, 0x6773e0, 24, 24, 6, 4)
    section = SimpleNamespace(name=".level_object_drop", sh_addr=START, sh_size=100,
                              sh_offset=0x100, sh_flags=6, is_exec=True)
    return raw, section


class LevelObjectDropProfileTests(TestCase):
    def setUp(self):
        self.spec = deepcopy(CONFIG["units"][UNIT])
        self.manifest = build.got_manifest(self.spec)

    def test_config_and_record(self):
        validate_manifest(self.manifest)
        record = {"verification": "got_linked_code", "external_functions": EXTERNAL_FUNCTIONS,
                  "external_globals": self.spec["external_globals"], "context_sha256": CONTEXT_SHA256,
                  "context_profile": PROFILE, "origin": "game", "section": ".text",
                  "size": 100, "sha256": SELECTED_SHA256}
        self.assertEqual(build.validate_unit_record(self.spec, record), EXTERNAL_FUNCTIONS)
        for key, value in (("size", 100.0), ("context_profile", "miami-character-onspawn-v1"),
                           ("sha256", "0" * 64), ("origin", "libraries")):
            with self.subTest(key=key), self.assertRaises(ValueError):
                check_record(self.spec, {**record, key: value}, EXTERNAL_FUNCTIONS)

    def test_config_rejects_different_source_flags_profile_and_extent(self):
        for key, value in (("source", "src/game/world/LevelObject.cpp"), ("flags", ["-O0"]),
                           ("context", "config/android-arm-character-onspawn-context.json"),
                           ("verification_mode", "miami_character_onspawn_v1"),
                           ("symbols", {TARGET: {"kind": "code", "address": hex(START)}})):
            with self.subTest(key=key), self.assertRaises(ValueError):
                build.got_manifest({**self.spec, key: value})

    def test_manifest_rejects_modified_got_and_storage(self):
        wrong = deepcopy(self.manifest)
        wrong["got"]["relocations"][0]["type"] = 23
        with self.assertRaisesRegex(ValueError, "semantic hash"):
            validate_manifest(wrong)
        wrong = deepcopy(self.manifest)
        table, = wrong["external_globals"].values()
        table["storage"]["load_segment"]["file_size"] = "0x44475"
        with self.assertRaisesRegex(ValueError, "initialized-mutable"):
            validate_manifest(wrong)

    def test_manifest_rejects_dso_reordering(self):
        wrong = deepcopy(self.manifest)
        wrong["dsos"][0], wrong["dsos"][1] = wrong["dsos"][1], wrong["dsos"][0]
        with self.assertRaisesRegex(ValueError, "manifest hash"):
            validate_manifest(wrong)

    def test_original_call_and_got_relocations(self):
        code, entries, symbols = fixture_roles()
        validate_roles(code, entries, symbols, 4)
        for index, changes in ((0, {"symbol_index": 2}), (1, {"type_id": 26}),
                               (2, {"addend": -4}), (3, {"location": 96}), (4, {"overlap_width": 8})):
            with self.subTest(index=index), self.assertRaises(ValueError):
                changed = entries[:]
                changed[index] = replace(changed[index], **changes)
                validate_roles(code, changed, symbols, 4)
        struct.pack_into("<i", code, 92, 84)
        with self.assertRaisesRegex(ValueError, "GOT literal addend"):
            validate_roles(code, entries, symbols, 4)
        code, entries, symbols = fixture_roles()
        code[50] = 255
        with self.assertRaisesRegex(ValueError, "Thumb call addend"):
            validate_roles(code, entries, symbols, 4)

    def test_map_requires_the_sole_canonical_input(self):
        raw = example_map()
        self.assertEqual(map_ownership(raw).output_size, 100)
        for broken in (
            raw.replace(b" 0x64", b" 0x66", 1),
            raw.replace(b" 0x64 level-object", b" 0x64 another-object", 1),
            raw.replace(b"\n.dynamic", b"\n *fill* 0x2a1e56 0x2\n.dynamic"),
            raw + f"\n {INPUT} 0x2a1df4 0x64 stray.o\n".encode(),
        ):
            with self.subTest(broken=broken), self.assertRaises(ValueError):
                map_ownership(broken)

    def test_file_backed_loads_must_own_sections_and_exclude_table_gaps(self):
        raw, section = example_loads()
        self.assertEqual(stored_loads(SimpleNamespace(data=raw), [section]), {section.name: 0})
        struct.pack_into("<II", raw, 84 + 16, 28, 28)
        with self.assertRaisesRegex(ValueError, "duplicate the mutable pool"):
            stored_loads(SimpleNamespace(data=raw), [section])
        raw, section = example_loads()
        section.sh_offset += 4
        with self.assertRaisesRegex(ValueError, "does not own"):
            stored_loads(SimpleNamespace(data=raw), [section])
