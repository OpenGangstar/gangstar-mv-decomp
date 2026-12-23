"""got-tools-v3.7.15: occurrences of a string inside another TU's data tables, named and `C.N` parts of
a shared `.rodata`, and units whose only selection is their static initializer."""

from copy import deepcopy
import struct
from types import SimpleNamespace
import unittest
from unittest.mock import patch

from tools import got_generic as g
from tools import tu_rules as r
from tools.elf import ElfFile, Section, Symbol
from tools.project import Relocation
from tests import test_tu_v3711 as v3711
from tests.test_got_generic_v32 import BODY, initializer_object, sec
from tests.test_tu_v3713 import NoRelocations, pack, symbol
from tests.test_tu_v376 import CAR, Rodata, merged, sha
from tests.test_tu_v378 import JUMP_ENTRY, JUMP_SITES, JUMP_SPEC, jump_object


class ForeignStringTableTests(NoRelocations):
    """Volumes::UpdateLocalization: "on" is the tail of "UseColIcon", and FreeType's
    ft_standard_glyph_names, one unmerged object of many strings, holds "colon"."""
    TABLE = b"ab\0zes\0\0"        # 0x1010; "es" 4-aligned at 0x1014, its string unaligned at 0x1013

    def tables(self, data=TABLE, name="names", size=None, kind=1, bind=0, tu=CAR, files=("other.c",), at=0x1010,
               section=".rodata", table=".symtab"):
        image = Rodata(0x1000, pack(b"perfFarHighRes") + data)
        row = symbol(name, at, len(data) if size is None else size, kind, bind)
        row.table = table
        image.symbols = [*(symbol(file, 0, 0, 4) for file in files), row]
        image.sections = [None, image.rodata]
        image.rodata.name = section
        return image, {"verification_mode": r.TU_MODE, "tu": tu}

    def found(self, **change):
        return g.foreign_string_tables(*self.tables(**change))

    def test_another_tus_table(self):
        self.assertEqual(self.found(), [(0x1010, 0x1018)])

    def test_objects_that_stay_possible_places(self):
        cases = {
            "the unit's own": {"tu": {"name": "other.c", "file_symbol_index": 0}},
            "a unit without tu": {"tu": None},
            "no file group": {"files": ()},
            "a global, which has no file group": {"bind": 1},
            "without a size": {"size": 0},
            "not an object": {"kind": 0},
            "without a name": {"name": ""},
            "another section": {"section": ".data"},
            "a dynamic symbol": {"table": ".dynsym"},
            "one string": {"data": b"zzes\0\0\0\0"},
            "one string after padding": {"data": b"\0\0\0\0zzes"},
        }
        for label, change in cases.items():
            with self.subTest(label):
                self.assertEqual(self.found(**change), [])

    def test_the_last_file_symbol_owns(self):
        own = {"name": "other.c", "file_symbol_index": 1}
        self.assertEqual(self.found(tu=own, files=("x.c", "other.c")), [])
        self.assertEqual(len(self.found(tu=own, files=("other.c", "x.c"))), 1)
        self.assertEqual(len(self.found(tu=own, files=("x.c", "y.c", "other.c"))), 1)

    def check(self, start=0x100c, **change):
        image, spec = self.tables(**change)
        text = image.read_at(start, 4)
        spec["local_rodata"] = merged(start, text, suffix=True, suffix_alignment=4)
        with patch.object(g, "own_rodata_ranges", return_value=[]):
            g.check_merged_foreign_retail(image, spec)

    def refuse(self, message, **change):
        with self.assertRaisesRegex(ValueError, message):
            self.check(**change)

    def test_an_occurrence_in_the_table_is_no_candidate(self):
        self.check()
        self.refuse("starts unaligned at 0x1013", bind=1)
        # A competitor that ld would sort first, were it a mergeable string.
        better = b"ab\0\0AAAAes\0\0"
        self.check(data=better)
        self.refuse("into another string", data=better, bind=1)

    def test_only_an_occurrence_wholly_inside(self):
        self.refuse("starts unaligned at 0x1013", size=6)   # its NUL is outside
        self.check(data=b"\0\0zzes\0x", at=0x1014, size=4)   # it is the table's first string
        self.refuse("starts unaligned at 0x1016", data=b"ab\0c\0\0zzes\0\0", size=5)   # it follows the table

    def test_a_container_in_the_table_is_still_refused(self):
        self.refuse("is not the 4-aligned tail", start=0x1014)


