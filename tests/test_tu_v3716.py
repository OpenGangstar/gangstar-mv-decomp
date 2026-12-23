"""got-tools-v3.7.16: GCC's local `.LTHUNKn` alias of a member of a shared code section, library COMDATs
that share a section, the first function of a TU's object as a library COMDAT, and WEAK .bss statics of
selected functions in a run that no local symbol gives to an object."""

import json
import struct
from types import SimpleNamespace
import unittest
from unittest.mock import patch

from tools import got_generic as g
from tools import tu_rules as r
from tools.elf import ElfFile, Section, Symbol
from tools.project import Relocation
from tools.tu_layout import DataRange, read_data_ranges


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


KEY = ("A.cpp", "5")
MARKER = "_GLOBAL__I_.._src_A.cpp"
DIGESTS = {"sha256": "0" * 64, "relocations_sha256": "0" * 64}
SKYBOX = {"name": "CustomSkyBoxSceneNode.cpp", "file_symbol_index": 5680}
SKYBOX_KEY = ("CustomSkyBoxSceneNode.cpp", "5680")
FIRST = "_ZN6glitch5scene10IBillboardD1Ev"      # 0x2dced0, the first function of the retail object
UNMARKED = "_ZTv0_n24_N6glitch5scene19CBillboardSceneNodeD0Ev"   # 0x2ddafc, no mapping symbol


def structors(name):
    return [prefix + name for prefix in ("_ZThn4_", "_Z", "_ZTv0_n24_", "_ZTv0_n12_")]


def shared(names):
    return {name: {**DIGESTS, "shared": names[0]} for name in names}


def committed():
    config = g.ROOT / "config"
    return (r.read_symbols(config / "symbols.tsv"), r.read_tu_rows(config / "tu.tsv"),
            r.read_function_rows(config / "functions.tsv"), r.read_text_anchors(config / "symbols.tsv"))


class SectionLocationTests(unittest.TestCase):
    """An ARM thunk [0x100, 0x114), its function [0x114, 0x12e), padding and a virtual thunk [0x130, 0x140)
    without a mapping symbol, in one section of object 5."""
    MEMBERS = ((0x100, 20), (0x115, 26), (0x131, 16))
    ANCHORS = {0xF0: ({"5"}, {"$t"}), 0x100: ({"5"}, {"$a"}), 0x110: ({"5"}, {"$d"}), 0x114: ({"5"}, {"$t"}),
               0x140: ({"5"}, {"$t"}), 0x160: ({"6"}, {"$t"})}

    def error(self, members=MEMBERS, rows=(), anchors=(), drop=(), functions=()):
        table = {k: v for k, v in {**self.ANCHORS, **dict(anchors)}.items() if k not in drop}
        library = {value & ~1: [{"size": str(size), "area": "libraries", "origin": "glitch", "symbol_indices": "7"}]
                   for value, size in members}
        return r.library_section_error(dict(rows), {**library, **dict(functions)}, table, list(members), KEY)

    def test_the_section_start_names_the_owner(self):
        self.assertIsNone(self.error())
        thumb = self.MEMBERS[1:]
        self.assertIsNone(self.error(thumb))

    def test_the_mapping_symbol_of_the_first_function(self):
        self.assertIn("no ARM mapping symbol", self.error(anchors={0x100: ({"5"}, {"$t"})}))
        self.assertIn("no ARM mapping symbol", self.error(drop=[0x100]))
        self.assertIn("no Thumb mapping symbol", self.error(self.MEMBERS[1:], anchors={0x114: ({"5"}, {"$a"})}))
        self.assertIn("no Thumb mapping symbol", self.error(self.MEMBERS[2:]))   # alone, it proves nothing
        self.assertIn("not the unit TU's alone", self.error(anchors={0x100: ({"5", "6"}, {"$a"})}))

    def test_every_member_is_a_library_function(self):
        for address in (0x100, 0x114, 0x130):
            with self.subTest(address=hex(address)):
                self.assertIn("is a game function", self.error(rows={address: {"tu": "A.cpp"}}))
                self.assertIn("not one library function", self.error(functions={address: []}))

    def test_members_are_adjacent(self):
        self.assertIn("not adjacent at 0x134", self.error((*self.MEMBERS[:2], (0x135, 16))))
        self.assertIn("not adjacent at 0x110", self.error((self.MEMBERS[0], (0x111, 30), self.MEMBERS[2])))
        self.assertIsNone(self.error((*self.MEMBERS[:2], (0x12F, 18))))

    def test_the_whole_section_is_the_owners(self):
        for address in (0x110, 0x114, 0x12E, 0x138):
            with self.subTest(address=hex(address)):
                self.assertIn("holds a local symbol of another object",
                              self.error(anchors={address: ({"6"}, {"$t"})}))
        self.assertIn("does not lie inside", self.error(anchors={0x140: ({"6"}, {"$t"})}))
        self.assertIn("does not lie inside", self.error(anchors={0xF0: ({"4"}, {"$t"})}))


