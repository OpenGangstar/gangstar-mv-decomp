"""got-tools-v3.7.17: open_extras, an unmatched game function of the unit's TU that is compiled at its
retail size and may be the only user of the bindings and data sections it lists. Uncredited."""

import json
import os
from pathlib import Path
import struct
import tempfile
from types import SimpleNamespace
import unittest
from unittest.mock import MagicMock, patch

from tools import got_generic as g
from tools import tu_rules as r
from tools.elf import ElfFile, Section, Symbol
from tools.project import Relocation

import test_tu_v3714 as v3714

VEHICLE = {"name": "Vehicle.cpp", "file_symbol_index": 14083}
KEY = ("Vehicle.cpp", "14083")
F = "_Z1fv"
OPEN, PLACE, SIZE = "_ZNK7Vehicle11isHiVehicleEv", 0x3464F8, 16
SECOND, SECOND_PLACE, SECOND_SIZE = "_ZNK7Vehicle10isLeftDoorEPKN6glitch5scene10ISceneNodeE", 0x346340, 14
FADD = v3714.FADD
RESTORE = "_ZN11SSegmentExt7RestoreEv"
THUMB = {"address": "0x28ec11", "size": 96,
         "sha256": "60ecd2c7bca4de9bc52ece0e4f690de2558463fd5c2573952938314fc7096c40"}
GLOBAL, SLOT = "gTempCursorID", 0x6769B8
TEXT, TEXT_PLACE = ".rodata._ZL4name", 0x5C32D0
SPAN = {"address": hex(TEXT_PLACE), "size": 20,
        "sha256": "92e7d7561939a72bb5cf8f7a75ec42c305ebee8f08d9f0b467c924ec8743d90e"}
CALL, GOT_BREL, GOTOFF, ABS32 = 10, 26, 24, 2
IMPORTS = ("__aeabi_fadd", RESTORE, GLOBAL)
# Symbol table indices of the object below.
FADD_AT, RESTORE_AT, GLOBAL_AT, TEXT_AT, OPEN_AT = 4, 5, 6, 7, 2
F_SECTION, OPEN_SECTION, SECOND_SECTION, TEXT_SECTION = 1, 2, 3, 4


def spec(**extra):
    result = {"source": "src/x.cpp", "flags": ["-fPIC"], "verification_mode": r.TU_MODE, "tu": dict(VEHICLE),
              "symbols": {F: {"kind": "code", "address": "0x340001"}}, "extra_definitions": sorted([OPEN, SECOND]),
              "external_functions": {"__aeabi_fadd": FADD}, "open_extras": {OPEN: ["__aeabi_fadd"]}}
    result.update(extra)
    return {key: value for key, value in result.items() if value is not None}


def unit_object(size=SIZE, together=False, text=False):
    """f, the open extra and a second extra, each in its own section, and a string when *text*."""
    lengths = (16, size + (16 if together else 0), 16, 20)
    names = (".text." + F, ".text." + OPEN, ".note" if together else ".text." + SECOND, TEXT if text else ".comment")
    sections, offset = [Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0)], 0
    for index, (name, length) in enumerate(zip(names, lengths), 1):
        flags = 6 if index < (3 if together else 4) else 2 if text else 0
        sections.append(Section(index, name, 1, flags, 0, offset, 0 if together and index == 3 else length, 0, 0, 4, 0))
        offset += length
    second = Symbol(SECOND, size + 1 if together else 1, SECOND_SIZE, 0x12, 0, 2 if together else 3)
    table = [Symbol("", 0, 0, 0, 0, 0), Symbol(F, 1, 16, 0x12, 0, 1), Symbol(OPEN, 1, size, 0x12, 0, 2), second,
             *[Symbol(name, 0, 0, 0x10, 0, 0) for name in IMPORTS],
             Symbol("_ZL4name", 0, 19, 1, 0, 4) if text else Symbol("", 0, 0, 0, 0, 0)]
    return ElfFile("unit.o", bytes(offset), 1, 40, 0, 0x05000000, sections, table)


def site(section, offset, kind, symbol):
    return Relocation(".rel.text", ".symtab", section, offset, kind, symbol, None)


