"""got-tools-v3.4: span objects (generated C.N, named, foreign), relro local data, data section
names, and C2-only units (a discarded C1/D1 identical to its selected C2/D2)."""

import struct
import unittest
from unittest.mock import patch

from tools import got_generic as g
from tools.elf import ElfFile, Section, Symbol
from tools.project import Relocation

RELRO = ".data.rel.ro.local._ZZN7Vehicle13grabSceneNodeEiPPPvE3C.5"


def sec(index, name, sh_type=1, flags=2, size=0, offset=0, addr=0):
    return Section(index, name, sh_type, flags, addr, offset, size, 0, 0, 4, 0)


def rel(section, type_id, symbol, location, table=".symtab", addend=None):
    return Relocation(".rel", table, section, location, type_id, symbol, addend)


class Retail:
    """Just enough of a retail image: symbols, sections and bytes."""

    def __init__(self, symbols=(), sections=(), data=b"", base=0):
        self.symbols, self.sections, self.data, self.base = list(symbols), list(sections), data, base

    def section_for_address(self, address):
        return next((s for s in self.sections if s.sh_addr <= address < s.sh_addr + s.sh_size), None)

    def read_at(self, address, size):
        return self.data[address - self.base:address - self.base + size]


def dyn(name, value, size, info=0x01):
    return Symbol(name, value, size, info, 0, 7, ".dynsym")


class GeneratedKeyTests(unittest.TestCase):
    def test_compound_literal_length_is_normalised_exactly(self):
        fn = "_ZZN5Menus16ServiceCarRentalC1EPKcE"
        self.assertEqual(g.generated_name_key(fn + "6C.2098"), (fn, "C.N"))
        self.assertEqual(g.generated_name_key(fn + "3C.3"), (fn, "C.N"))
        # Anything else falls back to the .N rule.
        self.assertEqual(g.generated_name_key("_ZZ3fooE1C.3"), ("_ZZ3fooE1C",))
        self.assertEqual(g.generated_name_key("_ZZ3fooE5C.3"), ("_ZZ3fooE5C",))
        self.assertEqual(g.generated_name_key("_ZZ3fooE4C.03"), ("_ZZ3fooE4C",))
        self.assertEqual(g.generated_name_key("_ZZ3fooE5count"), ("_ZZ3fooE5count", "exact"))
        self.assertEqual(g.generated_name_key("CSWTCH.7"), ("CSWTCH",))
        self.assertIsNone(g.generated_name_key("_ZN7WidgetsL13s_languageIdsE"))

    def test_local_data_names_compare_normalised(self):
        self.assertTrue(g.local_objects_match([[0, 48, "_ZZ1fvE3C.5"]], [[0, 48, "_ZZ1fvE6C.1814"]]))
        self.assertTrue(g.local_objects_match([[0, 4, "_ZZ1fvE1x.5"]], [[0, 4, "_ZZ1fvE1x.9"]]))
        self.assertFalse(g.local_objects_match([[0, 4, "_ZZ1fvE1x"]], [[0, 4, "_ZZ1fvE1x.9"]]))
        self.assertFalse(g.local_objects_match([[0, 4, "_ZZ1gvE3C.5"]], [[0, 4, "_ZZ1fvE3C.5"]]))
        # Legacy file-scope statics still match by (offset, size); foreign rows by retail name.
        self.assertTrue(g.local_objects_match([[0, 4, "a"]], [[0, 4, "b"]]))
        self.assertFalse(g.local_objects_match([[0, 4, "a"]], [[0, 4, "b", "foreign"]]))


NAMED = "_ZN7WidgetsL13s_languageIdsE"
START = 0x5c3b74


def span(*rows, size=32):
    return {"address": hex(START), "size": size, "sha256": "0" * 64, "local_objects": [list(r) for r in rows]}