NAMED = "_ZN5MenusL16s_helpCategoriesE"
COMPOUND = "_ZZN5Menus17ServiceWeaponShopC1EvE"
PARTS = [{"offset": 0, "size": 8, "function": "_Z1fi"},
         {"offset": 8, "size": 12, "object": NAMED, "kind": "named"},
         {"offset": 20, "size": 8, "object": COMPOUND, "kind": "C.N"}]
SHARED = {"address": "0x5bd9b0", "size": 28, "sha256": "0" * 64, "parts": PARTS}
SHARED_SPEC = {**JUMP_SPEC, "tu": CAR, "jump_tables": {".rodata": SHARED}}


def parts_with(index, **change):
    parts = deepcopy(PARTS)
    parts[index].update(change)
    return {**SHARED, "parts": [{k: v for k, v in part.items() if v is not None} for part in parts]}


class SharedObjectPartTests(unittest.TestCase):
    """MenuState.cpp: Infos::Notify's jump table, then tables that the constructors and the static
    initializer reach from section anchors, in one plain .rodata."""

    def unit(self, literal=8, named=NAMED, compound=COMPOUND + "3C.7", extra=(), bind=0, size=12):
        base = jump_object(g_literal=literal)
        data = base.data[:56] + base.data[56:64] + bytes(range(1, 21))
        sections = [*base.sections[:3], Section(3, ".rodata", 1, 2, 0, 56, 28, 0, 0, 4, 0)]
        table = [s for s in base.symbols if s.name != "CSWTCH.3"]
        table.insert(4, Symbol(named, 8, size, bind << 4 | 1, 0, 3))
        table += [Symbol(compound, 20, 8, 1, 0, 3), *extra]
        return ElfFile("unit.o", data, 1, 40, 0, 0x05000000, sections, table)

    def layout(self, compiled=None, entry=SHARED, sites=JUMP_SITES, initializer=False):
        compiled = compiled or self.unit()
        table = list(compiled.symbols)
        owners = {"_Z1fi": (1, table[5])}
        sinit = {"index": 2, "symbol": table[6]} if initializer else None
        if not initializer:
            owners["_Z1gi"] = (2, table[6])
        with patch.object(g, "relocations", return_value=list(sites)):
            return g.shared_jump_table_layout(compiled, {**SHARED_SPEC, "jump_tables": {".rodata": entry}},
                                              entry, owners, table, sinit)

    def refuse(self, message, **change):
        with self.assertRaisesRegex(ValueError, message):
            self.layout(**change)

    def test_schema(self):
        self.assertEqual(g.jump_tables_of(SHARED_SPEC), {".rodata": SHARED})
        for label, entry in {
                "unknown kind": parts_with(1, kind="exact"), "foreign": parts_with(1, kind="foreign"),
                "generated name": parts_with(1, object="_ZZ1fvE1k.3"), "no kind": parts_with(1, kind=None),
                "table with a kind": parts_with(0, kind="named"), "extra key": parts_with(1, bind=0),
                "not a compound prefix": parts_with(2, object="_ZL1k"), "not a name": parts_with(1, object="a b"),
                "unaligned": parts_with(1, offset=9, size=11), "empty": parts_with(1, size=0)}.items():
            with self.subTest(label), self.assertRaisesRegex(ValueError, "part"):
                g.jump_tables_of({**SHARED_SPEC, "jump_tables": {".rodata": entry}})

    def test_references(self):
        # The first byte, a shared anchor inside the object, its last byte, and the compound constant.
        for literal in (8, 12, 19, 20, 27):
            for initializer in (False, True):
                with self.subTest(literal=literal, initializer=initializer):
                    self.layout(self.unit(literal), initializer=initializer)
        self.layout(sites=JUMP_SITES[:3])   # GCC may reach it from another section's anchor
        self.refuse("does not address a part start", compiled=self.unit(28))
        self.refuse("does not address a part start", compiled=self.unit(4))
        self.refuse("jump table of _Z1fi is addressed by _Z1gi", compiled=self.unit(0))
        for literal in (0, 4, 28):
            self.refuse("the static initializer addresses", compiled=self.unit(literal), initializer=True)
        self.refuse("other than by a GOTOFF literal", initializer=True,
                    sites=[*JUMP_SITES[:3], Relocation(".rel.text", ".symtab", 2, 12, 2, 2, None)])

    def test_the_initializer_may_not_address_a_cswtch(self):
        entry = {**SHARED, "parts": [PARTS[0], {"offset": 8, "size": 12, "object": "CSWTCH.3"}, PARTS[2]]}
        compiled = self.unit(named="CSWTCH.3")
        self.layout(compiled, entry)
        self.refuse("the static initializer addresses 0x8", compiled=compiled, entry=entry, initializer=True)
        self.refuse("part at 0x8 is not referenced", compiled=compiled, entry=entry, sites=JUMP_SITES[:3])

    def test_compiled_objects(self):
        for label, change in {
                "another name": {"named": "_ZN5MenusL16s_helpCategorieE"}, "a global": {"bind": 1},
                "another size": {"size": 8}, "another function's constant": {"compound": "_ZZ1gvE3C.7"},
                "a wrong length digit": {"compound": COMPOUND + "4C.7"},
                "one more": {"extra": [Symbol("_ZL1k", 12, 4, 1, 0, 3)]}}.items():
            with self.subTest(label):
                self.refuse("undeclared symbol", compiled=self.unit(**change))
        self.refuse("not a compiled LOCAL object", compiled=self.unit(extra=[Symbol(NAMED, 8, 12, 1, 0, 3)]))
        untyped = self.unit()
        untyped.symbols = [s for s in untyped.symbols if s.name != NAMED]
        table = [*untyped.symbols[:4], Symbol("$d", 0, 0, 0, 0, 3), *untyped.symbols[4:]]
        untyped.symbols = table
        self.refuse("not a compiled LOCAL object", compiled=untyped)

    def test_an_object_part_carries_no_relocation(self):
        self.refuse("relocation lies outside the shared jump tables",
                    sites=[*JUMP_SITES, Relocation(".rel.rodata", ".symtab", 3, 12, 2, 1, None)])

    def test_analyze_object_passes_the_initializer(self):
        entry = {**SHARED, "size": 8, "parts": [{"offset": 0, "size": 8, "object": NAMED, "kind": "named"}]}
        spec = v3711.unit({v3711.NAME: dict(v3711.SELECTION)}, flags=["-fPIC", "-fno-data-sections"], jump_tables={".rodata": entry})
        with patch.object(g, "shared_jump_table_layout", side_effect=RuntimeError("reached")) as stub:
            with self.assertRaisesRegex(RuntimeError, "reached"):
                v3711.ObjectTests().analyze(spec)
        self.assertEqual(stub.call_args.args[-1]["address"], 0x2b450c)

    def test_a_named_part_is_no_retail_global(self):
        name = "_ZN7Vehicle13grabSceneNodeEiPPPv"
        spec = {"source": "src/x.cpp", "flags": ["-fPIC", "-fno-data-sections"], "verification_mode": r.TU_MODE,
                "tu": CAR, "symbols": {"_Z1fi": {"kind": "code", "address": "0x2c0001"}},
                "jump_tables": {".rodata": parts_with(1, object=name)}}
        with patch.object(g, "check_source"), self.assertRaisesRegex(ValueError, "name of a retail global"):
            g.validate_spec(spec)

    def test_provenance_lists_the_objects(self):
        with patch.object(g, "validate_spec", return_value=({}, {}, {})):
            rows = g.uncredited_objects(SHARED_SPEC)
            older = g.uncredited_objects(JUMP_SPEC)
        self.assertEqual([(row["address"], row["size"], row["name"], row["kind"], row["credit"]) for row in rows],
                         [("0x5bd9b8", 12, NAMED, "named", 0), ("0x5bd9c4", 8, COMPOUND, "C.N", 0)])
        self.assertEqual([(row["name"], row["kind"]) for row in older], [("CSWTCH", "generated")])