class FirstFunctionTests(unittest.TestCase):
    """[0x100, 0x120) is the first code of object 5; 0x130 starts its `_GLOBAL__I_` function."""
    FUNCTIONS = {0x100: [{"size": "32", "area": "libraries", "origin": "glitch", "symbol_indices": "7"}]}
    ANCHORS = {0xE0: ({"3"}, {"$t"}), 0xF0: ({"4"}, {"$t"}), 0x100: ({"5"}, {"$t"}), 0x120: ({"5"}, {"$t"}),
               0x130: ({"5"}, {"$t", MARKER}), 0x140: ({"6"}, {"$t"})}

    def error(self, anchors=(), drop=(), key=KEY):
        table = {k: v for k, v in {**self.ANCHORS, **dict(anchors)}.items() if k not in drop}
        return r.library_location_error({}, self.FUNCTIONS, table, 0x101, 32, key)

    def test_the_first_function(self):
        self.assertIsNone(self.error())
        self.assertIsNone(self.error(drop=[0x120]))   # the marker's function follows directly

    def refuse(self, message, **change):
        error = self.error(**change)
        self.assertIn("does not lie inside the unit TU's code range, and " + message, error)

    def test_the_object_before_it(self):
        message = "the code before it is not one earlier object's"
        self.refuse(message, anchors={0xF0: ({"4", "3"}, {"$t"})})
        self.refuse(message, anchors={0xF0: ({"4", "5"}, {"$t"})})
        self.refuse(message, anchors={0xF0: ({None}, {"$t"})})
        self.refuse(message, anchors={0xF0: ({"6"}, {"$t"})})
        self.refuse(message, anchors={0xF0: ({"10"}, {"$t"})})   # compared as numbers
        self.refuse(message, drop=[0xE0, 0xF0])

    def test_nothing_of_the_group_lies_before(self):
        self.refuse("it is not the first code of the unit TU's group", anchors={0xE0: ({"5"}, {"$t"})})
        self.refuse("it is not the first code of the unit TU's group", anchors={0xE0: ({"3", "5"}, {"$t"})})

    def test_the_source_file_marker(self):
        message = "no source-file marker of the unit TU follows it"
        for label, change in {
                "none": {"drop": [0x130]}, "another file's": {"anchors": {0x130: ({"5"}, {"$t", "_GLOBAL__I_.._src_B.cpp"})}},
                "a longer name": {"anchors": {0x130: ({"5"}, {"$t", "_GLOBAL__I_.._src_AA.cpp"})}},
                "another function": {"anchors": {0x130: ({"5"}, {"$t", "_ZL6_A.cpp"})}},
                "shared with another object": {"anchors": {0x130: ({"5", "6"}, {"$t", MARKER})}},
                "another object's": {"anchors": {0x130: ({"6"}, {"$t", MARKER})}},
                "inside the function": {"anchors": {0x130: ({"5"}, {"$t"}), 0x110: ({"5"}, {MARKER})}},
        }.items():
            with self.subTest(label):
                self.refuse(message, **change)

    def test_the_last_function_stays_refused(self):
        self.assertTrue(self.error(anchors={0x120: ({"6"}, {"$t"})}).endswith("the unit TU's code range"))
        self.assertTrue(self.error(drop=[0x120, 0x130, 0x140]).endswith("the unit TU's code range"))

    def test_the_other_conditions_hold(self):
        self.assertIn("not the unit TU's alone", self.error(anchors={0x100: ({"4", "5"}, {"$t"})}))
        self.assertIn("no Thumb mapping symbol", self.error(anchors={0x100: ({"5"}, {"$d"})}))
        self.assertIn("another object", self.error(anchors={0x110: ({"4"}, {"$d"})}))

    def test_link_order_of_the_committed_table(self):
        """The fact behind the rule: file groups follow each other in .text in .symtab order."""
        spans = {}
        for address, (owners, _) in committed()[3].items():
            for owner in owners:
                low, high = spans.get(owner, (address, address))
                spans[owner] = min(low, address), max(high, address)
        self.assertNotIn(None, spans)
        ordered = [spans[owner] for owner in sorted(spans, key=int)]
        self.assertGreater(len(ordered), 700)
        self.assertTrue(all(a[1] <= b[0] for a, b in zip(ordered, ordered[1:])))