class NamedAndForeignRodataTests(unittest.TestCase):
    def test_row_shapes(self):
        self.assertEqual(g.local_objects(".rodata", span((0, 32, NAMED, "named"))), [(0, 32, NAMED, "named")])
        for row in ((0, 32, "CSWTCH.4", "named"), (0, 32, "_ZZ1fvE1x.3", "named"), (0, 32, "_ZZ1fvE1x", "named"),
                    (0, 32, "__tcf_0", "named"), (0, 32, "_Z1fv.clone.2", "named"), (0, 32, NAMED, "other"),
                    (0, 32, "_ZZ1fvE6C", "C.N")):
            with self.subTest(row), self.assertRaises(ValueError):
                g.local_objects(".rodata", span(row))

    def test_retail_named_and_foreign_objects(self):
        ok = Symbol(NAMED, START, 32, 0x01, 0, 7)
        g.validate_retail_span_symbols(Retail([ok]), ".rodata", span((0, 32, NAMED, "named")))
        g.validate_retail_span_symbols(Retail([ok]), ".rodata", span((0, 32, NAMED, "foreign")))
        for label, symbols, row in (
                ("global", [Symbol(NAMED, START, 32, 0x11, 0, 7)], (0, 32, NAMED, "named")),
                ("exported", [ok, dyn(NAMED, START, 32)], (0, 32, NAMED, "named")),
                ("other name", [ok], (0, 32, NAMED + "x", "named")),
                ("size", [ok], (0, 16, NAMED, "named")),
                ("undeclared", [ok], (0, 32, "_ZZ1fvE1x", "exact"))):
            with self.subTest(label), self.assertRaises(ValueError):
                g.validate_retail_span_symbols(Retail(symbols), ".rodata", span(row))

    def test_compiled_named_needs_the_exact_name(self):
        entry = span((0, 32, NAMED, "named"))
        g.check_compiled_span_symbols([Symbol(NAMED, 0, 32, 0x01, 0, 3)], 3, ".rodata", entry)
        with self.assertRaisesRegex(ValueError, "compiled local objects differ"):
            g.check_compiled_span_symbols([Symbol("_ZL5other", 0, 32, 0x01, 0, 3)], 3, ".rodata", entry)

    def test_compiled_foreign_placeholder_rules(self):
        entry = span((0, 32, NAMED, "foreign"))
        g.check_compiled_span_symbols([Symbol("_ZL11placeholder", 0, 32, 0x01, 0, 3)], 3, ".rodata", entry)
        for name in (NAMED, "_ZZ1fvE1x.3", "CSWTCH.1", "_ZN6Player5s_maxE"):
            with self.subTest(name), self.assertRaisesRegex(ValueError, "placeholder|compiled local objects differ"):
                g.check_compiled_span_symbols([Symbol(name, 0, 32, 0x01, 0, 3)], 3, ".rodata", entry,
                                              frozenset({"_ZN6Player5s_maxE"}))

    def test_validate_spec_rejects_retail_global_names(self):
        base = {"source": "src/x.cpp", "flags": ["-fPIC"], "verification_mode": g.MODE,
                "symbols": {"_Z1fv": {"kind": "code", "address": "0x3b0ee1"}},
                "local_rodata": {".rodata": span((0, 32, "_ZN6Player5s_maxE", "named"))}}
        with patch.object(g, "check_source", lambda *a: None), \
                patch.object(g, "full_rows", lambda base: [("_ZN6Player5s_maxE",)]), \
                self.assertRaisesRegex(ValueError, "retail global"):
            g.validate_spec(base)