class RetailObjectPartTests(NoRelocations):
    START = 0x5bd9b0
    DATA = bytes(range(28))

    def check(self, named=NAMED, compound=COMPOUND + "6C.2098", size=12, bind=0, table=".symtab", files=("Car.cpp",),
              extra=(), entry=SHARED, drop=(), late=()):
        image = Rodata(self.START, self.DATA)
        rows = [symbol(NAMED if named is None else named, self.START + 8, size, 1, bind),
                symbol(compound, self.START + 20, 8, 1)]
        rows[0].table = table
        code = symbol("_Z1fi", 0x1001, 40, 2, 1)
        image.symbols = [symbol(f, 0, 0, 4) for f in files] + [
            symbol("$d", self.START), *(row for i, row in enumerate(rows) if i not in drop), *extra, *late]
        image.sections = [None, image.rodata]
        entry = {**entry, "sha256": sha(self.DATA)}
        with patch.object(g, "select", return_value=code), \
                patch.object(g.retail_got, "normalize_relocations", return_value=[]):
            g.validate_retail_jump_table(image, {**SHARED_SPEC, "tu": {"name": "Car.cpp", "file_symbol_index": 0}},
                                         ".rodata", entry)

    def refuse(self, message, **change):
        with self.assertRaisesRegex(ValueError, message):
            self.check(**change)

    def test_proven(self):
        self.check()

    def test_the_symbol_table_proves_each_extent(self):
        for label, change in {"another name": {"named": "_ZL1k"}, "a global": {"bind": 1}, "another size": {"size": 8},
                              "a dynamic symbol": {"table": ".dynsym"}, "another function": {"compound": "_ZZ1gvE3C.7"},
                              "one more": {"extra": [symbol("_ZL1k", 0x5bd9b0, 4, 1)]},
                              "reaching in": {"extra": [symbol("_ZL1k", 0x5bd9a8, 12, 1)]}}.items():
            with self.subTest(label):
                self.refuse("holds named symbols", **change)

    def test_every_declared_object_exists_once(self):
        self.refuse("no object at a declared part, or two", drop=(0,))
        self.refuse("no object at a declared part, or two", drop=(1,))
        self.refuse("no object at a declared part, or two", extra=[symbol(NAMED, 0x5bd9b8, 12, 1)])
        entry = {**SHARED, "parts": [PARTS[0], {"offset": 8, "size": 12, "object": "CSWTCH.3"}, PARTS[2]]}
        self.check(entry=entry, named="CSWTCH.4066")
        self.refuse("no object at a declared part, or two", entry=entry, drop=(0,))

    def test_file_group(self):
        message = "not a retail object of the unit's TU"
        self.refuse(message, files=("Car.cpp", "Bus.cpp"))
        self.refuse(message, files=())
        only_compound = {**SHARED, "parts": [PARTS[0], {"offset": 8, "size": 12, "object": "CSWTCH.3"}, PARTS[2]]}
        self.refuse(message, files=("Car.cpp", "Bus.cpp"), entry=only_compound, named="CSWTCH.4066")
        # v3.7.8 units declare only CSWTCH parts, which the byte comparison and the TU's runs place.
        older = {**SHARED, "size": 20, "parts": [PARTS[0], {"offset": 8, "size": 12, "object": "CSWTCH.3"}]}
        with patch.object(RetailObjectPartTests, "DATA", bytes(range(20))):
            self.check(files=("Bus.cpp",), entry=older, named="CSWTCH.4066", drop=(1,))