class ComdatErrorTests(unittest.TestCase):
    ENTRIES = {**{name: dict(DIGESTS) for name in (FIRST, "_ZN6glitch5scene10IBillboardD0Ev")},
               **{name: entry for kind in "IC" for variant in ("D1", "D0")
                  for name, entry in shared(structors(f"N6glitch5scene19{kind}BillboardSceneNode{variant}Ev")).items()}}

    def error(self, name=BODY, entries=None, key=SKYBOX_KEY, symbols=()):
        table, *rest = committed()
        return r.library_comdat_error(name, entries or self.ENTRIES, {**table, **dict(symbols)}, *rest, key)

    def test_the_retail_functions(self):
        self.assertEqual(len(self.ENTRIES), 18)
        for name in self.ENTRIES:
            with self.subTest(name):
                self.assertIsNone(self.error(name))
                self.assertIsNotNone(self.error(name, key=("CustomSkinnedMeshSceneNode.cpp", "5672")))

    def test_without_the_section_the_older_rule_applies(self):
        single = {name: dict(DIGESTS) for name in self.ENTRIES}
        self.assertIn("no Thumb mapping symbol", self.error(UNMARKED, single))
        self.assertIn("no Thumb mapping symbol", self.error(THN, single))

    def test_the_first_function_names_the_section(self):
        names = [THN, BODY, TV24, TV12]
        entries = lambda chosen, first: {name: {**DIGESTS, "shared": first} for name in chosen}
        message = "is not the first of several library COMDATs in one section"
        self.assertIn(message, self.error(entries=entries(names, BODY)))
        self.assertIn(message, self.error(entries=entries(names[1:], THN)))
        self.assertIn(message, self.error(entries=entries([BODY], BODY)))
        self.assertIn("not adjacent", self.error(entries=entries([THN, BODY, TV12], THN)))

    def test_arm_code_is_a_thunk_of_a_member(self):
        other = "_ZThn4_NK6glitch5scene19CBillboardSceneNode7getTypeEv"   # 0x2dcee8
        entries = shared([other, "_ZNK21CustomSkyBoxSceneNode7getTypeEv"])
        self.assertIn("ARM code", self.error(other, entries))
        symbols = committed()[0]
        section, value, size, kind = symbols[TV24][0]
        self.assertIn("ARM code " + TV24, self.error(symbols={TV24: ((section, value & ~1, size, kind),)}))

    def test_members_are_functions(self):
        section, value, size, kind = committed()[0][TV24][0]
        for rows in ((), ((section, value, size, kind),) * 2, ((".data", value, size, kind),),
                     ((section, value, size, 1),)):
            with self.subTest(rows=rows):
                self.assertEqual(self.error(symbols={TV24: rows}), f"{TV24} in its section is not a function")
                self.assertEqual(self.error(TV24, symbols={TV24: rows}), "it is not a function")

    def test_repository_rule(self):
        symbols, rows, functions, anchors = committed()

        def errors(entries, exceptions=()):
            unit = {"source": "src/CustomSkyBoxSceneNode.cpp", "verification_mode": r.TU_MODE, "tu": SKYBOX, "symbols": {},
                    "extra_definitions": sorted(self.ENTRIES), "library_comdats": entries}
            return r.check_units({"u": unit}, rows, [], symbols, set(), set(exceptions), lambda path: "",
                                 functions=functions, anchors=anchors)
        self.assertEqual(errors(self.ENTRIES), [])
        broken = {name: dict(DIGESTS) if name == TV12 else entry for name, entry in self.ENTRIES.items()}
        self.assertEqual(errors(broken), [])   # it has its own mapping symbol; the object check refuses it
        broken = {name: dict(DIGESTS) if name == UNMARKED else entry for name, entry in self.ENTRIES.items()}
        for exceptions in ((), {("u", name) for name in self.ENTRIES}):
            self.assertEqual(len(errors(broken, exceptions)), 4)
        partial = {name: entry for name, entry in self.ENTRIES.items() if name != TV12}
        self.assertIn("is not a game function", errors(partial)[0])


