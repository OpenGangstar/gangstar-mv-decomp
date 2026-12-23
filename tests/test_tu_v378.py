"""got-tools-v3.7.8: split-TU destructor families, local-extra clone resolution, virtual-thunk
companions, shared plain .rodata jump tables, and the smaller v3.7.8 rows."""

import json
import tempfile
import unittest
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch

from tools import got_generic as g
from tools import tu_rules as r
from tools.project import Relocation
from tests.test_tu_v376 import CAR, D0, D1, ForeignComdatTests, code_extra, foreign_object


class StructorFamilyTests(unittest.TestCase):
    """CGameFactory.cpp's CLightFactory D0 (selected, kept_weak) beside Application.cpp's WEAK D1."""

    def test_structor_siblings(self):
        self.assertEqual(g.structor_siblings("_ZN13CLightFactoryD0Ev"),
                         {"_ZN13CLightFactoryD1Ev", "_ZN13CLightFactoryD2Ev"})
        self.assertEqual(g.structor_siblings("_ZN1AC2Ei"), {"_ZN1AC1Ei"})
        self.assertEqual(g.structor_siblings("_ZN1A1fEv"), set())

    def check(self, selected, sites=()):
        spec = {"verification_mode": r.TU_MODE, "tu": dict(CAR),
                "symbols": {name: {"kind": "code", "address": "0x1"} for name in selected},
                "extra_definitions": [D1], "foreign_comdats": {D1: ForeignComdatTests.DIGESTS}}
        with patch.object(g, "selected_layout", return_value=({1: (".text." + selected[0], 0, 8, [])}, {})), \
                patch.object(g, "relocations", return_value=list(sites)):
            return g.check_foreign_comdats(foreign_object(), spec, [code_extra(D1, 0x3459d4, 24)])

    def test_unreferenced_foreign_d1_beside_its_selected_d0(self):
        self.assertEqual(self.check([D0]), {D1: [f"structor sibling {D0}"]})

    def test_unreferenced_foreign_d1_without_a_selected_sibling_is_refused(self):
        with self.assertRaisesRegex(ValueError, "not referenced by a selected function"):
            self.check(["_ZN3Car4fireEv"])

    def rules(self, symbols, foreign, discarded):
        rows = {0x2db33c: {"tu": "CGameFactory.cpp", "file_symbol_index": "5474"}}
        spec = {"source": "src/game/rendering/CGameFactory.cpp", "verification_mode": r.TU_MODE,
                "tu": {"name": "CGameFactory.cpp", "file_symbol_index": 5474},
                "symbols": {name: {"kind": "code", "address": "0x2db33d"} for name in symbols},
                "discarded_definitions": discarded}
        if foreign:
            spec["foreign_comdats"] = {name: ForeignComdatTests.DIGESTS for name in foreign}
        return r.check_units({"tu-cgame-factory": spec}, rows, [], {}, set(), set(), lambda p: "")

    def test_d2_beside_a_foreign_d1_and_selected_d0(self):
        d0, d1, d2 = "_ZN13CLightFactoryD0Ev", "_ZN13CLightFactoryD1Ev", "_ZN13CLightFactoryD2Ev"
        self.assertEqual(self.rules([d0], [d1], [d2]), [])
        for symbols, foreign in (([d0], []), ([], [d1]), (["_ZN3Car4fireEv"], [d1])):
            with self.subTest(symbols=symbols, foreign=foreign):
                errors = self.rules(symbols or ["_ZN3Car4fireEv"], foreign, [d2])
                self.assertTrue(any("no selected C2/D2 twin or D1/C1 sibling" in e for e in errors), errors)


class ThumbNopPaddingTests(unittest.TestCase):
    """world's IReferenceCounted::onDelete: a 2-byte foreign COMDAT body padded with 0x46c0."""

    def compiled(self, fill, is_exec=True):
        section = SimpleNamespace(name=".text._ZN1A1fEv", index=1, sh_offset=0, sh_size=4, is_exec=is_exec)
        image = SimpleNamespace(data=b"\x70\x47" + fill, section=lambda name: section)
        return image

    def run_check(self, fill, is_exec=True, symbols=()):
        extra = {"name": "_ZN1A1fEv", "section": ".text._ZN1A1fEv", "retail_size": 2, "size": 4}
        with patch.object(g, "relocations", return_value=[]), \
                patch.object(g, "_symbol_table", return_value=list(symbols)):
            g.check_referrer_padding(self.compiled(fill, is_exec), extra)

    def test_nop_fill_in_code(self):
        self.run_check(b"\xc0\x46")
        self.run_check(b"\0\0")

    def test_refusals(self):
        for fill, is_exec in ((b"\xc0\x47", True), (b"\xc0\x46", False), (b"\x01\0", True)):
            with self.subTest(fill=fill, is_exec=is_exec), \
                    self.assertRaisesRegex(ValueError, "padding is not zero"):
                self.run_check(fill, is_exec)