class ForeignReferenceTests(unittest.TestCase):
    """Placeholder at +8..+12 of a .bss block; code reaches the block through .LANCHOR0 (offset 0)."""

    def obj(self, literal):
        sections = [sec(0, "", 0, 0), sec(1, ".text._Z1fv", flags=6, size=8, offset=0),
                    sec(2, ".bss", sh_type=8, flags=3, size=16), sec(3, ".data", flags=3, size=8, offset=8)]
        symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol(".LANCHOR0", 0, 0, 0x00, 0, 2), Symbol("", 0, 0, 0x03, 0, 2)]
        data = bytes(4) + struct.pack("<i", literal) + bytes(8)
        return ElfFile("unit.o", data, 1, 40, 0, 0x05000000, sections, symbols)

    ROWS = [[0, 8, "_ZZ1fvE5count"], [8, 4, "_ZZN1A1bEvE5count", "foreign"], [12, 4, "vHalf"]]

    def check(self, literal, relocs):
        compiled = self.obj(literal)
        with patch.object(g, "relocations", lambda elf: iter(relocs)):
            g.check_foreign_unreferenced(compiled, 2, self.ROWS, ".bss")

    def test_reference_by_address(self):
        self.check(12, [rel(1, g.R_ARM_GOTOFF32, 1, 4)])          # anchor + 12: vHalf
        self.check(4, [rel(1, g.R_ARM_GOTOFF32, 2, 4)])           # section symbol + 4
        for label, literal, symbol in (("anchor literal", 8, 1), ("section symbol", 11, 2)):
            with self.subTest(label), self.assertRaisesRegex(ValueError, "references foreign"):
                self.check(literal, [rel(1, g.R_ARM_GOTOFF32, symbol, 4)])

    def test_placeholder_carries_no_relocation(self):
        with self.assertRaisesRegex(ValueError, "carries a relocation"):
            self.check(0, [rel(2, g.R_ARM_ABS32, 1, 8)])


class ForeignDataWordTests(unittest.TestCase):
    def test_abs32_word_into_placeholder(self):
        sections = [sec(0, "", 0, 0), sec(1, ".bss", sh_type=8, flags=3, size=16),
                    sec(2, ".data", flags=3, size=4, offset=0)]
        symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol("", 0, 0, 0x03, 0, 1)]
        compiled = ElfFile("unit.o", struct.pack("<i", 9), 1, 40, 0, 0x05000000, sections, symbols)
        with patch.object(g, "relocations", lambda elf: iter([rel(2, g.R_ARM_ABS32, 1, 0)])), \
                self.assertRaisesRegex(ValueError, "references foreign"):
            g.check_foreign_unreferenced(compiled, 1, ForeignReferenceTests.ROWS, ".bss")


def relro_entry(**changes):
    entry = {"address": "0x63d328", "size": 16, "kind": "relro", "sha256": "0" * 64,
             "objects": [[0, 16, "_ZZN7Vehicle13grabSceneNodeEiPPPvE3C.5"]], "relocations": [0, 8]}
    entry.update(changes)
    return entry


class RelroSchemaAndRetailTests(unittest.TestCase):
    def test_schema(self):
        g.local_data_of({"local_data": {RELRO: relro_entry()}})
        g.local_data_of({"local_data": {".data.rel.ro.local": relro_entry()}})
        for label, name, entry in (
                ("not relro name", ".data.rel.ro", relro_entry()),
                ("data.rel.local", ".data.rel.local.x", relro_entry()),
                ("unaligned word", RELRO, relro_entry(relocations=[2])),
                ("word past span", RELRO, relro_entry(relocations=[16])),
                ("unsorted", RELRO, relro_entry(relocations=[8, 0])),
                ("no relocations key", RELRO, {k: v for k, v in relro_entry().items() if k != "relocations"}),
                ("foreign row", RELRO, relro_entry(objects=[[0, 16, "x", "foreign"]])),
                ("data kind on relro name", RELRO, relro_entry(kind="data"))):
            with self.subTest(label), self.assertRaises(ValueError):
                g.local_data_of({"local_data": {name: entry}})

    def retail(self, relocs, data=bytes(16)):
        owner = Section(7, ".data.rel.ro", 1, 3, 0x63d000, 0, 0x1000, 0, 0, 8, 0)
        symbols = [Symbol("_ZZN7Vehicle13grabSceneNodeEiPPPvE6C.1814", 0x63d328, 16, 0x01, 0, 7)]
        image = Retail(symbols, [owner], data, base=0x63d328)
        entry = relro_entry(sha256=g.digest(data))
        with patch.object(g, "relocations", lambda elf: iter(relocs)):
            g.validate_retail_local_data(image, RELRO, entry)

    def test_retail_relative_sites(self):
        good = [Relocation(".rel.dyn", ".dynsym", None, 0x63d328, 23, 0, None),
                Relocation(".rel.dyn", ".dynsym", None, 0x63d330, 23, 0, None)]
        self.retail(good)
        for label, relocs in (("missing", good[:1]),
                              ("extra", good + [Relocation(".rel.dyn", ".dynsym", None, 0x63d32c, 23, 0, None)]),
                              ("symbolic", [good[0], Relocation(".rel.dyn", ".dynsym", None, 0x63d330, 2, 5, None)])):
            with self.subTest(label), self.assertRaisesRegex(ValueError, "dynamic relocations differ"):
                self.retail(relocs)