class InitializerOnlyTests(unittest.TestCase):
    """Float.cpp: the static initializer is the unit's only selection."""

    def spec(self, **change):
        spec = v3711.unit({v3711.NAME: dict(v3711.SELECTION)})
        spec["flags"] = ["-O2", "-fPIC"]
        return {**spec, **change}

    def validate(self, spec):
        with patch.object(g, "check_source"):
            return g.validate_spec(spec)

    def test_the_credited_initializer_may_stand_alone(self):
        spec = self.spec()
        self.validate(spec)
        proof = g.proof_spec(spec)
        self.assertEqual(proof["symbols"], {})
        self.validate(proof)
        self.assertEqual(proof["static_initializer"], spec["static_initializer"])  # its proofs still run
        self.assertEqual(list(spec["symbols"]), [v3711.NAME])

    def test_an_empty_unit_is_refused(self):
        message = "selected symbols must be a nonempty mapping"
        proof = g.proof_spec(self.spec())
        for label, spec in {"declared but not credited": self.spec(symbols={}), "a copy": dict(proof),
                            "a changed copy": {**proof}, "null": self.spec(symbols=None),
                            "a list": self.spec(symbols=[v3711.NAME])}.items():
            with self.subTest(label), self.assertRaisesRegex(ValueError, message):
                if isinstance(spec["symbols"], dict) or spec["symbols"] is None:
                    self.validate(spec)
                else:
                    with patch.object(g, "validate_tu_key"):
                        self.validate(spec)
        undeclared = self.spec(symbols={})
        del undeclared["static_initializer"]
        with self.assertRaisesRegex(ValueError, message):
            self.validate(undeclared)

    def test_the_entry_keeps_its_own_conditions(self):
        undeclared = self.spec()
        del undeclared["static_initializer"]
        with self.assertRaisesRegex(ValueError, "must be the declared static_initializer"):
            self.validate(undeclared)
        with self.assertRaises(ValueError):
            self.validate({k: v for k, v in self.spec(verification_mode=g.MODE).items() if k != "tu"})
        with self.assertRaisesRegex(ValueError, "not named after the TU"):
            self.validate(self.spec(tu=CAR))

    def test_only_a_credited_unit_gets_the_marker(self):
        plain = self.spec(symbols={})
        self.assertIs(g.proof_spec(plain), plain)
        self.assertNotIsInstance(g.proof_spec(plain), g.ProofSpec)

    def test_the_context_proof_treats_it_as_selected_code(self):
        from tools import got_context
        spec, body = self.spec(), v3711.RETAIL_BODY
        name = "_GLOBAL__I_C__work_src_game_world_World.cpp"

        def check(base=0x2b450c, size=28, bind=0, data=body, extra=()):
            sections = [Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0),
                        Section(1, ".text", 1, 6, base, 0, len(data), 0, 0, 4, 0)]
            linked = ElfFile("unit.elf", data, 3, 40, 0, 0x05000000, sections,
                             [Symbol(name, base + 1, size, bind << 4 | 2, 0, 1), *extra])
            symbol, row = g.linked_initializer_row(linked, spec, v3711.NAME)
            self.assertEqual(symbol.name, name)
            return got_context._selected(linked, [symbol], profile={"selected": {symbol.name: row}})
        self.assertEqual(check(), ({name}, [(0x2b450c, 0x2b4528)]))
        for label, change in {"moved": {"base": 0x2b4510}, "short": {"size": 26}, "global": {"bind": 1},
                              "other bytes": {"data": body[:-1] + b"\1"}}.items():
            with self.subTest(label), self.assertRaisesRegex(ValueError, "selected code"):
                check(**change)
        with self.assertRaises(ValueError):
            check(extra=[Symbol("_GLOBAL__I_x", 0x2b450d, 28, 2, 0, 1)])

    def test_committed_units(self):
        from tools.project import CONFIG
        alone = {name: spec for name, spec in CONFIG["units"].items()
                 if len(spec["symbols"]) == 1 and next(iter(spec["symbols"])).startswith(g.STATIC_INIT_PREFIX)}
        for name, spec in alone.items():
            with self.subTest(name):
                g.validate_spec(g.proof_spec(spec))
                self.assertEqual(spec["verification_mode"], r.TU_MODE)