class SharedLibraryObjectTests(unittest.TestCase):
    """The IBillboardSceneNode D1 section in an object that selects f."""
    F = "_Z1fv"
    FADD = {"address": "0x27efdc", "size": 12, "plt_got": "0x673f94",
            "sha256": "427d9b6a027fd22e0e350612da3b7b4aef28db2a5146f843d9ccf98d4b7421aa"}
    IMPORT = 8

    def spec(self, entries=None, **change):
        unit = {"source": "src/x.cpp", "flags": ["-fPIC"], "verification_mode": r.TU_MODE, "tu": SKYBOX,
                "symbols": {self.F: {"kind": "code", "address": "0x2c0001"}}, "extra_definitions": sorted(ROWS),
                "library_comdats": dict(sorted((entries or shared([THN, BODY, TV24, TV12])).items())),
                "external_functions": {"__aeabi_fadd": self.FADD}, **change}
        return {key: value for key, value in unit.items() if value is not None}

    def compiled(self, grouped=True, own=False, tail=b""):
        body = bytearray(0x98) + tail
        struct.pack_into("<i", body, 16, 5)
        group = struct.pack("<II", 1, 2) if grouped else struct.pack("<I", 1)
        sections = [Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0),
                    Section(1, ".text." + self.F, 1, 6, 0, 0, 16, 0, 0, 4, 0),
                    Section(2, ".text." + BODY, 1, 6, 0, 16, len(body), 0, 0, 4, 0),
                    Section(3, ".group", 17, 0, 0, 16 + len(body), len(group), 0, 0, 4, 4)]
        table = [Symbol("", 0, 0, 0, 0, 0), Symbol(self.F, 1, 16, 0x12, 0, 1),
                 *(Symbol(name, value, size, WEAK, 0, 2) for name, value, size in LAYOUT),
                 Symbol("$t", 0x14, 0, 0, 0, 2), Symbol(ALIAS, 0x15, 100, LOCAL_FUNC, 0, 2),
                 Symbol("__aeabi_fadd", 0, 0, 0x10, 0, 0)]
        return ElfFile("unit.o", bytes(16) + bytes(body) + group, 1, 40, 0, 0x05000000, sections, table)

    THUNK = literal(symbol=7, section=2)

    def call(self, location, symbol=IMPORT, kind=10):
        return literal(symbol, location, kind, 2)

    def analyze(self, sites=None, compiled=None, **change):
        sites = [self.THUNK, self.call(0x20)] if sites is None else sites
        with patch.object(g, "relocations", lambda elf: iter(sites)), patch.object(g, "check_source"):
            return g.analyze_object(compiled or self.compiled(), self.spec(**change))

    def refuse(self, message, **change):
        with self.assertRaisesRegex(ValueError, message):
            self.analyze(**change)

    def test_each_member_is_placed_and_its_relocations_are_its_own(self):
        analysis = self.analyze([self.THUNK, self.call(0x20), self.call(0x14 + 96), self.call(0x78), self.call(0x88 + 12)])
        starts = {THN: 0x2DD0BC, BODY: 0x2DD0D0, TV24: 0x2DD134, TV12: 0x2DD144}
        self.assertEqual({name: analysis["starts"][name] for name in starts}, starts)
        self.assertEqual([(row["function"], row["offset"], row["kind"], row["library"]) for row in analysis["sites"]],
                         [(THN, 16, "rel32", True), (BODY, 12, "plt", True), (BODY, 96, "plt", True),
                          (TV24, 0, "plt", True), (TV12, 12, "plt", True)])
        self.assertEqual(analysis["sites"][0]["target_address"], starts[BODY])
        self.assertEqual({row["name"]: row["address"] for row in analysis["extras"]}, starts)
        self.assertEqual(analysis["extra_only_bindings"], ["__aeabi_fadd"])

    def test_bindings_stay_checked(self):
        self.refuse("call to undeclared __aeabi_fadd", external_functions=None)
        self.refuse("unsupported relocation type 2", sites=[self.THUNK, self.call(0x20, kind=2)])
        self.refuse("padding after a shared code member carries a relocation", sites=[self.THUNK, self.call(0x14 + 98)])
        # The same section as plain extras: the binding only they use is refused, as before.
        self.refuse("extra-only bindings are allowed only on legacy units", library_comdats=None)

    def test_all_members_or_none(self):
        names = [THN, BODY, TV24, TV12]
        message = 'must be a plain extra function .*library COMDATs that declare this section'
        for label, entries in {
                "none shared": {name: dict(DIGESTS) for name in names},
                "a plain extra": shared(names[:3]),
                "one with a section for itself": {**shared(names[:3]), TV12: dict(DIGESTS)},
                "one of another section": {**shared(names[:2]), **shared(names[2:])},
                "another first function": {name: {**DIGESTS, "shared": BODY} for name in names},
                "one more elsewhere": shared([*names, FIRST]),
        }.items():
            extras = sorted({*names, *entries})
            compiled = self.compiled()
            members = [s for s in compiled.symbols if s.name in names]
            with self.subTest(label), patch.object(g, "relocations", return_value=[self.THUNK]), \
                    self.assertRaisesRegex(ValueError, message):
                g.check_shared_code_group(compiled, self.spec(entries, extra_definitions=extras), compiled.sections[2],
                                          members, ROWS)
        self.refuse("mixes foreign COMDATs with other members", entries=shared(names[:3]),
                    foreign_comdats={TV12: dict(DIGESTS)})

    def test_an_undeclared_function_in_the_section(self):
        compiled = self.compiled()
        compiled.symbols.append(Symbol("_ZL1g", 0x15, 100, LOCAL_FUNC, 0, 2))
        self.refuse("defines undeclared symbols: _ZL1g", compiled=compiled)

    def test_schema(self):
        def check(entries):
            with patch.object(g, "check_source"):
                g.validate_spec(self.spec(entries))
        names = [THN, BODY, TV24, TV12]
        check(shared(names))
        with patch.object(g, "check_source"):
            self.assertEqual(g.record_fields(self.spec())["library_comdats"][TV12]["shared"], THN)
        with self.assertRaisesRegex(ValueError, "must be a retail-WEAK Thumb function"):
            check({THN: dict(DIGESTS)})   # ARM code alone
        with self.assertRaisesRegex(ValueError, "must be a retail-WEAK Thumb function"):
            check({**shared(names), BODY: {"sha256": "0" * 64, "shared": THN}})
        for value in (None, 1, [THN], FIRST, BODY, ""):
            with self.subTest(value=value), self.assertRaisesRegex(ValueError, "must name the first library COMDAT"):
                check({**shared(names), TV12: {**DIGESTS, "shared": value}})

    def prove(self, compiled=None, entries=None, unit=None, retail=None, **change):
        compiled = compiled or self.compiled()
        unit = unit or self.spec(entries)
        with patch.object(g, "relocations", lambda elf: iter([self.THUNK])):
            shared_sections = g.shared_code_groups(compiled, self.spec(), sorted(ROWS),
                                                   [s for s in compiled.symbols if s.st_bind])
            rows = g.retail_definition_rows()
            extras = g.check_shared_code_group(compiled, self.spec(), compiled.sections[2], shared_sections[2], rows)["members"]
            extras = [{**extra, **change} for extra in extras]
            g.check_library_comdats(compiled, unit, extras, g.ROOT, retail)

    def test_owner_and_object(self):
        self.prove()
        with self.assertRaisesRegex(ValueError, "must be compiled WEAK in a section group"):
            self.prove(self.compiled(grouped=False))
        with self.assertRaisesRegex(ValueError, "must come from the unit TU"):
            self.prove(unit=self.spec(tu={"name": "Vehicle.cpp", "file_symbol_index": 14083}))
        image = SimpleNamespace(symbols=[], section=lambda name: SimpleNamespace(index=7))
        with self.assertRaisesRegex(ValueError, "differ from the retail image's"):
            self.prove(retail=image)

    def test_the_key_matches_the_object(self):
        message = '"shared" is declared exactly for a library COMDAT in a shared section'
        with self.assertRaisesRegex(ValueError, message):
            self.prove(entries={**shared([THN, BODY, TV24]), TV12: dict(DIGESTS)})
        compiled = self.compiled()
        row = {"name": BODY, "section": ".text." + BODY, "address": 0x2DD0D0, "size": 100, "retail_size": 100,
               "compiled_size": 100, "nobits": False}
        with patch.object(g, "relocations", return_value=[]), patch.object(g, "check_referrer_padding"), \
                self.assertRaisesRegex(ValueError, message):
            g.check_library_comdats(compiled, self.spec({BODY: {**DIGESTS, "shared": BODY}}), [row], g.ROOT)

    def test_retail_symbol_mode(self):
        symbols = r.read_symbols(g.ROOT / "config/symbols.tsv")
        section, value, *rest = symbols[BODY][0]
        with patch.object(r, "read_symbols", return_value={**symbols, BODY: ((section, value & ~1, *rest),)}), \
                self.assertRaisesRegex(ValueError, "needs exactly one retail function at its address"):
            self.prove()

    def test_every_linked_member_is_compared(self):
        body = bytes(range(0x98))
        base = 0x2DD0BC

        class Image:
            symbols = []

            def __init__(self, data):
                self.data = data

            def read_at(self, address, size):
                return self.data[address - base:address - base + size]

        spans = {name: (value & ~1, size) for name, value, size in LAYOUT}
        extras = [{"name": name, "address": base + at, "size": size, "retail_size": size} for name, (at, size) in spans.items()]
        entries = {name: {"sha256": g.digest(body[at:at + size]), "relocations_sha256": g.digest(json.dumps([]).encode()),
                          "shared": THN} for name, (at, size) in spans.items()}

        def prove(linked, retail):
            with patch.object(g, "relocations", return_value=[]):
                return g.check_library_comdats_linked(Image(linked), {"library_comdats": entries}, extras,
                                                      retail and Image(retail))
        for retail in (body, None):
            self.assertEqual(set(prove(body, retail)), set(ROWS))
            for name, (at, size) in spans.items():
                changed = body[:at + size - 1] + b"\xff" + body[at + size:]
                with self.subTest(name, live=retail is not None), self.assertRaisesRegex(ValueError, name + ": linked"):
                    prove(changed, retail)