class CloneByAddressTests(unittest.TestCase):
    """ui-1 Character: CMatrix4 copy-ctor `.clone.2` repeats in .symtab; 0x3139c1 picks one."""
    NAME = "_ZN6glitch4core8CMatrix4IfEC1ERKS2_NS2_12eConstructorE.clone.2"
    ROWS = {0x313900: {"tu": "Character.cpp", "file_symbol_index": "609"},
            0x313a00: {"tu": "Character.cpp", "file_symbol_index": "609"}}

    def error(self, clones, address=0x3139c1):
        return r.clone_location_error(self.ROWS, {self.NAME: clones}, self.NAME, address, ("Character.cpp", "609"))

    def test_repeated_name_resolved_by_address(self):
        self.assertIsNone(self.error([(0x2a0001, 40, 12), (0x3139c1, 40, 609)]))
        self.assertIsNone(self.error([(0x3139c1, 40, 609)], address=0x3139c0))  # Thumb bit cleared

    def test_refusals(self):
        self.assertIn("is not one LOCAL FUNC", self.error([(0x2a0001, 40, 12)]))
        self.assertIn("is not one LOCAL FUNC", self.error([(0x3139c1, 40, 609), (0x3139c0, 40, 609)]))
        self.assertIn("file group", self.error([(0x2a0001, 40, 609), (0x3139c1, 40, 12)]))


class VerifiedCallSiteTests(unittest.TestCase):
    def test_only_body_relocations_count(self):
        extras = {"_Z1sv": {"verified": {}}}
        extra = {"name": "_Z1sv", "retail_size": 40}
        self.assertTrue(g.verified_call_site(extra, extras, SimpleNamespace(location=36)))
        self.assertFalse(g.verified_call_site(extra, extras, SimpleNamespace(location=40)))  # padding
        self.assertFalse(g.verified_call_site(extra, {"_Z1sv": {}}, SimpleNamespace(location=0)))  # stand-in


# vehicles' CCustomSceneManager.cpp: IAttributeExchangingObject D1 (36 bytes) and its virtual thunk
# (16 bytes) share one COMDAT section, contiguous in retail (0x2ce61c, 0x2ce640).
TD1, THUNK = "_ZN6glitch2io26IAttributeExchangingObjectD1Ev", "_ZTv0_n12_N6glitch2io26IAttributeExchangingObjectD1Ev"
CODE_ROWS = {TD1: [TD1, "0x2ce61d", 36, 2, 2, 0, False], THUNK: [THUNK, "0x2ce641", 16, 2, 2, 0, False]}


def code_object(size=52, members=None, extra_symbols=(), data=None):
    from tools.elf import ElfFile, Section, Symbol
    data = bytes(size) if data is None else data
    sections = [Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0),
                Section(1, ".text." + TD1, 1, 6, 0, 0, len(data), 0, 0, 4, 0)]
    table = [Symbol("", 0, 0, 0, 0, 0), Symbol("$t", 0, 0, 0, 0, 1),
             *(members if members is not None else
               [Symbol(TD1, 1, 36, 0x22, 0, 1), Symbol(THUNK, 0x25, 16, 0x22, 0, 1)]), *extra_symbols]
    return ElfFile("unit.o", data, 1, 40, 0, 0x05000000, sections, table)


