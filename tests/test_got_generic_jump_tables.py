"""GCC switch jump tables: `.rodata.<fn>` words of R_ARM_REL32 against the owning function's section."""

import hashlib
import os
from pathlib import Path
import struct
import unittest
from unittest.mock import patch

from tools import got_generic as g
from tools.elf import ElfFile, Section, Symbol, SHT_GROUP
from tools.project import Relocation

FN, OTHER = "_ZNK13CameraManager14isActiveCameraEi", "_Z5otherv"
TABLE = ".rodata." + FN
TEXT, ROD, REL, TEXT2, GROUP = 1, 2, 3, 4, 5
CASES = (0x20, 0x24, 0x30)          # case offsets inside FN (size 0x40)
LITERAL = 0x38                      # FN+0x38 holds the GOTOFF32 literal (implicit addend 0)


def sec(index, name, sh_type=1, flags=6, size=0, offset=0, info=0):
    return Section(index, name, sh_type, flags, 0, offset, size, 0, info, 4, 0)


def entry(size=12, address="0x5c2b30"):
    return {"address": address, "size": size, "sha256": "0" * 64}


def spec(**tables):
    return {"symbols": {FN: {"kind": "code", "address": "0x3502ad"}, OTHER: {"kind": "code", "address": "0x350311"}},
            "jump_tables": tables or {TABLE: entry()}}


def rel(section, type_id, symbol, location):
    return Relocation(".rel", ".symtab", section, location, type_id, symbol, None)


class Fixture:
    """A synthetic object: FN (0x40), its 3-word table, OTHER (0x10), optional section group."""

    def __init__(self, words=None, table_size=12, group=None):
        words = list(words if words is not None else (c + 4 * i for i, c in enumerate(CASES)))
        text = bytearray(0x40)
        self.data = bytes(text) + b"".join(struct.pack("<i", w) for w in words).ljust(table_size, b"\0") + bytes(16)
        self.sections = [sec(0, "", 0, 0), sec(TEXT, ".text." + FN, size=0x40),
                         sec(ROD, TABLE, flags=2, size=table_size, offset=0x40),
                         sec(REL, ".rel" + TABLE, sh_type=9, flags=0x40, info=ROD),
                         sec(TEXT2, ".text." + OTHER, size=0x10, offset=0x40 + table_size)]
        if group is not None:
            payload = struct.pack(f"<{len(group) + 1}I", 1, *group)
            self.sections.append(Section(GROUP, ".group", SHT_GROUP, 0, 0, len(self.data), len(payload), 0, 0, 4, 4))
            self.data += payload
        self.symbols = [Symbol("", 0, 0, 0, 0, 0),
                        Symbol("", 0, 0, 0x03, 0, TEXT),            # 1: section symbol of .text.FN
                        Symbol(FN, 1, 0x40, 0x12, 0, TEXT),         # 2
                        Symbol(".L5", 0, 0, 0x00, 0, ROD),          # 3: table start label
                        Symbol("$d", 0, 0, 0x00, 0, ROD),           # 4
                        Symbol(OTHER, 1, 0x10, 0x12, 0, TEXT2),     # 5
                        Symbol("", 0, 0, 0x03, 0, TEXT2),           # 6: section symbol of .text.OTHER
                        Symbol("_ZL3tab", 0, 12, 0x11, 0, ROD),     # 7: a named object (only when used)
                        Symbol(".L9", 4, 0, 0x00, 0, ROD)]          # 8: a label that is not a table start
        self.relocs = [rel(ROD, g.R_ARM_REL32, 1, 4 * i) for i in range(len(CASES))]
        self.relocs.append(rel(TEXT, g.R_ARM_GOTOFF32, 3, LITERAL))

    def layout(self, spec_=None, drop_symbols=(7, 8)):
        symbols = [s if i not in drop_symbols else Symbol("", 0, 0, 0, 0, 0) for i, s in enumerate(self.symbols)]
        obj = ElfFile("unit.o", self.data, 1, 40, 0, 0x05000000, self.sections, symbols)
        selected = {TEXT: (None, 0x3502ac, None, [symbols[2]]), TEXT2: (None, 0x350310, None, [symbols[5]])}
        with patch.object(g, "relocations", lambda elf: iter(self.relocs)):
            return g.jump_table_layout(obj, spec_ or spec(), selected)


class JumpTableSchemaTests(unittest.TestCase):
    def test_declaration_shape(self):
        self.assertEqual(g.jump_tables_of(spec()), {TABLE: entry()})
        for label, tables in {"not the owner's section": {".rodata." + "_Z4nonev": entry()},
                              "shared -fno-data-sections rodata": {".rodata": entry()},
                              "size not words": {TABLE: entry(size=10)},
                              "unaligned": {TABLE: entry(address="0x5c2b32")},
                              "extra key": {TABLE: {**entry(), "local_objects": []}}}.items():
            with self.subTest(label), self.assertRaises(ValueError):
                g.jump_tables_of(spec(**tables))
        with self.assertRaises(ValueError):
            g.jump_tables_of({**spec(), "jump_tables": {}})

    def test_a_section_name_is_in_one_mapping_only(self):
        base = {"source": "src/x.cpp", "flags": ["-fPIC"], "verification_mode": g.MODE, **spec()}
        for key, value in (("local_rodata", {TABLE: entry()}),
                           ("local_data", {TABLE: {"address": "0x700000", "size": 12, "kind": "bss", "objects": []}})):
            with self.subTest(key), patch.object(g, "check_source", lambda *a: None), \
                    self.assertRaisesRegex(ValueError, "only one of|both local_rodata|local_data requires"):
                g.validate_spec({**base, key: value})