FLAG, NEW = "_ZZnwjPvjE14isIgnoreAssert", "_ZnwjPvj"
THREAD = {"name": "thread.cpp", "file_symbol_index": 38254}
THREAD_KEY = ("thread.cpp", "38254")
NEW_ENTRY = {"kind": "code", "address": "0x510909"}
SLOT, VALUE, START, END = 0x674068, 0xAE0185, 0x510908, 0x510948
THREAD_ROW = {"address": "0x510908", "size": "64", "symbol": NEW, "tu": "thread.cpp", "file_symbol_index": "38254",
              "status": "anchor_only", "evidence": "anchor:start@0x510908[$t]=thread.cpp#38254; scope:-"}


class ThreadRowTests(unittest.TestCase):
    """The example function is glf code, which config/tu.tsv does not list. These tests of the committed
    tables add the row that tu-layout wrote for it while areas.json still called it a game function."""
    def setUp(self):
        self.assertNotIn(START, r.read_tu_rows(g.ROOT / "config/tu.tsv"))
        original = r.read_tu_rows
        patcher = patch.object(r, "read_tu_rows", lambda path: {**original(path), START: dict(THREAD_ROW)})
        patcher.start()
        self.addCleanup(patcher.stop)


def thread_spec(**change):
    unit = {"source": "src/game/core/thread.cpp", "flags": ["-fPIC"], "verification_mode": r.TU_MODE, "tu": THREAD,
            "symbols": {NEW: dict(NEW_ENTRY)}, "external_globals": {FLAG: {"got_slot": hex(SLOT)}},
            "extra_definitions": [FLAG], "kept_weak": [NEW], "weak_statics": [FLAG], **change}
    return {key: value for key, value in unit.items() if value is not None}


class StaticOwnerTests(unittest.TestCase):
    def test_names(self):
        for name, owner in {FLAG: NEW, "_ZZN3glf9ThreadMgr3AddEPNS_6ThreadEE14isIgnoreAssert":
                            "_ZN3glf9ThreadMgr3AddEPNS_6ThreadE", "_ZZ1fvE1E1a": "_Z1fvE1", "_ZZ1fvE1a": "_Z1fv",
                            FLAG + "_0": None, "_ZGVZnwjPvjE14isIgnoreAssert": None, "_ZZnwjPvjE13isIgnoreAssert": None,
                            "_ZZE14isIgnoreAssert": None, NEW: None, "x": None, "_ZZ1fvE1a.3": None, "_ZZ1fvE3a.3": None,
                            "_ZZ1fvE5E1a_b": "_Z1fv", "_ZZ1fvE4E2ab": None, "": None}.items():
            with self.subTest(name):
                self.assertEqual(r.static_owner(name), owner)