class SharedCodeGroupTests(unittest.TestCase):
    SPEC = {"verification_mode": r.TU_MODE, "flags": ["-O2"], "extra_definitions": sorted(CODE_ROWS)}

    def group(self, compiled, spec=None, rows=CODE_ROWS, sites=()):
        spec = spec or self.SPEC
        definitions = [s for s in compiled.symbols if s.st_bind > 0]
        with patch.object(g, "relocations", return_value=list(sites)):
            shared = g.shared_code_groups(compiled, spec, sorted(rows), definitions)
            return {i: g.check_shared_code_group(compiled, spec, compiled.sections[i], m, rows)
                    for i, m in shared.items()}

    def test_destructor_and_thunk_placed_by_symbol(self):
        record = self.group(code_object())[1]
        self.assertEqual((record["address"], record["size"]), (0x2ce61c, 52))
        self.assertEqual([(m["name"], hex(m["address"]), m["size"]) for m in record["members"]],
                         [(TD1, "0x2ce61c", 36), (THUNK, "0x2ce640", 16)])

    def test_alignment_gap_between_members(self):
        from tools.elf import Symbol
        rows = {**CODE_ROWS, TD1: [TD1, "0x2ce61d", 34, 2, 2, 0, False]}
        members = [Symbol(TD1, 1, 34, 0x22, 0, 1), Symbol(THUNK, 0x25, 16, 0x22, 0, 1)]
        record = self.group(code_object(members=members), rows=rows)[1]
        self.assertEqual([m["size"] for m in record["members"]], [36, 16])

    def test_only_in_tu_mode(self):
        self.assertEqual(self.group(code_object(), {**self.SPEC, "verification_mode": g.MODE}), {})

    def test_refusals(self):
        from tools.elf import Symbol
        nonzero = bytearray(56)
        nonzero[0x24] = 1
        cases = (
            ({"spec": {**self.SPEC, "foreign_comdats": {THUNK: {}}}}, "must be a plain extra function"),
            ({"rows": {**CODE_ROWS, THUNK: [THUNK, "0x2ce641", 20, 2, 2, 0, False]}}, "must be a plain extra function"),
            ({"rows": {**CODE_ROWS, THUNK: [THUNK, "0x2ce640", 16, 2, 2, 0, False]}}, "must be a plain extra function"),
            ({"rows": {**CODE_ROWS, THUNK: [THUNK, "0x2cef09", 16, 2, 2, 0, False]}}, "not at one retail base"),
            ({"compiled": code_object(extra_symbols=[Symbol("_ZL1f", 0x31, 2, 0x02, 0, 1)])},
             "defines undeclared symbols: _ZL1f"),
            ({"compiled": code_object(size=56, data=bytes(nonzero), members=[
                Symbol(TD1, 1, 36, 0x22, 0, 1), Symbol(THUNK, 0x29, 16, 0x22, 0, 1)]),
              "rows": {**CODE_ROWS, THUNK: [THUNK, "0x2ce645", 16, 2, 2, 0, False]}},
             "must be alignment padding"),
            ({"sites": [Relocation(".rel.text", ".symtab", 1, 0x22, 10, 2, None)],
              "compiled": code_object(members=[Symbol(TD1, 1, 34, 0x22, 0, 1), Symbol(THUNK, 0x25, 16, 0x22, 0, 1)]),
              "rows": {**CODE_ROWS, TD1: [TD1, "0x2ce61d", 34, 2, 2, 0, False]}}, "carries a relocation"),
        )
        for arguments, message in cases:
            with self.subTest(message=message), self.assertRaisesRegex(ValueError, message):
                self.group(arguments.get("compiled", code_object()), arguments.get("spec"),
                           arguments.get("rows", CODE_ROWS), arguments.get("sites", ()))


def jump_object(cases=(10, 24), g_literal=8, extra_symbols=(), gap=b""):
    """f's two-word jump table at .rodata+0, then CSWTCH.3 (12 bytes) used by g."""
    import struct
    from tools.elf import ElfFile, Section, Symbol
    text_f = bytearray(40)
    struct.pack_into("<I", text_f, 36, 0)            # GOTOFF literal: .L5 + 0
    text_g = bytearray(16)
    struct.pack_into("<I", text_g, 12, g_literal)    # GOTOFF literal: .rodata + 8
    rodata = struct.pack("<ii", *cases) + gap + bytes(range(1, 13))
    data = bytes(text_f) + bytes(text_g) + rodata
    sections = [Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0),
                Section(1, ".text._Z1fi", 1, 6, 0, 0, 40, 0, 0, 4, 0),
                Section(2, ".text._Z1gi", 1, 6, 0, 40, 16, 0, 0, 4, 0),
                Section(3, ".rodata", 1, 2, 0, 56, len(rodata), 0, 0, 4, 0)]
    table = [Symbol("", 0, 0, 0, 0, 0), Symbol("", 0, 0, 3, 0, 1), Symbol("", 0, 0, 3, 0, 3),
             Symbol(".L5", 0, 0, 0, 0, 3), Symbol("CSWTCH.3", 8 + len(gap), 12, 1, 0, 3),
             Symbol("_Z1fi", 1, 40, 0x12, 0, 1), Symbol("_Z1gi", 1, 16, 0x12, 0, 2), Symbol("$d", 0, 0, 0, 0, 3),
             *extra_symbols]
    return ElfFile("unit.o", data, 1, 40, 0, 0x05000000, sections, table)