class SchemaTests(unittest.TestCase):
    def check(self, unit):
        with patch.object(g, "check_source"):
            return g.validate_spec(unit)

    def refuse(self, message, **change):
        with self.assertRaisesRegex(ValueError, message):
            self.check(spec(**change))

    def test_declared(self):
        self.check(spec())
        self.check(spec(external_globals={GLOBAL: {"got_slot": hex(SLOT)}}, local_rodata={TEXT: SPAN},
                        open_extras={OPEN: [TEXT, "__aeabi_fadd", GLOBAL]}))
        with patch.object(g, "check_source"):
            self.assertEqual(g.record_fields(spec())["open_extras"], {OPEN: ["__aeabi_fadd"]})
            self.assertNotIn("open_extras", g.record_fields(spec(open_extras=None)))

    def test_mapping(self):
        for value in ({}, [OPEN], {OPEN: ["__aeabi_fadd"], SECOND: ["__aeabi_fadd"]}):
            with self.subTest(value=value):
                self.refuse("open_extras must be a sorted nonempty mapping", open_extras=value)

    def test_names(self):
        message = "an open extra lists names, sorted and unique, each one declared"
        for uses in ([], "__aeabi_fadd", {"__aeabi_fadd": 1}, ["__aeabi_fadd"] * 2, ["__aeabi_fsub"], [1],
                     ["__aeabi_fadd", RESTORE]):
            with self.subTest(uses=uses):
                self.refuse(message, open_extras={OPEN: uses}, external_functions={
                    "__aeabi_fadd": FADD, RESTORE: THUMB})

    def test_function_of_the_extra_list_alone(self):
        message = "an open extra must be a function in extra_definitions and in no other list"
        self.refuse(message, extra_definitions=[SECOND])
        self.refuse(message, extra_definitions=["_ZTV7Vehicle"], open_extras={"_ZTV7Vehicle": ["__aeabi_fadd"]})
        atof = {"extra_definitions": [v3714.ATOF], "open_extras": {v3714.ATOF: ["__aeabi_fadd"]}}
        for key in ("foreign_comdats", "library_comdats"):
            self.refuse(message, **atof, **{key: {v3714.ATOF: v3714.DIGESTS}})

    def test_never_a_selection(self):
        self.refuse("extra definition must be an unselected",
                    symbols={OPEN: {"kind": "code", "address": hex(PLACE | 1)}})

    def test_only_in_tu_mode(self):
        self.refuse("open_extras is allowed only in", verification_mode=g.MODE, tu=None)


class RepositoryRuleTests(unittest.TestCase):
    def errors(self, unit=None, others=(), exceptions=()):
        config = g.ROOT / "config"
        units = {"u": unit or spec(), **dict(others)}
        found = r.check_units(units, r.read_tu_rows(config / "tu.tsv"), [], r.read_symbols(config / "symbols.tsv"),
                              {name for name, _ in others}, set(exceptions), lambda path: "")
        return [error for error in found if "open extra" in error]

    def test_own_unselected_function(self):
        self.assertEqual(self.errors(), [])

    def test_other_tu_ignores_the_exception_list(self):
        unit = spec(tu=v3714.APP)
        for exceptions in ((), {("u", OPEN)}):
            error, = self.errors(unit, exceptions=exceptions)
            self.assertIn("(it belongs to Vehicle.cpp#14083)", error)

    def test_not_a_game_function(self):
        error, = self.errors(spec(extra_definitions=[v3714.ATOF], open_extras={v3714.ATOF: ["__aeabi_fadd"]}))
        self.assertIn("is not a game function", error)
        for name in ("_ZTV7Vehicle", "_Z8nothingsv"):
            error, = self.errors(spec(open_extras={name: ["__aeabi_fadd"]}))
            self.assertIn("(it is not one retail function)", error)

    def test_selected_anywhere(self):
        for name, address in ((OPEN, "0x100"), ("_Z5aliasv", hex(PLACE | 1)), ("_Z5aliasv", hex(PLACE))):
            other = {"source": "src/y.cpp", "symbols": {name: {"kind": "code", "address": address}}}
            with self.subTest(name=name, address=address):
                error, = self.errors(others=[("a", other)])
                self.assertIn("(a unit selects it)", error)

    def test_size_and_name_of_the_committed_row(self):
        rows, symbols = ({PLACE: {"tu": KEY[0], "file_symbol_index": KEY[1], "size": "16", "symbol": OPEN}},
                         {OPEN: [(".text", PLACE | 1, SIZE, 2)]})
        self.assertIsNone(r.open_extra_error(OPEN, symbols, rows, set(), KEY))
        for change in ({"size": "20"}, {"symbol": "_Z5aliasv"}):
            with self.subTest(change=change):
                self.assertIn("another size or symbol",
                              r.open_extra_error(OPEN, symbols, {PLACE: {**rows[PLACE], **change}}, set(), KEY))

    def test_committed_units_pass(self):
        config = json.loads((g.ROOT / "config/android-arm.json").read_text(encoding="utf-8"))
        errors, _ = r.check_repository(g.ROOT, config, "HEAD")
        self.assertEqual([error for error in errors if "open extra" in error], [])