class WeakStaticLocationTests(ThreadRowTests):
    """The retail layout: MemoryProfiler.cpp#38238's run holds the flag; console.cpp#38371 has the next."""
    RUNS = (DataRange(".bss", 0xAE016C, 0xAE0178, "EGLExtension.cpp", "38226", 1, ""),
            DataRange(".bss", 0xAE0178, 0xAE0188, "MemoryProfiler.cpp", "38238", 1, ""),
            DataRange(".bss", 0xAE0188, 0xAE01B0, "console.cpp", "38371", 1, ""))
    LOCALS = ((0xAE0178, 0, "38238"), (0xAE0178, 12, "38238"), (0xAE0188, 0, "38371"))
    ROW = {"tu": "thread.cpp", "file_symbol_index": "38254", "evidence": "anchor:start@0x510908[$t]=thread.cpp#38254; scope:-"}

    def error(self, name=FLAG, row=None, symbol=(".bss", VALUE, 1, 1), runs=RUNS, bss_locals=LOCALS, key=THREAD_KEY,
              selections=None, rows=None):
        return r.weak_static_error(name, {NEW: NEW_ENTRY} if selections is None else selections,
                                   {name: (symbol,) if symbol else ()}, {START: {**self.ROW, **(row or {})}} if rows is None else rows,
                                   runs, bss_locals, key)

    def test_no_local_symbol_proves_another_owner(self):
        self.assertIsNone(self.error())
        self.assertIsNone(self.error(runs=self.RUNS[::-1]))

    def test_the_object(self):
        for symbol in (None, (".data", VALUE, 1, 1), (".bss", VALUE, 1, 2), (".bss", VALUE, 0, 1)):
            with self.subTest(symbol=symbol):
                self.assertIn("not one sized .bss object", self.error(symbol=symbol))
        double = {FLAG: ((".bss", VALUE, 1, 1),) * 2}
        self.assertIn("not one sized", r.weak_static_error(FLAG, {NEW: NEW_ENTRY}, double, {START: self.ROW},
                                                           self.RUNS, self.LOCALS, THREAD_KEY))

    def test_its_function_is_selected(self):
        message = "not a static of a function that the unit selects"
        self.assertIn(message, self.error(selections={}))
        self.assertIn(message, self.error("_ZZ1fvE14isIgnoreAssert"))
        self.assertIn(message, self.error("gFlag"))

    def test_the_function_was_kept_from_the_unit_tu(self):
        message = "no mapping symbol of the unit TU marks the start of " + NEW
        self.assertIn(message, self.error(rows={}))
        for row in ({"tu": "mutex.cpp"}, {"file_symbol_index": "38328"}, {"evidence": "anchor:below-0x4@0x510904[$t]=x"},
                    {"evidence": "anchor:start@0x51090[$t]=x"}, {"evidence": "anchor:start@0x510904[$t]=x"}):
            with self.subTest(row=row):
                self.assertIn(message, self.error(row=row))

    def test_the_run(self):
        self.assertIn("not lie in one .bss run", self.error(runs=self.RUNS[:2]))
        self.assertIn("not lie in one .bss run", self.error(runs=()))
        self.assertIn("not lie in one .bss run", self.error(symbol=(".bss", VALUE, 4, 1)))
        self.assertIsNone(self.error(symbol=(".bss", VALUE, 3, 1)))
        data = tuple(DataRange(".data", *[getattr(run, f) for f in ("start", "end", "tu", "file_symbol_index")], 1, "")
                     for run in self.RUNS)
        self.assertIn("not lie in one .bss run", self.error(runs=data))

    def change(self, position, tu, index):
        run = self.RUNS[position]
        runs = list(self.RUNS)
        runs[position] = DataRange(".bss", run.start, run.end, tu, index, 1, "")
        return tuple(runs)

    def test_the_link_order(self):
        self.assertIn("own run: a plain extra", self.error(runs=self.change(1, *THREAD_KEY)))
        for position in (1, 2):
            self.assertIn("several owners", self.error(runs=self.change(position, "", "")))
        for position, index in ((1, "38255"), (2, "38254"), (2, "38253"), (2, "9999999")):
            with self.subTest(position=position, index=index):
                error = self.error(runs=self.change(position, "x.cpp", index))
                self.assertEqual(error is None, index == "9999999")
                self.assertTrue(error is None or "not linked between" in error)
        self.assertIsNone(self.error(runs=self.change(1, "x.cpp", "999")))   # compared as numbers

    def test_a_local_symbol_of_any_object(self):
        message = "a local symbol of another object lies at or after it"
        for symbol in ((VALUE, 0, "38238"), (VALUE + 1, 0, "38238"), (0xAE0187, 1, "38338"), (0xAE0178, 14, "38238"),
                       (0xAE0184, 2, "38254")):
            with self.subTest(symbol=symbol):
                self.assertIn(message, self.error(bss_locals=(*self.LOCALS, symbol)))
        self.assertIsNone(self.error(bss_locals=(*self.LOCALS, (0xAE0184, 1, "38238"))))
        self.assertIn(message, self.error(bss_locals=None))

    def test_committed_tables(self):
        config = g.ROOT / "config"
        symbols, rows, *_ = committed()
        tables = (symbols, rows, read_data_ranges(config / "tu-data.tsv"), r.read_bss_locals(config / "symbols.tsv"))
        self.assertIsNone(r.weak_static_error(FLAG, {NEW: NEW_ENTRY}, *tables, THREAD_KEY))
        self.assertIsNotNone(r.weak_static_error(FLAG, {NEW: NEW_ENTRY}, *tables, ("mutex.cpp", "38328")))
        spans = {}
        for address, _, owner in tables[3]:
            low, high = spans.get(owner, (address, address))
            spans[owner] = min(low, address), max(high, address)
        ordered = [spans[owner] for owner in sorted(spans, key=int)]
        self.assertGreater(len(ordered), 400)
        self.assertTrue(all(a[1] <= b[0] for a, b in zip(ordered, ordered[1:])))   # link order

    def test_repository_rule(self):
        config = g.ROOT / "config"
        symbols, rows, functions, anchors = committed()

        def errors(unit, exceptions=(), bss_locals=r.read_bss_locals(config / "symbols.tsv")):
            return r.check_units({"u": unit}, rows, read_data_ranges(config / "tu-data.tsv"), symbols, set(),
                                 set(exceptions), lambda path: "", functions=functions, anchors=anchors,
                                 bss_locals=bss_locals)
        self.assertEqual(errors(thread_spec()), [])
        self.assertIn("belongs to MemoryProfiler.cpp", errors(thread_spec(weak_statics=None))[0])
        for exceptions in ((), {("u", FLAG)}):
            error, = errors(thread_spec(), exceptions, None)
            self.assertIn("must be one that the unit TU supplied", error)
        found, _ = r.check_repository(g.ROOT, {"units": {"u": thread_spec()}}, "HEAD")
        self.assertEqual([error for error in found if FLAG in error], [])


