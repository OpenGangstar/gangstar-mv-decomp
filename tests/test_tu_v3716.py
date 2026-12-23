"""got-tools-v3.7.16: GCC's local `.LTHUNKn` alias of a member of a shared code section."""

import struct
import unittest
from unittest.mock import patch

from tools import got_generic as g
from tools import tu_rules as r
from tools.elf import ElfFile, Section, Symbol
from tools.project import Relocation


# CustomSkyBoxSceneNode.cpp: the IBillboardSceneNode D1 section, with the `_ZThn4_` thunk first.
BODY = "_ZN6glitch5scene19IBillboardSceneNodeD1Ev"
THN = "_ZThn4_N6glitch5scene19IBillboardSceneNodeD1Ev"
TV24 = "_ZTv0_n24_N6glitch5scene19IBillboardSceneNodeD1Ev"
TV12 = "_ZTv0_n12_N6glitch5scene19IBillboardSceneNodeD1Ev"
ALIAS = ".LTHUNK4"
LAYOUT = ((THN, 0, 20), (BODY, 0x15, 100), (TV24, 0x79, 16), (TV12, 0x89, 16))
ROWS = {name: [name, hex(0x2dc000 + value), size, 2, 2, 0, False] for name, value, size in LAYOUT}
WEAK, LOCAL_FUNC = 0x22, 0x02


def literal(symbol=5, location=16, kind=3, section=1, table=".symtab", addend=None):
    """A relocation; symbol 5 of `unit_object` is the alias."""
    return Relocation(".rel.text", table, section, location, kind, symbol, addend)


def unit_object(alias=None, extra=(), word=5, at=16, members=LAYOUT, drop=()):
    data = bytearray(0x98)
    struct.pack_into("<i", data, at, word)
    sections = [Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0),
                Section(1, ".text." + BODY, 1, 6, 0, 0, len(data), 0, 0, 4, 0),
                Section(2, ".text.other", 1, 6, 0, 0, 32, 0, 0, 4, 0)]
    table = [Symbol("", 0, 0, 0, 0, 0),
             *(Symbol(name, value, size, WEAK, 0, 1) for name, value, size in members if name not in drop)]
    table += [alias or Symbol(ALIAS, 0x15, 100, LOCAL_FUNC, 0, 1), Symbol("$a", 0, 0, 0, 0, 1),
              Symbol("$t", 0x14, 0, 0, 0, 1), *extra]
    return ElfFile("unit.o", bytes(data), 1, 40, 0, 0x05000000, sections, table)