JUMP_SITES = [Relocation(".rel.rodata", ".symtab", 3, 0, 3, 1, None),
              Relocation(".rel.rodata", ".symtab", 3, 4, 3, 1, None),
              Relocation(".rel.text", ".symtab", 1, 36, 24, 3, None),
              Relocation(".rel.text", ".symtab", 2, 12, 24, 2, None)]
JUMP_ENTRY = {"address": "0x5bd9b0", "size": 20, "sha256": "0" * 64,
              "parts": [{"offset": 0, "size": 8, "function": "_Z1fi"}, {"offset": 8, "size": 12, "object": "CSWTCH.3"}]}
JUMP_SPEC = {"verification_mode": r.TU_MODE, "flags": ["-O2", "-fno-data-sections"],
             "symbols": {"_Z1fi": {"kind": "code", "address": "0x1001"}, "_Z1gi": {"kind": "code", "address": "0x2001"}},
             "jump_tables": {".rodata": JUMP_ENTRY}}


class SharedJumpTableTests(unittest.TestCase):
    """vehicles' Item.cpp: three jump tables and CSWTCH.78 in one plain .rodata."""

    def layout(self, compiled=None, entry=JUMP_ENTRY, sites=JUMP_SITES):
        compiled = compiled or jump_object()
        table = list(compiled.symbols)
        owners = {"_Z1fi": (1, table[5]), "_Z1gi": (2, table[6])}
        with patch.object(g, "relocations", return_value=list(sites)):
            return g.shared_jump_table_layout(compiled, {**JUMP_SPEC, "jump_tables": {".rodata": entry}},
                                              entry, owners, table)

    def test_parts_proven(self):
        self.assertEqual(self.layout(), {3: {"name": ".rodata", "function": None, "address": 0x5bd9b0, "labels": {0}}})
        self.assertEqual(g.jump_tables_of(JUMP_SPEC), {".rodata": JUMP_ENTRY})

    def test_schema_refusals(self):
        for spec in ({**JUMP_SPEC, "flags": ["-O2"]}, {**JUMP_SPEC, "verification_mode": g.MODE}):
            with self.assertRaisesRegex(ValueError, "shared jump table section"):
                g.jump_tables_of(spec)
        for parts in ([{"offset": 0, "size": 8, "function": "_Z1hi"}, JUMP_ENTRY["parts"][1]],
                      [JUMP_ENTRY["parts"][1], JUMP_ENTRY["parts"][0]],
                      [JUMP_ENTRY["parts"][0], {"offset": 8, "size": 12, "object": "_ZL5table"}],
                      [{"offset": 0, "size": 6, "function": "_Z1fi"}, JUMP_ENTRY["parts"][1]]):
            with self.subTest(parts=parts), self.assertRaisesRegex(ValueError, "part"):
                g.jump_tables_of({**JUMP_SPEC, "jump_tables": {".rodata": {**JUMP_ENTRY, "parts": parts}}})
        with self.assertRaisesRegex(ValueError, "do not tile"):
            g.jump_tables_of({**JUMP_SPEC, "jump_tables": {".rodata": {**JUMP_ENTRY, "size": 28}}})

    def test_layout_refusals(self):
        from tools.elf import Symbol
        swapped = {**JUMP_ENTRY, "parts": [{"offset": 0, "size": 8, "function": "_Z1gi"}, JUMP_ENTRY["parts"][1]]}
        cases = (
            ({"entry": swapped}, "R_ARM_REL32 to the owning function's section"),
            ({"compiled": jump_object(cases=(10, 60))}, "lies outside _Z1fi"),
            ({"sites": JUMP_SITES[1:]}, "every jump table word needs exactly one relocation"),
            ({"sites": [*JUMP_SITES, Relocation(".rel.rodata", ".symtab", 3, 12, 2, 1, None)]},
             "relocation lies outside the shared jump tables"),
            ({"compiled": jump_object(extra_symbols=[Symbol("_ZL1k", 12, 4, 1, 0, 3)])}, "undeclared symbol _ZL1k"),
            ({"compiled": jump_object(g_literal=10)}, "does not address a part start"),
            ({"compiled": jump_object(g_literal=0)}, "jump table of _Z1fi is addressed by _Z1gi"),
            ({"sites": JUMP_SITES[:3]}, "part at 0x8 is not referenced"),
            ({"compiled": jump_object(gap=b"\1\0\0\0"),
              "entry": {**JUMP_ENTRY, "size": 24, "parts": [JUMP_ENTRY["parts"][0],
                                                           {"offset": 12, "size": 12, "object": "CSWTCH.3"}]}},
             "gap between shared parts is not zero"),
        )
        for arguments, message in cases:
            with self.subTest(message=message), self.assertRaisesRegex(ValueError, message):
                self.layout(**arguments)