class RelroObjectTests(unittest.TestCase):
    def check(self, relocs, offsets=(0, 8), placed=(2,)):
        sections = [sec(0, "", 0, 0), sec(1, RELRO, flags=3, size=16), sec(2, ".rodata.str1.4", size=32),
                    sec(3, ".text._Z1fv", flags=6, size=8)]
        symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol("", 0, 0, 0x03, 0, 2), Symbol("_Z1gv", 0, 0, 0x10, 0, 0),
                   Symbol("_ZL1s", 4, 4, 0x11, 0, 2), Symbol("", 0, 0, 0x03, 0, 3)]
        compiled = ElfFile("unit.o", bytes(64), 1, 40, 0, 0x05000000, sections, symbols)
        with patch.object(g, "relocations", lambda elf: iter(relocs)):
            g.check_relro_relocations(compiled, 1, relro_entry(relocations=list(offsets)), set(placed), RELRO)

    def test_abs32_to_placed_locals_only(self):
        self.check([rel(1, g.R_ARM_ABS32, 1, 0), rel(1, g.R_ARM_ABS32, 1, 8)])
        for label, relocs in (("undefined", [rel(1, g.R_ARM_ABS32, 2, 0), rel(1, g.R_ARM_ABS32, 1, 8)]),
                              ("global", [rel(1, g.R_ARM_ABS32, 3, 0), rel(1, g.R_ARM_ABS32, 1, 8)]),
                              ("REL32", [rel(1, g.R_ARM_REL32, 1, 0), rel(1, g.R_ARM_ABS32, 1, 8)]),
                              ("RELA", [rel(1, g.R_ARM_ABS32, 1, 0, addend=0), rel(1, g.R_ARM_ABS32, 1, 8)]),
                              ("unplaced", [rel(1, g.R_ARM_ABS32, 4, 0), rel(1, g.R_ARM_ABS32, 1, 8)])):
            with self.subTest(label), self.assertRaisesRegex(ValueError, "one R_ARM_ABS32"):
                self.check(relocs)
        with self.assertRaisesRegex(ValueError, "relocated words differ"):
            self.check([rel(1, g.R_ARM_ABS32, 1, 0)])


class Linked:
    def __init__(self, relocs, relcount, relsz, sections):
        self.relocs, self.sections = relocs, sections
        self.data = struct.pack("<II", g.DT_RELCOUNT, relcount) + struct.pack("<II", g.DT_RELSZ, relsz)

    def section(self, name):
        return next(s for s in self.sections if s.name == name)

    def sections_named(self, name):
        return [s for s in self.sections if s.name == name]