class InitializerCloneCallTests(unittest.TestCase):
    """Behavior.cpp: the initializer alone calls STLport's 2-byte `_M_allocate_block` clone."""
    CLONE = "_ZN9stlp_priv12_String_baseIcE17_M_allocate_blockEj.clone.1"

    def analyze(self, verified=True, bind=0, location=0, declared=True):
        body = bytearray(BODY)
        body[location:location + 4] = bytes.fromhex("fff7feff")
        section = sec(7, ".text." + self.CLONE, size=4, offset=len(body) + 4)
        obj = initializer_object(body=bytes(body), extra_sections=[section],
                                 extra_symbols=[Symbol(self.CLONE, 1, 2, bind << 4 | 2, 0, 7)])
        obj.data += b"\x70\x47\xc0\x46"
        entry = {"retail_name": self.CLONE, "address": "0x2c8e1d", "size": 2, "padding": "c046"}
        if verified:
            entry["verified"] = {"sha256": "0" * 64, "relocations_sha256": "0" * 64}
        spec = v3711.unit({v3711.NAME: dict(v3711.SELECTION)}, **({"local_extras": {self.CLONE: entry}} if declared else {}))
        call = Relocation(".rel.text", ".symtab", 1, location, 10, 9, None)
        return v3711.ObjectTests().analyze(spec, obj, [call])

    def test_a_verified_clone(self):
        analysis = self.analyze()
        (row,) = [site for site in analysis["sites"] if site["symbol"] == self.CLONE]
        self.assertEqual((row["function"], row["kind"]), (g.STATIC_INIT_KEY, "extra"))
        self.assertEqual([(e["name"], e["address"]) for e in analysis["extras"]], [(self.CLONE, 0x2c8e1c)])

    def test_refusals(self):
        with self.assertRaisesRegex(ValueError, "static initializer call to undeclared"):
            self.analyze(verified=False)
        with self.assertRaises(ValueError):
            self.analyze(declared=False)
        with self.assertRaisesRegex(ValueError, "misaligned Thumb call"):
            self.analyze(location=1)

    def test_the_link_must_reach_the_retail_clone(self):
        analysis = self.analyze()
        analysis["sites"] = [site for site in analysis["sites"] if site["symbol"] == self.CLONE]
        spec = {"local_extras": {self.CLONE: {"address": "0x2c8e1d"}}}

        def linked(target):
            offset = target - (0x2b450c + 4)
            data = struct.pack("<HH", 0xf000 | offset >> 12 & 0x7ff, 0xf800 | offset >> 1 & 0x7ff)
            return SimpleNamespace(read_at=lambda address, size: data[:size])
        with patch.object(g, "validate_spec", return_value=({}, {}, {})), \
                patch.object(g, "local_data_of", return_value={}), patch.object(g, "jump_tables_of", return_value={}), \
                patch.object(g, "local_extras_of", return_value=spec["local_extras"]):
            g.validate_linked_sites(linked(0x2c8e1c), analysis, spec, {})
            with self.assertRaises(ValueError):
                g.validate_linked_sites(linked(0x2c8e20), analysis, spec, {})