class RetailJumpTableBoundaryTests(unittest.TestCase):
    """A merged_foreign string right after a retail jump table (SoundManager kFloatFormat 0x5bab30)."""

    def retail(self, words, literal=True, tail=b"%f\0\0"):
        import struct
        from tools.elf import Section, Symbol
        body = bytearray(64)
        if literal:
            struct.pack_into("<I", body, 60, (0x5bab08 - g.GOT_ORIGIN) & 0xFFFFFFFF)
        rodata = b"".join(struct.pack("<i", w) for w in words) + tail
        text_section = Section(1, ".text", 1, 6, 0x300000, 0, 64, 0, 0, 4, 0)
        rodata_section = Section(2, ".rodata", 1, 2, 0x5bab08, 0, len(rodata), 0, 0, 4, 0)
        symbols = [Symbol("$d", 0x5bab08, 0, 0, 0, 2), Symbol("_ZN1P4loadEv", 0x300001, 64, 0x12, 0, 1)]

        class Retail:
            sections = [Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0), text_section, rodata_section]

            def read_at(self, address, size):
                if 0x300000 <= address < 0x300040:
                    return bytes(body[address - 0x300000:address - 0x300000 + size])
                return rodata[address - 0x5bab08:address - 0x5bab08 + size]

            def section_for_address(self, address):
                return rodata_section if 0x5bab08 <= address < 0x5bab08 + len(rodata) else None
        image = Retail()
        image.symbols = symbols
        return image

    def words(self, cases):
        return [0x300000 + c - 0x5bab08 for c in cases]

    def test_table_owned_by_one_function(self):
        image = self.retail(self.words([4, 8, 12]))
        self.assertEqual(g.follows_retail_jump_table(image, 0x5bab14), "_ZN1P4loadEv")

    def test_merged_foreign_row_after_the_table(self):
        from tests.test_tu_v376 import VEHICLE, merged
        image = self.retail(self.words([4, 8, 12]))
        spec = {"verification_mode": r.TU_MODE, "tu": VEHICLE, "local_rodata": merged(0x5bab14, b"%f\0\0")}
        with patch.object(g, "own_rodata_ranges", return_value=[]), patch.object(g, "relocations", return_value=[]):
            g.check_merged_foreign_retail(image, spec)
            image.symbols[1].st_size = 8  # case 12 now lies outside the function: no proven table
            with self.assertRaisesRegex(ValueError, "does not start on a retail string boundary"):
                g.check_merged_foreign_retail(image, spec)

    def test_refusals(self):
        self.assertIsNone(g.follows_retail_jump_table(self.retail(self.words([4, 8, 12]), literal=False), 0x5bab14))
        self.assertIsNone(g.follows_retail_jump_table(self.retail(self.words([4, 8, 0x80])), 0x5bab14))  # outside F
        self.assertIsNone(g.follows_retail_jump_table(self.retail(self.words([4, 8, 13])), 0x5bab14))    # odd case
        self.assertIsNone(g.follows_retail_jump_table(self.retail(self.words([4, 8, 12])), 0x5bab10))    # not maximal
        self.assertIsNone(g.follows_retail_jump_table(self.retail(self.words([4, 8, 12])), 0x5bab12))    # misaligned


if __name__ == "__main__":
    unittest.main()