class JumpTableObjectTests(unittest.TestCase):
    def test_gcc_shape_is_accepted(self):
        (index, row), = Fixture().layout().items()
        self.assertEqual((index, row["function"], row["address"], row["labels"]), (ROD, FN, 0x5c2b30, {0}))

    def test_relocation_shape(self):
        cases = {
            "word without relocation": lambda f: f.relocs.pop(1),
            "two relocations on one word": lambda f: f.relocs.append(rel(ROD, g.R_ARM_REL32, 1, 4)),
            "ABS32 entry": lambda f: f.relocs.__setitem__(0, rel(ROD, g.R_ARM_ABS32, 1, 0)),
            "global target": lambda f: f.relocs.__setitem__(0, rel(ROD, g.R_ARM_REL32, 2, 0)),
            "undefined target": lambda f: f.relocs.__setitem__(0, rel(ROD, g.R_ARM_REL32, 0, 0)),
            "RELA addend": lambda f: f.relocs.__setitem__(0, Relocation(".rela", ".symtab", ROD, 0,
                                                                        g.R_ARM_REL32, 1, 0)),
            "another function's section": lambda f: f.relocs.__setitem__(0, rel(ROD, g.R_ARM_REL32, 6, 0)),
        }
        for label, mutate in cases.items():
            fixture = Fixture()
            mutate(fixture)
            with self.subTest(label), self.assertRaisesRegex(ValueError, TABLE):
                fixture.layout()

    def test_case_targets_stay_inside_the_owning_function(self):
        for label, case in {"past the symbol": 0x40, "in padding before": -4, "odd": 0x21,
                            "in another function": 0x44}.items():
            words = [c + 4 * i for i, c in enumerate(CASES)]
            words[1] = case + 4
            with self.subTest(label), self.assertRaisesRegex(ValueError, "outside"):
                Fixture(words).layout()

    def test_section_contents_and_size(self):
        with self.assertRaisesRegex(ValueError, "differs from its declaration"):
            Fixture(table_size=16).layout()          # shared rodata: more bytes than the declared table
        with self.assertRaisesRegex(ValueError, "named symbols"):
            Fixture().layout(drop_symbols=(8,))       # _ZL3tab: a named object in the table section
        writable = Fixture()
        writable.sections[ROD] = sec(ROD, TABLE, flags=3, size=12, offset=0x40)
        with self.assertRaisesRegex(ValueError, "differs from its declaration"):
            writable.layout()

    def test_single_owner(self):
        foreign = Fixture()
        foreign.relocs.append(rel(TEXT2, g.R_ARM_GOTOFF32, 3, 8))
        with self.assertRaisesRegex(ValueError, "other than by a GOTOFF literal"):
            foreign.layout()
        absolute = Fixture()
        absolute.relocs[-1] = rel(TEXT, g.R_ARM_ABS32, 3, LITERAL)
        with self.assertRaisesRegex(ValueError, "other than by a GOTOFF literal"):
            absolute.layout()
        inner = Fixture()
        inner.relocs[-1] = rel(TEXT, g.R_ARM_GOTOFF32, 8, LITERAL)   # .L9: not a table start
        with self.assertRaisesRegex(ValueError, "table start"):
            inner.layout(drop_symbols=(7,))
        unreferenced = Fixture()
        unreferenced.relocs.pop()
        with self.assertRaisesRegex(ValueError, "start is not referenced"):
            unreferenced.layout()

    def test_section_group_membership(self):
        Fixture(group=[TEXT, ROD, REL]).layout()
        with self.assertRaisesRegex(ValueError, "section group"):
            Fixture(group=[TEXT, ROD, REL, TEXT2]).layout()


RETAIL = os.environ.get("MIAMI_RETAIL_SO", "")
TABLES = {"_ZNK13CameraManager14isActiveCameraEi": ("0x3502ad", "0x5c2b30", 24),
          "_ZN18SideMissionManager6updateEj": ("0x2e44b9", "0x5bb960", 28),
          "_ZN12SoundManager4initEv": ("0x36f819", "0x5c5274", 212)}


@unittest.skipUnless(RETAIL and Path(RETAIL).is_file(), "MIAMI_RETAIL_SO not set")
class RetailJumpTableTests(unittest.TestCase):
    def test_repro_tables_and_rejections(self):
        retail = ElfFile.load(RETAIL)
        for fn, (code, table, size) in TABLES.items():
            spec_ = {"symbols": {fn: {"kind": "code", "address": code}}}
            good = {"address": table, "size": size,
                    "sha256": hashlib.sha256(retail.read_at(int(table, 16), size)).hexdigest()}
            g.validate_retail_jump_table(retail, spec_, ".rodata." + fn, good)
            with self.subTest(fn), self.assertRaisesRegex(ValueError, "bytes differ"):
                g.validate_retail_jump_table(retail, spec_, ".rodata." + fn, {**good, "sha256": "0" * 64})
            overlap = {"address": hex(int(code, 16) & ~1), "size": 4,
                       "sha256": hashlib.sha256(retail.read_at(int(code, 16) & ~1, 4)).hexdigest()}
            with self.subTest(fn), self.assertRaisesRegex(ValueError, "non-writable PROGBITS"):
                g.validate_retail_jump_table(retail, spec_, ".rodata." + fn, overlap)


if __name__ == "__main__":
    unittest.main()