class WeakStaticSchemaTests(unittest.TestCase):
    def check(self, **change):
        with patch.object(g, "check_source"):
            unit = thread_spec(**change)
            g.validate_spec(unit)
            return g.record_fields(unit)

    def test_declared(self):
        self.assertEqual(self.check()["weak_statics"], [FLAG])
        self.assertNotIn("weak_statics", self.check(weak_statics=None))

    def test_refusals(self):
        for value in ([], {}, FLAG, [FLAG, FLAG], [1], {FLAG: {}}):
            with self.subTest(value=value), self.assertRaisesRegex(ValueError, "sorted unique nonempty list"):
                self.check(weak_statics=value)
        message = "a weak static must be a retail-WEAK object in extra_definitions"
        for change in ({"extra_definitions": None}, {"foreign_comdats": {FLAG: DIGESTS}},
                       {"comdat_referrers": {FLAG: DIGESTS}},
                       {"symbols": {"_Z1fv": {"kind": "code", "address": "0x2c0001"}}, "kept_weak": None},
                       {"extra_definitions": sorted([FLAG, FIRST]), "weak_statics": [FIRST]}):
            with self.subTest(change=change), self.assertRaisesRegex(ValueError, message):
                self.check(**change)
        rows = g.retail_definition_rows()
        for name, column, value in ((FLAG, 3, 1), (FLAG, 4, 2), (NEW, 3, 1)):
            changed = list(rows[name])
            changed[column] = value
            change = {"kept_weak": None} if name == NEW else {}
            with self.subTest(name=name, column=column), self.assertRaisesRegex(ValueError, message), \
                    patch.object(g, "retail_definition_rows", return_value={**rows, name: changed}):
                self.check(**change)

    def test_only_in_tu_mode(self):
        with self.assertRaisesRegex(ValueError, "weak_statics is allowed only in"):
            g.validate_tu_key({"verification_mode": g.MODE, "weak_statics": []})