class SharedThunkAliasTests(unittest.TestCase):
    SPEC = {"verification_mode": r.TU_MODE, "flags": ["-O2"], "symbols": {}, "extra_definitions": sorted(ROWS)}

    def group(self, compiled=None, spec=None, sites=(literal(),), rows=ROWS):
        compiled, spec = compiled or unit_object(), spec or self.SPEC
        definitions = [s for s in compiled.symbols if s.st_bind > 0]
        with patch.object(g, "relocations", return_value=list(sites)):
            shared = g.shared_code_groups(compiled, spec, sorted(rows), definitions)
            return {i: g.check_shared_code_group(compiled, spec, compiled.sections[i], m, rows)
                    for i, m in shared.items()}

    def refuse(self, message, **change):
        with self.assertRaisesRegex(ValueError, message):
            self.group(**change)

    def test_alias_of_the_thunk_target(self):
        record = self.group()[1]
        self.assertEqual((record["address"], record["size"]), (0x2dc000, 0x98))
        self.assertEqual([m["name"] for m in record["members"]], [THN, BODY, TV24, TV12])   # never the alias

    def test_an_all_foreign_group(self):
        spec = {**self.SPEC, "foreign_comdats": {name: {} for name in ROWS}}
        self.assertEqual(len(self.group(spec=spec)[1]["members"]), 4)

    def test_not_a_pure_alias(self):
        for label, alias in {
                "another value": Symbol(ALIAS, 0x17, 100, LOCAL_FUNC, 0, 1),
                "without the Thumb bit": Symbol(ALIAS, 0x14, 100, LOCAL_FUNC, 0, 1),
                "another size": Symbol(ALIAS, 0x15, 98, LOCAL_FUNC, 0, 1),
                "another visibility": Symbol(ALIAS, 0x15, 100, LOCAL_FUNC, 2, 1),
                "data": Symbol(ALIAS, 0x15, 100, 0x01, 0, 1),
                "of the ARM thunk": Symbol(ALIAS, 0, 20, LOCAL_FUNC, 0, 1),
        }.items():
            with self.subTest(label):
                self.refuse("is not a LOCAL alias of a declared Thumb member", compiled=unit_object(alias))

    def test_a_global_alias(self):
        compiled = unit_object(Symbol(ALIAS, 0x15, 100, 0x12, 0, 1))
        members = [s for s in compiled.symbols if s.name in ROWS]
        with patch.object(g, "relocations", return_value=[literal()]), \
                self.assertRaisesRegex(ValueError, "is not a LOCAL alias"):
            g.check_shared_code_group(compiled, self.SPEC, compiled.sections[1], members, ROWS)

    def test_the_target_must_be_a_declared_member(self):
        # An undeclared function with an alias: the function itself is refused, and so is its alias.
        hidden = Symbol("_ZL1f", 0x15, 100, LOCAL_FUNC, 0, 1)
        rows = {name: row for name, row in ROWS.items() if name != BODY}
        compiled = unit_object(extra=[hidden], drop=(BODY,))
        self.refuse("is not a LOCAL alias of a declared Thumb member", compiled=compiled, rows=rows,
                    sites=[literal(4)])

    def test_other_names_stay_undeclared(self):
        for name in ("_ZL1f", ".LTHUNK", ".LTHUNK4x", ".LTHUNKPC4", ".LTHUMBFUNC4", "x.LTHUNK4", ".LTHUNK4.clone.0"):
            with self.subTest(name):
                self.refuse("defines undeclared symbols: ", compiled=unit_object(
                    Symbol(name, 0x15, 100, LOCAL_FUNC, 0, 1)))

    def test_a_second_symbol_of_the_name(self):
        for section in (1, 2):
            with self.subTest(section=section):
                self.refuse("is not unique in the object", compiled=unit_object(
                    extra=[Symbol(ALIAS, 0x15, 100, LOCAL_FUNC, 0, section)]))

    def test_a_declared_alias(self):
        entry = {"kind": "code", "address": "0x2dc015", "binding": "local"}
        for change in ({"symbols": {ALIAS: entry}}, {"local_extras": {ALIAS: entry}},
                       {"foreign_comdats": {ALIAS: {}}}, {"library_comdats": {ALIAS: {}}},
                       {"external_functions": {ALIAS: {}}}, {"kept_weak": [ALIAS]},
                       {"discarded_definitions": [ALIAS]}, {"extra_definitions": [*ROWS, ALIAS]}):
            with self.subTest(change=change):
                self.refuse("|".join(("cannot be declared in the unit", "mixes foreign COMDATs")),
                            spec={**self.SPEC, **change})

    def test_exactly_one_use(self):
        for label, sites in {"none": [], "two": [literal(), literal(location=0x20)],
                             "another section too": [literal(), literal(section=2, location=0, kind=10)],
                             "a dynamic table": [literal(table=".dynsym")],
                             "the function's own name": [literal(2)]}.items():
            with self.subTest(label):
                self.refuse("must be used by exactly one relocation", sites=sites)

    def test_only_the_literal_of_its_thunk(self):
        for label, change in {
                "another section": {"sites": [literal(section=2)]},
                "the thunk's code": {"sites": [literal(location=8)], "compiled": unit_object(word=8 - 11, at=8)},
                "the body": {"sites": [literal(location=0x14 + 96)]},
                "a virtual thunk": {"sites": [literal(location=0x78 + 12)]},
                "a call": {"sites": [literal(kind=10)]},
                "an absolute word": {"sites": [literal(kind=2)]},
                "a RELA site": {"sites": [literal(addend=5)]},
                "into the body": {"compiled": unit_object(word=9)},
        }.items():
            with self.subTest(label):
                self.refuse("used by something other than the literal of the _ZThn thunk", **change)

    def test_the_thunk_of_another_function(self):
        other = "_ZThn4_N6glitch5scene19CBillboardSceneNodeD1Ev"
        layout = ((other, 0, 20), *LAYOUT[1:])
        rows = {**{n: v for n, v in ROWS.items() if n != THN}, other: [other, *ROWS[THN][1:]]}
        self.refuse("used by something other than the literal", compiled=unit_object(members=layout), rows=rows)
        # A Thumb function under the thunk's name is not GCC's ARM thunk.
        layout = ((THN, 1, 20), *LAYOUT[1:])
        rows = {**ROWS, THN: [THN, "0x2dc001", *ROWS[THN][2:]]}
        self.refuse("used by something other than the literal", compiled=unit_object(members=layout), rows=rows)

    def test_a_virtual_thunk_has_no_such_literal(self):
        layout = ((TV24, 0, 20), *LAYOUT[1:2], LAYOUT[3])
        rows = {BODY: ROWS[BODY], TV12: ROWS[TV12], TV24: [TV24, *ROWS[THN][1:]]}
        self.refuse("used by something other than the literal", rows=rows,
                    compiled=unit_object(members=layout), sites=[literal(4)])

    def test_the_group_checks_still_apply(self):
        self.refuse("size, binding and mode equal retail", rows={**ROWS, BODY: [BODY, "0x2dc015", 104, 2, 2, 0, False]})
        self.refuse("not at one retail base", rows={**ROWS, BODY: [BODY, "0x2dc115", 100, 2, 2, 0, False]})
        self.refuse("defines undeclared symbols: _ZL1f", compiled=unit_object(
            extra=[Symbol("_ZL1f", 0x15, 100, LOCAL_FUNC, 0, 1)]))


if __name__ == "__main__":
    unittest.main()