class AnalyzeObjectTests(unittest.TestCase):
    def analyze(self, sites=(site(OPEN_SECTION, 8, CALL, FADD_AT),), compiled=None, **change):
        compiled = compiled or unit_object()
        used = {row.symbol_index for row in sites}
        compiled.symbols[:] = [symbol if index in used or symbol.name not in IMPORTS else Symbol("", 0, 0, 0, 0, 0)
                               for index, symbol in enumerate(compiled.symbols)]
        for symbol in compiled.symbols:
            symbol.table = ".symtab"
        with patch.object(g, "relocations", lambda elf: iter(sites)), patch.object(g, "check_source"):
            return g.analyze_object(compiled, spec(**change))

    def refuse(self, message, *args, **kwargs):
        with self.assertRaisesRegex(ValueError, message):
            self.analyze(*args, **kwargs)

    def test_only_user_of_a_binding(self):
        analysis = self.analyze()
        self.assertEqual(analysis["extra_only_bindings"], ["__aeabi_fadd"])
        self.assertEqual(analysis["open_sites"], [{"function": OPEN, "offset": 8, "type": CALL, "implicit": 0,
                                                   "symbol": "__aeabi_fadd", "kind": "plt"}])
        self.assertEqual(analysis["sites"], [])  # nothing of it is a proof of selected code

    def test_every_kind_of_use(self):
        sites = (site(OPEN_SECTION, 0, CALL, RESTORE_AT), site(OPEN_SECTION, 8, GOT_BREL, GLOBAL_AT),
                 site(OPEN_SECTION, 12, GOTOFF, TEXT_AT))
        change = {"external_functions": {RESTORE: THUMB}, "external_globals": {GLOBAL: {"got_slot": hex(SLOT)}},
                  "local_rodata": {TEXT: SPAN}}
        for order in (1, -1):
            analysis = self.analyze(sites[::order], unit_object(text=True), **change,
                                    open_extras={OPEN: sorted([TEXT, RESTORE, GLOBAL])})
            self.assertEqual({row["kind"] for row in analysis["open_sites"]}, {"thumb", "got", "gotoff"})
        self.refuse("must list exactly the names that only open extras use: " + TEXT, sites, unit_object(text=True),
                    **change, open_extras={OPEN: sorted([RESTORE, GLOBAL])})

    def test_undeclared_extra_stays_refused(self):
        self.refuse("extra-only bindings are allowed only on legacy units.*__aeabi_fadd", open_extras=None)
        both = {"external_functions": {"__aeabi_fadd": FADD, RESTORE: THUMB}}
        self.refuse("extra-only bindings are allowed only on legacy units.*" + RESTORE,
                    (site(OPEN_SECTION, 8, CALL, FADD_AT), site(SECOND_SECTION, 0, CALL, RESTORE_AT)), **both)

    def test_undeclared_import_is_refused(self):
        """Before v3.7.17 a unit could leave out the binding, and the context resolved the name."""
        for section, name in ((OPEN_SECTION, OPEN), (SECOND_SECTION, SECOND)):
            sites = (site(OPEN_SECTION, 8, CALL, FADD_AT), site(section, 0, CALL, RESTORE_AT))
            self.refuse(name + ": an extra function imports the undeclared " + RESTORE, sites)
        self.refuse("imports the undeclared __aeabi_fadd", external_functions=None, open_extras=None)

    def test_undeclared_extra_with_a_data_section(self):
        sites = (site(OPEN_SECTION, 8, CALL, FADD_AT), site(SECOND_SECTION, 0, GOTOFF, TEXT_AT))
        self.refuse("only this extra function uses " + TEXT, sites, unit_object(text=True), local_rodata={TEXT: SPAN})

    def test_binding_of_a_selection_is_not_listed(self):
        sites = (site(OPEN_SECTION, 8, CALL, FADD_AT), site(F_SECTION, 4, CALL, FADD_AT))
        for order in (1, -1):
            self.refuse("use: none, so the entry is not needed", sites[::order])
            self.assertEqual(self.analyze(sites[::order], open_extras=None)["extra_only_bindings"], [])

    def test_section_of_a_selection_is_not_listed(self):
        sites = (site(OPEN_SECTION, 8, CALL, FADD_AT), site(OPEN_SECTION, 12, GOTOFF, TEXT_AT),
                 site(F_SECTION, 4, GOTOFF, TEXT_AT))
        change = {"compiled": unit_object(text=True), "local_rodata": {TEXT: SPAN}}
        self.assertEqual(len(self.analyze(sites, **change)["open_sites"]), 2)
        self.refuse("must list exactly the names that only open extras use: __aeabi_fadd$", sites, **change,
                    open_extras={OPEN: [TEXT, "__aeabi_fadd"]})

    def test_unneeded_name(self):
        both = {"external_functions": {"__aeabi_fadd": FADD, RESTORE: THUMB}}
        sites = (site(OPEN_SECTION, 8, CALL, FADD_AT), site(F_SECTION, 4, CALL, RESTORE_AT))
        self.refuse("must list exactly the names that only open extras use: __aeabi_fadd$", sites, **both,
                    open_extras={OPEN: [RESTORE, "__aeabi_fadd"]})

    def test_two_open_extras_list_their_own_uses(self):
        sites = (site(OPEN_SECTION, 8, CALL, FADD_AT), site(SECOND_SECTION, 0, CALL, FADD_AT))
        self.analyze(sites, open_extras={SECOND: ["__aeabi_fadd"], OPEN: ["__aeabi_fadd"]})
        self.refuse(SECOND + ": an open extra must list exactly", sites[:1],
                    open_extras={SECOND: ["__aeabi_fadd"], OPEN: ["__aeabi_fadd"]})

    def test_retail_size(self):
        self.refuse("alone in its section, compiled at its retail size", compiled=unit_object(size=12))

    def test_shared_section(self):
        rows = {**g.retail_definition_rows(), SECOND: [SECOND, hex(PLACE + SIZE | 1), SECOND_SIZE, 1, 2, 0, False]}
        with patch.object(g, "retail_definition_rows", return_value=rows):
            self.refuse("alone in its section, compiled at its retail size", compiled=unit_object(together=True))

    def test_game_function_of_the_tu(self):
        self.refuse(r"must be a game function of the unit's TU \(it belongs to Vehicle.cpp#14083\)", tu=v3714.APP)
        with patch.object(r, "read_tu_rows", return_value={}):
            self.refuse("is not a game function in config/tu.tsv")

    def test_unsupported_use(self):
        self.refuse("uses __aeabi_fadd in an unsupported way", (site(OPEN_SECTION, 8, ABS32, FADD_AT),))
        self.refuse("crosses its extent", (site(OPEN_SECTION, SIZE - 2, CALL, FADD_AT),))
        for kind, offset in ((ABS32, 12), (GOTOFF, 10), (GOTOFF, SIZE)):
            sites = (site(OPEN_SECTION, 8, CALL, FADD_AT), site(OPEN_SECTION, offset, kind, TEXT_AT))
            with self.subTest(kind=kind, offset=offset):
                self.refuse("uses " + TEXT.replace(".", r"\.") + " in an unsupported way", sites,
                            unit_object(text=True), local_rodata={TEXT: SPAN},
                            open_extras={OPEN: [TEXT, "__aeabi_fadd"]})

    def test_call_from_a_selection_is_a_proof_of_the_selection(self):
        """f calls the open extra: the row must resolve to the extra's retail address."""
        analysis = self.analyze((site(OPEN_SECTION, 8, CALL, FADD_AT), site(F_SECTION, 4, CALL, OPEN_AT)))
        row, = analysis["sites"]
        self.assertEqual((row["function"], row["symbol"], row["kind"]), (F, OPEN, "extra"))

    def test_the_static_initializer_may_not_call_it(self):
        self.assertNotIn(OPEN, g.local_extras_of(spec()))  # only a verified local extra may be called there

    def test_legacy_units_are_unchanged(self):
        self.assertEqual(g.check_open_extras(None, {"verification_mode": g.MODE}, {}, ["memcpy"], set(), {}), [])