class WeakStaticProofTests(ThreadRowTests):
    SITE = {"function": NEW, "offset": 4, "symbol": FLAG, "kind": "got"}

    def compiled(self, bind=2, grouped=True):
        group = struct.pack("<II", 1, 1) if grouped else struct.pack("<I", 1)
        sections = [Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0), Section(1, ".bss." + FLAG, 8, 3, 0, 0, 1, 0, 0, 1, 0),
                    Section(2, ".group", 17, 0, 0, 0, len(group), 0, 0, 4, 4)]
        return ElfFile("unit.o", group, 1, 40, 0, 0x05000000, sections,
                       [Symbol("", 0, 0, 0, 0, 0), Symbol(FLAG, 0, 1, bind << 4 | 1, 0, 1)])

    def prove(self, compiled=None, sites=(SITE,), retail=None, unit=None, **change):
        extra = {"name": FLAG, "section": ".bss." + FLAG, "address": VALUE, "size": 1, "retail_size": 1, "compiled_size": 1,
                 "nobits": True, **change}
        return g.check_weak_statics(compiled or self.compiled(), unit or thread_spec(),
                                    {"extras": [extra] if extra["name"] else [], "sites": list(sites)}, g.ROOT, retail)

    def refuse(self, message, **change):
        with self.assertRaisesRegex(ValueError, message):
            self.prove(**change)

    def test_proven(self):
        self.assertEqual(self.prove(), {FLAG: NEW})
        self.assertEqual(g.check_weak_statics(None, {}, None), {})

    def test_the_object(self):
        message = "must be compiled WEAK in .bss, in a section group"
        self.refuse(message, compiled=self.compiled(bind=1))
        self.refuse(message, compiled=self.compiled(grouped=False))
        self.refuse(message, nobits=False)
        self.refuse(message, name=None)

    def test_only_its_function_uses_it(self):
        message = "must be used by its function _ZnwjPvj, through the GOT, and by no other"
        for sites in ((), ({**self.SITE, "symbol": "x"},), (self.SITE, {**self.SITE, "function": "_Z1fv"}),
                      ({**self.SITE, "kind": "gotoff"},)):
            with self.subTest(sites=sites):
                self.refuse(message, sites=sites)

    def test_its_place(self):
        self.refuse("must be one that the unit TU supplied .no mapping symbol",
                    unit=thread_spec(tu={"name": "mutex.cpp", "file_symbol_index": 38328}))
        self.refuse("supplied .address differs", address=VALUE + 1)
        self.refuse("supplied .address differs", retail_size=2)

    def test_the_live_image(self):
        rows = r.read_bss_locals(g.ROOT / "config/symbols.tsv")
        with patch.object(g, "retail_bss_locals", return_value=rows[:-1]):
            self.refuse("bss local symbols of config/symbols.tsv differ", retail=object())
        image = object()
        with patch.object(g, "retail_bss_locals", return_value=rows), patch.object(g, "check_retail_static_uses") as uses:
            self.prove(retail=image)
        self.assertEqual(uses.call_args.args, (image, FLAG, VALUE, SLOT, START, END))

    def test_bss_locals_of_the_live_image(self):
        table = [Symbol("$d", 0x10, 0, 0, 0, 8), Symbol("A.cpp", 0, 0, 4, 0, 0xFFF1), Symbol("x", 0x30, 4, 1, 0, 8),
                 Symbol("$d", 0x20, 0, 0, 0, 8), Symbol("g", 0x40, 4, 0x11, 0, 8), Symbol(".bss", 0x10, 0, 3, 0, 8),
                 Symbol("$d", 0x50, 0, 0, 0, 7)]
        for symbol in table:
            symbol.table = ".symtab"
        image = SimpleNamespace(symbols=table, section=lambda name: SimpleNamespace(index=8))
        self.assertEqual(g.retail_bss_locals(image), [(0x10, 0, ""), (0x20, 0, "1"), (0x30, 4, "1")])

    def test_build_context_runs_the_proof(self):
        from pathlib import Path
        import tempfile
        from unittest.mock import MagicMock
        from tests.test_tu_v3714 import BuildContextTests, Reached
        for retail in (None, MagicMock()):
            stub = MagicMock(side_effect=Reached)
            with tempfile.TemporaryDirectory() as directory, self.assertRaises(Reached):
                BuildContextTests().build(retail, Path(directory), check_weak_statics=stub)
            self.assertIs(stub.call_args.args[-1], retail)


class RetailUsesTests(unittest.TestCase):
    """Code at 0x1000 whose function [0x1010, 0x1020) holds the slot's literal at 0x101c."""

    def check(self, words=((0x101C, SLOT),), shift=0, sites=((SLOT, 23, 0),), executable=True, words_at=()):
        memory = bytearray(0x40)
        for place, target in words:
            struct.pack_into("<I", memory, place - 0x1000 + shift, (target - g.GOT_ORIGIN) & 0xFFFFFFFF)
        data = {SLOT: VALUE, **dict(words_at)}

        class Image:
            sections = [SimpleNamespace(is_exec=False, sh_addr=0, sh_size=0),
                        SimpleNamespace(is_exec=executable, sh_addr=0x1000, sh_size=len(memory))]
            symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol(FLAG, VALUE, 1, 0x21, 0, 9), Symbol("x", VALUE, 1, 0x11, 0, 9)]

            def read_at(self, address, size):
                if 0x1000 <= address < 0x1000 + len(memory):
                    return bytes(memory[address - 0x1000:address - 0x1000 + size])
                return struct.pack("<I", data.get(address, 0))
        for symbol in Image.symbols:
            symbol.table = ".dynsym"
        relocs = [Relocation(".rel.dyn", ".dynsym", None, place, kind, symbol, None) for place, kind, symbol in sites]
        with patch.object(g, "relocations", return_value=relocs):
            g.check_retail_static_uses(Image(), FLAG, VALUE, SLOT, 0x1010, 0x1020)

    def refuse(self, message, **change):
        with self.assertRaisesRegex(ValueError, message):
            self.check(**change)

    def test_only_the_function(self):
        self.check()
        self.check(words=((0x101C, SLOT), (0x1010, SLOT)))
        self.check(sites=((SLOT, 21, 1),))
        self.check(sites=((SLOT, 23, 0), (0x5000, 2, 2)))   # another object's relocation

    def test_other_code(self):
        message = "retail code other than its own function uses the weak static"
        self.refuse(message, words=())
        self.refuse(message, executable=False)
        for place in (0x100C, 0x1020, 0x1000, 0x103C):
            with self.subTest(place=hex(place)):
                self.refuse(message, words=((0x101C, SLOT), (place, SLOT)))
                self.refuse(message, words=((place, SLOT),))
        self.refuse(message, words=((0x101C, SLOT), (0x1014, VALUE)))
        self.refuse(message, shift=2, words=((0x1014, SLOT),))   # no literal is unaligned
        memory = ((0x101C, SLOT), (0x1026, SLOT))
        self.check(words=memory)

    def test_other_relocations(self):
        message = "a retail relocation other than its GOT slot's refers to the weak static"
        self.refuse(message, sites=())
        self.refuse(message, sites=((SLOT, 23, 0), (0x5000, 2, 1)))
        self.refuse(message, sites=((SLOT, 23, 0), (0x5000, 23, 0)), words_at=((0x5000, VALUE),))
        self.refuse(message, sites=((SLOT, 0, 0),))


if __name__ == "__main__":
    unittest.main()