@unittest.skipUnless(v3711.RETAIL_PATH.is_file(), "needs the pinned retail libGangster2.so (MIAMI_RETAIL_SO)")
class InitializerOnlyRetailTests(unittest.TestCase):
    """The live proofs of tu-float, whose only selection is its initializer."""

    @classmethod
    def setUpClass(cls):
        from tools.project import load_retail
        cls.retail = load_retail(v3711.RETAIL_PATH)

    def spec(self):
        name = "_GLOBAL__I_.._sources_Utils_Float.cpp"
        address, body = 0x280fb4, self.retail.read_at(0x280fb4, 28)
        return {"source": "src/game/core/Float.cpp", "flags": ["-fPIC"], "verification_mode": r.TU_MODE,
                "tu": {"name": "Float.cpp", "file_symbol_index": 93},
                "symbols": {name: {"kind": "code", "address": hex(address | 1), "binding": "local"}},
                "static_initializer": {"address": hex(address | 1), "size": 28, "sha256": sha(body)}}

    def test_every_retail_proof_still_runs(self):
        with patch.object(g, "check_source"):
            g.validate_retail(self.retail, self.spec())
            for label, change, message in (
                    ("other bytes", {"static_initializer": {"address": "0x280fb5", "size": 28, "sha256": "0" * 64}},
                     "retail LOCAL .text function at the address differs"),
                    ("another file group", {"tu": {"name": "Float.cpp", "file_symbol_index": 94}}, "file group")):
                with self.subTest(label), self.assertRaisesRegex(ValueError, message):
                    g.validate_retail(self.retail, {**self.spec(), **change})
            array, read = self.retail.section(".init_array"), type(self.retail).read_at

            def emptied(elf, address, size):
                inside = array.sh_addr <= address < array.sh_addr + array.sh_size
                return bytes(size) if inside else read(elf, address, size)
            with patch.object(type(self.retail), "read_at", emptied):
                with self.assertRaisesRegex(ValueError, "must name it exactly once"):
                    g.validate_retail(self.retail, self.spec())


if __name__ == "__main__":
    unittest.main()