def branch(kind, place, target):
    offset = target - ((place + 4) if kind == "bl" else (place + 4) & ~3)
    return struct.pack("<HH", 0xF000 | offset >> 12 & 0x7FF, (0xF800 if kind == "bl" else 0xE800) | offset >> 1 & 0x7FF)


class Image:
    """A function at PLACE: BL Restore, BLX fadd, then a two-word literal pool."""

    def __init__(self, restore=0x28EC10, fadd=0x27EFDC, words=(SLOT - g.GOT_ORIGIN, TEXT_PLACE + 4 - g.GOT_ORIGIN),
                 pool="$d", start="$t"):
        self.data = (branch("bl", PLACE, restore) + branch("blx", PLACE + 4, fadd)
                     + struct.pack("<II", *(word & 0xFFFFFFFF for word in words)))
        self.symbols = [Symbol(start, PLACE, 0, 0, 0, 7), Symbol(pool, PLACE + 8, 0, 0, 0, 7)]
        for symbol in self.symbols:
            symbol.table = ".symtab"

    def read_at(self, address, size):
        return self.data[address - PLACE:address - PLACE + size]


class RetailReferenceTests(unittest.TestCase):
    UNIT = {"external_functions": {"__aeabi_fadd": FADD, RESTORE: THUMB}, "external_globals": {GLOBAL: {
        "got_slot": hex(SLOT)}}, "symbols": {}, "open_extras": {OPEN: [TEXT, RESTORE, "__aeabi_fadd", GLOBAL]}}
    EXTRA = {"name": OPEN, "address": PLACE, "retail_size": SIZE, "compiled_size": SIZE}
    LITERAL = {"function": OPEN, "section": TEXT, "section_address": TEXT_PLACE, "target_offset": 0, "implicit": 4}

    def check(self, retail, sites=(LITERAL,)):
        g.check_open_extras_retail(retail, self.UNIT, [self.EXTRA], sites)

    def test_retail_refers_to_every_name(self):
        self.check(Image())

    def test_refusals(self):
        slot, text = SLOT - g.GOT_ORIGIN, TEXT_PLACE + 4 - g.GOT_ORIGIN
        for image, name in ((Image(restore=0x28EC14), RESTORE), (Image(fadd=0x27EFE0), "__aeabi_fadd"),
                            (Image(words=(slot + 4, text)), GLOBAL), (Image(words=(slot, text + 4)), TEXT),
                            (Image(pool="$t"), TEXT)):
            with self.subTest(name=name), \
                    self.assertRaisesRegex(ValueError, "retail's own function does not refer to " + name):
                self.check(image)
        with self.assertRaisesRegex(ValueError, "does not refer to " + TEXT):
            self.check(Image(), ())
        with self.assertRaisesRegex(ValueError, "does not refer to " + TEXT):
            self.check(Image(), (self.LITERAL, {**self.LITERAL, "implicit": 8}))
        with self.assertRaisesRegex(ValueError, "no Thumb mapping symbol"):
            self.check(Image(start="$a"))

    def test_a_pool_word_is_no_call(self):
        """A literal that looks like a BL counts as data, and code that looks like a literal as code."""
        word, = struct.unpack("<I", branch("bl", PLACE + 8, 0x28EC10))
        image = Image(restore=0x28EC14, words=(word, 0))
        calls, words = g.retail_references(image, PLACE, SIZE)
        self.assertNotIn(("bl", 0x28EC10), calls)
        self.assertEqual(words, {word, 0})

    def test_units_without_the_key_are_untouched(self):
        g.check_open_extras_retail(None, {"symbols": {}}, [], ())

    @unittest.skipUnless(Path(os.environ.get("MIAMI_RETAIL_SO", "")).is_file(), "MIAMI_RETAIL_SO not set")
    def test_a_retail_function(self):
        """buildCollisions (0x2d5340) calls SSegmentExt::Restore; it never uses gTempCursorID."""
        calls, words = g.retail_references(ElfFile.load(os.environ["MIAMI_RETAIL_SO"]), 0x2D5340, 692)
        self.assertIn(("bl", 0x28EC10), calls)
        self.assertNotIn(SLOT - g.GOT_ORIGIN, words)