GOT = Section(1, ".got", 1, 3, 0x673b88, 0, 0x100, 0, 0, 4, 0)
DYNAMIC = Section(2, ".dynamic", 6, 3, 0x673aa0, 0, 16, 0, 0, 4, 0)
RELDYN = Section(3, ".rel.dyn", 9, 2, 0xd00000, 0, 24, 0, 0, 4, 0)
RELPLT = Section(4, ".rel.plt", 9, 2, 0xd00018, 0, 8, 0, 0, 4, 0)


def site(location, type_id=23, section=".rel.dyn", symbol=0):
    return Relocation(section, ".dynsym", None, location, type_id, symbol, None)


class RelroLinkTests(unittest.TestCase):
    SPANS = {(0x63d328, 16): [0x63d328, 0x63d330]}

    def sites(self, relocs, spans=None):
        linked = Linked(relocs, 0, 0, [GOT, DYNAMIC, RELDYN, RELPLT])
        with patch.object(g, "relocations", lambda elf: iter(relocs)):
            g.validate_dynamic_relocation_sites(linked, [], self.SPANS if spans is None else spans)

    def test_exact_declared_relative_sites(self):
        self.sites([site(0x673c00), site(0x63d328), site(0x63d330)])
        for label, relocs in (("missing", [site(0x63d328)]),
                              ("undeclared word", [site(0x63d328), site(0x63d330), site(0x63d32c)]),
                              ("symbolic", [site(0x63d328), site(0x63d330, type_id=2, symbol=4)]),
                              ("duplicate", [site(0x63d328), site(0x63d328), site(0x63d330)])):
            with self.subTest(label), self.assertRaises(ValueError):
                self.sites(relocs)
        with self.assertRaisesRegex(ValueError, "outside the proven GOT"):
            self.sites([site(0x63d328)], spans={})

    def rel_dyn(self, relocs, relcount, relsz, sections=(GOT, DYNAMIC, RELDYN, RELPLT)):
        linked = Linked(relocs, relcount, relsz, list(sections))
        with patch.object(g, "relocations", lambda elf: iter(relocs)):
            g.validate_linked_rel_dyn(linked)

    def test_counts_order_and_layout(self):
        good = [site(0x63d328), site(0x63d330), site(0x673c00, type_id=21, symbol=3)]
        self.rel_dyn(good, 2, 24)
        with self.assertRaisesRegex(ValueError, "first"):
            self.rel_dyn([good[2], good[0], good[1]], 2, 24)
        with self.assertRaisesRegex(ValueError, "DT_RELCOUNT"):
            self.rel_dyn(good, 1, 24)
        with self.assertRaisesRegex(ValueError, "DT_RELCOUNT"):
            self.rel_dyn(good, 2, 16)
        moved = Section(5, ".seeds", 1, 6, 0xd00010, 0, 16, 0, 0, 4, 0)
        with self.assertRaisesRegex(ValueError, "overlap"):
            self.rel_dyn(good, 2, 24, (GOT, DYNAMIC, RELDYN, RELPLT, moved))