class LinkedTests(unittest.TestCase):
    ROW = {"function": OPEN, "offset": 0, "type": CALL, "symbol": RESTORE, "implicit": 0, "kind": "thumb"}

    def test_provenance(self):
        proof = g.open_extra_provenance(Image(), spec(), [RetailReferenceTests.EXTRA])
        self.assertEqual(proof, {OPEN: {"address": hex(PLACE), "size": SIZE, "only_open_uses": ["__aeabi_fadd"],
                                        "linked_sha256": g.digest(Image().data), "bytes_compared": False,
                                        "credit": 0}})

    def build(self, retail, directory):
        """The real build_context around stubs (test_tu_v3714), up to provenance.json."""
        calls, sites = [], MagicMock(side_effect=lambda image, analysis, *rest: calls.append(analysis) or [])
        live = MagicMock()
        case = v3714.BuildContextTests()
        analysis = {"extras": [RetailReferenceTests.EXTRA], "sections": {}, "sites": ["selected"], "starts": {},
                    "definitions": [], "discarded": [], "static_initializer": None, "tail_merged_pools": {},
                    "open_sites": [self.ROW]}
        for extra in analysis["extras"]:
            extra.setdefault("nobits", False)
        with patch.object(v3714, "spec", spec), \
                patch.object(g, "validate_spec", return_value=({}, {}, {})), patch.object(g.os, "replace"):
            case.build(retail, directory, analyze_object=MagicMock(return_value=analysis),
                       validate_linked_sites=sites, check_open_extras_retail=live,
                       open_extra_provenance=MagicMock(return_value={OPEN: {"credit": 0}}),
                       check_foreign_comdats=MagicMock(return_value={}),
                       check_weak_statics=MagicMock(return_value={}),
                       check_comdat_emission=MagicMock(return_value={}),
                       check_comdat_referrers=MagicMock(return_value={}),
                       check_foreign_comdats_linked=MagicMock(return_value={}),
                       check_library_comdats_linked=MagicMock(return_value={}),
                       validate_linked_companions=MagicMock(return_value=[]),
                       validate_linked_unit_globals=MagicMock(), oversize_provenance=MagicMock(return_value=[]))
        proof = json.loads((directory / "unit.got-generic/provenance.json").read_text(encoding="utf-8"))
        return calls, live, proof

    def test_build_context_proves_the_sites_in_both_modes(self):
        for retail in (None, MagicMock()):
            with self.subTest(live=retail is not None), tempfile.TemporaryDirectory() as directory:
                calls, live, proof = self.build(retail, Path(directory))
                self.assertEqual([call["sites"] for call in calls], [["selected"], [self.ROW]])
                self.assertEqual(calls[1]["starts"], {OPEN: PLACE})
                self.assertEqual(live.call_count, int(retail is not None))
                if retail is not None:
                    self.assertEqual(live.call_args.args[-1], [self.ROW])
                self.assertEqual(proof["open_extras"], {OPEN: {"credit": 0}})
                self.assertEqual(proof["credit"], g.ZERO)

    def test_a_site_must_reach_its_declared_target(self):
        analysis = {"sections": {}, "starts": {OPEN: PLACE}, "sites": [self.ROW]}
        with patch.object(g, "validate_spec", return_value=({RESTORE: THUMB}, {}, {})):
            self.assertEqual(len(g.validate_linked_sites(Image(), analysis, {}, {})), 1)
            with self.assertRaisesRegex(ValueError, "resolved to bl 0x28ec14"):
                g.validate_linked_sites(Image(restore=0x28EC14), analysis, {}, {})


if __name__ == "__main__":
    unittest.main()