class SectionNameTests(unittest.TestCase):
    def names(self, data_name, kind=None, exec_name=".text._Z1fv", extra=None):
        spec = {"symbols": {"_Z1fv": {"kind": "code", "address": "0x1001"}}}
        if kind is None:
            spec["local_rodata"] = {data_name: {"address": "0x5c0000", "size": 4, "sha256": "0" * 64}}
        else:
            entry = {"address": "0xaa0000", "size": 4, "kind": kind, "objects": [[0, 4, "_ZL1x"]]}
            spec["local_data"] = {data_name: entry}
        sections = [sec(0, "", 0, 0), sec(1, exec_name, flags=6, size=4), sec(2, data_name, size=4)]
        symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol("_Z1fv", 1, 4, 0x12, 0, 1), Symbol("_ZL1x", 0, 4, 0x01, 0, 2)]
        compiled = ElfFile("unit.o", bytes(8), 1, 40, 0, 0x05000000, sections, symbols)
        with patch.object(g, "validate_spec", lambda s, root=None: ({}, {}, s.get("local_rodata", {}))):
            return g.check_section_names(compiled, spec)

    def test_custom_names_are_recorded(self):
        self.assertEqual(self.names(".rodata"), [])
        self.assertEqual(self.names(".rodata._ZL1x"), [])
        self.assertEqual(self.names(".rodata.ai_transitions"), [".rodata.ai_transitions"])
        self.assertEqual(self.names(".bss.mine", kind="bss"), [".bss.mine"])

    def test_forbidden_names(self):
        for name in (".text.data", ".init_array.x", ".ctors", ".tdata", ".data.rel.ro.x", ".got.x", ".dynamic",
                     ".note.x", ".ARM.attributes", ".gnu.x", ".rodata._Z1fv"):
            with self.subTest(name), self.assertRaises(ValueError):
                self.names(name)
        with self.assertRaises(ValueError):
            self.names(".data.rel.ro.local", kind="data")

    def test_code_keeps_gcc_names(self):
        with self.assertRaisesRegex(ValueError, "executable sections"):
            self.names(".rodata", exec_name=".text.hot")


class DiscardedTwinTests(unittest.TestCase):
    C1, C2 = "_ZN6MenuFX5StateC1EPKc", "_ZN6MenuFX5StateC2EPKc"

    def test_twin_lookup(self):
        self.assertEqual(g.discarded_twin(self.C1, {self.C2}), self.C2)
        self.assertEqual(g.discarded_twin("_ZN1AD1Ev", {"_ZN1AD2Ev"}), "_ZN1AD2Ev")
        self.assertIsNone(g.discarded_twin(self.C1, set()))
        self.assertIsNone(g.discarded_twin("_ZN1AD0Ev", {"_ZN1AD2Ev"}))

    def check(self, c1_bytes=b"\x01\x02\x03\x04", relocs=None):
        sections = [sec(0, "", 0, 0), sec(1, ".text." + self.C1, flags=6, size=4, offset=0),
                    sec(2, ".text." + self.C2, flags=6, size=4, offset=4)]
        symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol(self.C1, 1, 4, 0x22, 0, 1), Symbol(self.C2, 1, 4, 0x22, 0, 2),
                   Symbol("strcpy", 0, 0, 0x10, 0, 0), Symbol("strlen", 0, 0, 0x10, 0, 0)]
        compiled = ElfFile("unit.o", c1_bytes + b"\x01\x02\x03\x04", 1, 40, 0, 0x05000000, sections, symbols)
        relocs = relocs if relocs is not None else [rel(1, 10, 3, 0), rel(2, 10, 3, 0)]
        with patch.object(g, "relocations", lambda elf: iter(relocs)):
            g.check_discarded_twins(compiled, {"symbols": {self.C2: {}}}, {1: self.C1})

    def test_identical_twin_only(self):
        self.check()
        with self.assertRaisesRegex(ValueError, "identical"):
            self.check(c1_bytes=b"\x01\x02\x03\x05")
        with self.assertRaisesRegex(ValueError, "identical"):
            self.check(relocs=[rel(1, 10, 4, 0), rel(2, 10, 3, 0)])
        with self.assertRaisesRegex(ValueError, "identical"):
            self.check(relocs=[rel(1, 10, 3, 2), rel(2, 10, 3, 0)])

    def test_schema_accepts_c1_only_with_selected_c2(self):
        base = {"source": "src/x.cpp", "flags": ["-fPIC"], "verification_mode": g.MODE,
                "symbols": {self.C2: {"kind": "code", "address": "0x35cb9d"}}, "discarded_definitions": [self.C1]}
        with patch.object(g, "check_source", lambda *a: None):
            g.validate_spec(base)
            with self.assertRaises(ValueError):
                g.validate_spec({**base, "symbols": {"_Z1fv": {"kind": "code", "address": "0x35cb9d"}}})


if __name__ == "__main__":
    unittest.main()
