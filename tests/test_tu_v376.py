"""got-tools-v3.7.6: merged_foreign strings (A), foreign COMDATs (B), referrers under
-fno-data-sections (C), kept_weak selections (E) and the selected_layout index fix."""

import json
import struct
import unittest
from unittest.mock import patch

from tools import got_generic as g
from tools import tu_rules as r
from tools.elf import ElfFile, Section, Symbol
from tools.project import Relocation
from tests.test_tu_rules import (EVTABLE, Image, RANGES, ROWS, SYMBOLS, VTABLE, VtableComdatTests, image_digests,
                                 sec, unit, vtable_extra, vtable_object)

D1, D0, KEY = "_ZN18EvVehicleDestroyedD1Ev", "_ZN18EvVehicleDestroyedD0Ev", "_ZN3Car4fireEv"
VEHICLE = {"name": "Vehicle.cpp", "file_symbol_index": 14083}
CAR = {"name": "Car.cpp", "file_symbol_index": 1}


def sha(data):
    return g.digest(data)


class Rodata:
    """A retail .rodata image: read_at and section_for_address."""

    def __init__(self, start, data):
        self.start, self.data = start, data
        self.rodata = Section(1, ".rodata", 1, 2, start, 0, len(data), 0, 0, 4, 0)

    def read_at(self, address, size):
        return self.data[address - self.start:address - self.start + size]

    def section_for_address(self, address):
        return self.rodata if self.start <= address < self.start + len(self.data) else None


def merged(address, data, **extra):
    return {".rodata._ZL1k": {"address": hex(address), "size": len(data), "sha256": sha(data),
                              "merged_foreign": True, **extra}}


class MergedForeignTests(unittest.TestCase):
    def setUp(self):
        # The fake images carry no dynamic relocations (retail .rodata has none either).
        patcher = patch.object(g, "relocations", return_value=[])
        patcher.start()
        self.addCleanup(patcher.stop)

    #            0x100: "own\0"  0x104: "abc\0" + pad  0x10c: "\0\0\0\0" ("")  0x110: "xabc\0..."
    IMAGE = Rodata(0x100, b"own\0" + b"abc\0" + bytes(4) + bytes(4) + b"xabc\0" + b"abc\0" + bytes(3))
    # 0x115: "abc" again, after a NUL: a boundary copy; 0x111: "abc" inside "xabc", not one.

    def check(self, address, size, own=((0x100, 0x104),), data=None):
        data = self.IMAGE.read_at(address, size) if data is None else data
        spec = {"verification_mode": r.TU_MODE, "tu": VEHICLE, "local_rodata": merged(address, data)}
        with patch.object(g, "own_rodata_ranges", return_value=list(own)):
            g.check_merged_foreign_retail(self.IMAGE, spec)

    def test_whole_strings_outside_the_own_tu(self):
        self.check(0x104, 4)   # "abc" exactly
        self.check(0x10c, 4)   # "" (all NULs) on a boundary
        self.check(0x10c, 1)   # "" as one byte

    def test_padding_to_the_boundary(self):
        image = Rodata(0x200, b"GameLoft\0" + bytes(3) + b"%f\0\0")
        for address, size in ((0x200, 9), (0x200, 12), (0x20c, 3), (0x20c, 4)):
            spec = {"verification_mode": r.TU_MODE, "tu": VEHICLE,
                    "local_rodata": merged(address, image.read_at(address, size))}
            with patch.object(g, "own_rodata_ranges", return_value=[]):
                g.check_merged_foreign_retail(image, spec)
        image.symbols = [Symbol("$d", 0x20a, 0, 0, 0, 1), Symbol("_ZL1x", 0x20b, 1, 1, 0, 1)]
        spec = {"verification_mode": r.TU_MODE, "tu": VEHICLE, "local_rodata": merged(0x200, image.read_at(0x200, 12))}
        with patch.object(g, "own_rodata_ranges", return_value=[]), \
                self.assertRaisesRegex(ValueError, "padding carries a retail symbol"):
            g.check_merged_foreign_retail(image, spec)

    def test_suffix_merged_strings(self):
        # The four shapes legacy-c reported: "" , "/", "down" and "up" as tails of longer strings.
        image = Rodata(0x300, b"IGPClient\r\n\r\n\0" + b"gameloft/games/Gangstar2/\0"
                       + b"anim_grenade_aim_down\0" + b"messed up\0" + b"own\0" + b"zz down\0")
        tails = {"": 0x300 + 13, "/": 0x30e + 24, "down": 0x328 + 17, "up": 0x33e + 7}

        def check(address, data, own=((0x348, 0x34c),), **extra):
            spec = {"verification_mode": r.TU_MODE, "tu": VEHICLE,
                    "local_rodata": merged(address, data, suffix=True, **extra)}
            with patch.object(g, "own_rodata_ranges", return_value=list(own)):
                g.check_merged_foreign_retail(image, spec)
        for text, address in tails.items():
            with self.subTest(text=text):
                self.assertEqual(image.read_at(address, len(text) + 1), text.encode() + b"\0")
                check(address, text.encode() + b"\0")
                with self.assertRaisesRegex(ValueError, "does not start on a retail string boundary"):
                    spec = {"verification_mode": r.TU_MODE, "tu": VEHICLE,
                            "local_rodata": merged(address, text.encode() + b"\0")}  # no suffix flag
                    with patch.object(g, "own_rodata_ranges", return_value=[]):
                        g.check_merged_foreign_retail(image, spec)
        for args, message in (
                ((tails["down"], b"dowm\0"), "merged_foreign retail bytes differ"),          # wrong tail
                ((tails["down"] - 1, b"_down\0", ((0x328, 0x330),)), "holding the suffix lies in the unit"),
                ((tails["up"], b"up\0", ((0x34c, 0x354),)), None),                          # "zz down": no "up"
                ((tails["down"], b"down\0", ((0x34c, 0x354),)), "also carries this string"),  # own "zz down"
                ((tails["up"] - 1, b" up\0\0"[:4],), None)):
            with self.subTest(args=args):
                if message is None:
                    check(*args)
                else:
                    with self.assertRaisesRegex(ValueError, message):
                        check(*args)
        # char-mission Lock.cpp: "mesh" (size 8 with padding) at 0x5bb594, the tail of "sky-mesh".
        sky = Rodata(0x5bb590, b"sky-mesh\0\0\0\0")
        lock = {"verification_mode": r.TU_MODE, "tu": VEHICLE,
                "local_rodata": merged(0x5bb594, b"mesh\0\0\0\0", suffix=True)}
        with patch.object(g, "own_rodata_ranges", return_value=[(0x5bb000, 0x5bb100)]):
            g.check_merged_foreign_retail(sky, lock)
        with patch.object(g, "own_rodata_ranges", return_value=[(0x5bb590, 0x5bb594)]), \
                self.assertRaisesRegex(ValueError, "holding the suffix lies in the unit"):
            g.check_merged_foreign_retail(sky, lock)  # "sky-" in the own TU: the string is the unit's
        image2 = Rodata(0x400, b"xx up\0\0\0")
        padded = {"verification_mode": r.TU_MODE, "tu": VEHICLE,
                  "local_rodata": merged(0x403, b"up\0\0\0", suffix=True)}  # pads to 0x408, as retail
        with patch.object(g, "own_rodata_ranges", return_value=[]):
            g.check_merged_foreign_retail(image2, padded)
        spec = {"verification_mode": r.TU_MODE, "tu": VEHICLE,
                "local_rodata": merged(0x403, b"up\0\0", suffix=True)}
        with patch.object(g, "own_rodata_ranges", return_value=[]), \
                self.assertRaisesRegex(ValueError, "padding to the next 4-byte boundary"):
            g.check_merged_foreign_retail(image2, spec)
        with self.assertRaisesRegex(ValueError, "merged_foreign must be true"):
            spec = json.loads((g.ROOT / "config/android-arm.json").read_text(encoding="utf-8"))["units"][
                "helicopter-setup-scene-node"]
            spec.update({"verification_mode": r.TU_MODE, "tu": {"name": "Helicopter.cpp", "file_symbol_index": 13840},
                         "local_rodata": merged(0x5c1b5c, b"ab\0", suffix=False)})
            g.validate_spec(spec)

    def test_refusals(self):
        for args, message in (
                ((0x104, 13), "not one whole NUL-terminated string"),      # "abc\0...\0x"
                ((0x105, 3), "does not start on a retail string boundary"),
                ((0x104, 8), "padding to the next 4-byte boundary"),       # 4 NULs of padding
                ((0x10c, 2), "padding to the next 4-byte boundary"),       # stops short of 0x110
                ((0x104, 4, ((0x100, 0x108),)), "lies in the unit's own TU .rodata"),
                ((0x104, 4, ((0x100, 0x104), (0x110, 0x114))), None),     # "xabc" is no boundary copy
                ((0x104, 4, ((0x100, 0x104), (0x110, 0x11b))), "also carries this string at 0x115"),
                ((0x104, 4, ((0x100, 0x104),), b"abd\0"), "merged_foreign retail bytes differ")):
            with self.subTest(args=args):
                if message is None:
                    self.check(*args)
                else:
                    with self.assertRaisesRegex(ValueError, message):
                        self.check(*args)

    def test_tu_rules_location_and_schema(self):
        own = unit(local_rodata=merged(0x1010, b"ab\0\0"))
        self.assertEqual(r.check_units({"tu-a": own}, ROWS, RANGES, SYMBOLS, set(), set(), lambda p: ""),
                         ["tu-a: merged_foreign .rodata._ZL1k lies in the unit's own TU .rodata"])
        for address in (0x1110, 0x5000):  # another TU's run, and an unowned address
            spec = unit(local_rodata=merged(address, b"ab\0\0"))
            self.assertEqual(r.check_units({"tu-a": spec}, ROWS, RANGES, SYMBOLS, set(), set(), lambda p: ""), [])
        for entry in ({"merged_foreign": 1}, {"local_objects": [[0, 4]]}):
            rodata = merged(0x1110, b"ab\0\0", **entry)
            spec = json.loads((g.ROOT / "config/android-arm.json").read_text(encoding="utf-8"))["units"]["helicopter-setup-scene-node"]
            spec.update({"verification_mode": r.TU_MODE, "tu": {"name": "Helicopter.cpp",
                         "file_symbol_index": 13840}, "local_rodata": rodata})
            with self.subTest(entry=entry), self.assertRaisesRegex(ValueError, "merged_foreign must be true"):
                g.validate_spec(spec)
        with self.assertRaisesRegex(ValueError, "merged_foreign local_rodata is allowed only in"):
            g.validate_tu_key({"verification_mode": g.MODE, "local_rodata": merged(0x1110, b"ab\0\0")})


def foreign_object(weak=True, grouped=True):
    """Selected KEY calls D1; D1 (24 bytes) and D0 (32 bytes) are WEAK COMDATs in one group."""
    members = struct.pack("<III", 1, 2, 3) if grouped else struct.pack("<I", 1)
    sections = [sec(0, ""), sec(1, ".text." + KEY, size=8), sec(2, ".text." + D1, size=24, offset=8),
                sec(3, ".text." + D0, size=32, offset=32), sec(4, ".group", 17, len(members), 64)]
    bind = 0x22 if weak else 0x12
    symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol(KEY, 1, 8, 0x12, 0, 1), Symbol(D1, 1, 24, bind, 0, 2),
               Symbol(D0, 1, 32, bind, 0, 3)]
    return ElfFile("unit.o", bytes(64) + members, 1, 40, 0, 0x05000000, sections, symbols)


def code_extra(name, address, size):
    return {"name": name, "section": ".text." + name, "address": address, "size": size, "retail_size": size,
            "compiled_size": size, "nobits": False}


class ForeignComdatTests(unittest.TestCase):
    EXTRAS = [code_extra(D1, 0x3459d4, 24), code_extra(D0, 0x346bf8, 32)]
    DIGESTS = {"sha256": "0" * 64, "relocations_sha256": "0" * 64}
    CALLS = [Relocation(".rel", ".symtab", 1, 0, 10, 2, None), Relocation(".rel", ".symtab", 2, 0, 10, 3, None)]

    def check(self, sites=None, tu=CAR, compiled=None):
        spec = {"verification_mode": r.TU_MODE, "tu": dict(tu), "symbols": {KEY: {"kind": "code", "address": "0x1"}},
                "extra_definitions": sorted([D0, D1]), "foreign_comdats": {D0: self.DIGESTS, D1: self.DIGESTS}}
        with patch.object(g, "selected_layout", return_value=({1: (".text." + KEY, 0, 8, [])}, {})), \
                patch.object(g, "relocations", return_value=self.CALLS if sites is None else sites):
            return g.check_foreign_comdats(compiled or foreign_object(), spec, self.EXTRAS)

    def test_reached_from_a_selected_function_directly_or_through_another(self):
        self.assertEqual(self.check(), {D1: [".text." + KEY], D0: [".text." + D1]})

    def test_refusals(self):
        with self.assertRaisesRegex(ValueError, f"{D0}: a foreign COMDAT is not referenced by a selected function"):
            self.check(sites=self.CALLS[:1])
        with self.assertRaisesRegex(ValueError, "not referenced by a selected function"):
            self.check(sites=self.CALLS[1:])  # D1 -> D0 only: nothing selected reaches either
        with self.assertRaisesRegex(ValueError, "must lie outside the unit TU .it lies in the unit TU"):
            self.check(tu=VEHICLE)  # the retail copies are Vehicle.cpp's own: plain extras
        for compiled in (foreign_object(weak=False), foreign_object(grouped=False)):
            with self.assertRaisesRegex(ValueError, "compiled WEAK in a section group"):
                self.check(compiled=compiled)

    def test_reached_from_a_comdat_referrer(self):
        # CFlyingHud: D1 is reached only from a declared referrer vtable (section 3 here plays it).
        spec_sites = [Relocation(".rel", ".symtab", 3, 0, 2, 2, None)]
        extras = [code_extra(D1, 0x3459d4, 24), {**code_extra(D0, 0x346bf8, 32), "name": "_ZTV1H"}]
        spec = {"verification_mode": r.TU_MODE, "tu": dict(CAR), "symbols": {KEY: {"kind": "code", "address": "0x1"}},
                "extra_definitions": [D1, "_ZTV1H"], "foreign_comdats": {D1: self.DIGESTS},
                "comdat_referrers": {"_ZTV1H": self.DIGESTS}}
        with patch.object(g, "selected_layout", return_value=({1: (".text." + KEY, 0, 8, [])}, {})), \
                patch.object(g, "relocations", return_value=spec_sites):
            self.assertEqual(g.check_foreign_comdats(foreign_object(), spec, extras), {D1: [".text." + D0]})
            with self.assertRaisesRegex(ValueError, "not referenced by a selected function or COMDAT referrer"):
                g.check_foreign_comdats(foreign_object(), {**spec, "comdat_referrers": {}}, extras)

    def test_unreferenced_weak_vtable_seeds_its_destructors(self):
        # CFlyingHud's _ZTV4IHud: nothing references the vtable (D0's section plays it here, as a
        # data object); it points at D1, which is then reached through it.
        sites = [Relocation(".rel", ".symtab", 3, 0, 2, 2, None)]
        with patch.object(g, "extra_is_object", side_effect=lambda extra, compiled: extra["name"] == D0):
            self.assertEqual(self.check(sites=sites), {D0: [], D1: [".text." + D0]})
        with self.assertRaisesRegex(ValueError, f"{D0}: a foreign COMDAT is not referenced"):
            self.check(sites=sites)  # without the data-object exemption code entries need a reference

    def test_tu_rules_refuse_an_own_tu_copy_and_ignore_exceptions(self):
        spec = unit(extra_definitions=["_ZTV1A"], foreign_comdats={"_ZTV1A": {}})
        for exceptions in (set(), {("tu-a", "_ZTV1A")}):
            self.assertEqual(r.check_units({"tu-a": spec}, ROWS, RANGES, SYMBOLS, set(), exceptions, lambda p: ""),
                             ["tu-a: foreign COMDAT _ZTV1A must lie outside the unit TU (it lies in the unit TU)"])
        moved = {**SYMBOLS, "_ZTV1A": [(".data.rel.ro", 0x4000, 16, 1)], "_ZN1BC1Ev": [(".text", 0x201, 8, 2)],
                 "lib": [(".text", 0x901, 8, 2)]}
        spec = unit(extra_definitions=["_ZN1BC1Ev", "_ZTV1A", "lib"],
                    foreign_comdats={"_ZN1BC1Ev": {}, "_ZTV1A": {}, "lib": {}})
        self.assertEqual(r.check_units({"tu-a": spec}, ROWS, RANGES, moved, set(), set(), lambda p: ""), [])

    def test_linked_bytes_and_relocations_equal_retail(self):
        good = Image(0x642408, [0, 0, 0x28f405, 0x28f425], relative=[2, 3])
        entry = image_digests(good, 16)
        extra = vtable_extra("_ZTV10b2ShapeDef", address=0x642408, size=16)
        spec = {"foreign_comdats": {"_ZTV10b2ShapeDef": entry}}
        sites = {id(good): good.sites}

        def run(linked, retail, recorded=entry):
            sites.update({id(linked): linked.sites, id(retail): retail.sites} if retail else {id(linked): linked.sites})
            with patch.object(g, "relocations", side_effect=lambda elf: sites[id(elf)]):
                return g.check_foreign_comdats_linked(linked, {**spec, "foreign_comdats": {
                    "_ZTV10b2ShapeDef": recorded}}, [extra], retail)
        self.assertEqual(run(good, good), {"_ZTV10b2ShapeDef": entry})
        self.assertEqual(run(good, None), {"_ZTV10b2ShapeDef": entry})  # replay: recorded digests
        with self.assertRaisesRegex(ValueError, r"linked bytes differ from retail: \+0xc"):
            run(good, Image(0x642408, [0, 0, 0x28f405, 0x28f445], relative=[2, 3]))
        with self.assertRaisesRegex(ValueError, r"linked bytes differ from retail: \+0xc"):
            run(good, Image(0x642408, [0, 0, 0x28f405, 0x28f425], relative=[2]))
        with self.assertRaisesRegex(ValueError, "linked digests differ from the recorded"):
            run(good, None, image_digests(Image(0x642408, [0, 0, 1, 2], relative=[2, 3]), 16))


class NoDataSectionsReferrerTests(unittest.TestCase):
    SPEC = VtableComdatTests.SPEC

    def test_plain_relro_only_under_the_flag(self):
        flagged = {**self.SPEC, "flags": ["-fno-data-sections"]}
        for section in (".data.rel.ro", ".data.rel.ro.local"):
            g.check_referrer_static(flagged, vtable_extra(VTABLE, section=section))
            with self.subTest(section=section), self.assertRaisesRegex(ValueError, "default section name"):
                g.check_referrer_static({**self.SPEC, "flags": []}, vtable_extra(VTABLE, section=section))
        with self.assertRaisesRegex(ValueError, "default section name"):
            g.check_referrer_static(flagged, vtable_extra(VTABLE, section=".data.rel.ro.vtables"))

    def test_plain_relro_extra_needs_a_referrer_declaration(self):
        # char-mission: the key-function vtable _ZTV7Mission (16 B, D1 and D0) in plain .data.rel.ro.
        relro = Section(5, ".data.rel.ro", 1, 3, 0, 0, 16, 0, 0, 4, 0)
        flagged = {"flags": ["-fno-data-sections"], "comdat_referrers": {"_ZTV7Mission": {}}}
        g.check_plain_relro_extra(flagged, "_ZTV7Mission", relro)
        with self.assertRaisesRegex(ValueError, "must be declared in comdat_referrers"):
            g.check_plain_relro_extra({"flags": ["-fno-data-sections"]}, "_ZTV7Mission", relro)
        with self.assertRaisesRegex(ValueError, "may not use"):
            g.check_plain_relro_extra({**flagged, "flags": []}, "_ZTV7Mission", relro)
        g.check_referrer_static({**self.SPEC, "flags": ["-fno-data-sections"]},
                                vtable_extra(VTABLE, section=".data.rel.ro.local"))

    def test_digest_message_prints_the_exact_value(self):
        good = Image(0x642408, [0, 0, 0x28f405, 0x28f425], relative=[2, 3])
        entry = image_digests(good, 16)
        with patch.object(g, "relocations", return_value=good.sites), \
                self.assertRaisesRegex(ValueError, r"over \[0x642408, 0x642418\), 16 bytes; copy this exact value") as caught:
            g.compare_with_retail("_ZTV1X", good, None, 0x642408, 16, {"sha256": "0" * 64, "relocations_sha256": "0" * 64})
        self.assertIn(json.dumps(entry, sort_keys=True), str(caught.exception))

    def test_two_byte_comdat_function_is_digested_over_two_bytes(self):
        # IReferenceCounted::onDelete-style `bx lr` (2 bytes): no rounding to 4.
        code = Rodata(0x2a0000, b"\x70\x47\x00\xbf")
        code.symbols = []
        expected = {"sha256": sha(b"\x70\x47"), "relocations_sha256": sha(b"[]")}
        with patch.object(g, "relocations", return_value=[]):
            self.assertEqual(g.compare_with_retail("_ZN1X8onDeleteEv", code, code, 0x2a0000, 2, expected), expected)
            rounded = {"sha256": sha(b"\x70\x47\x00\xbf"), "relocations_sha256": sha(b"[]")}
            with self.assertRaisesRegex(ValueError, "2 bytes; copy this exact value"):
                g.compare_with_retail("_ZN1X8onDeleteEv", code, code, 0x2a0000, 2, rounded)

    def test_symbol_range_is_compared_word_for_word(self):
        cases = VtableComdatTests()
        good = Image(0x64fe30, [0x3459c5, 7], relative=[0])
        self.assertIn(VTABLE, cases.linked_proof(good, good))
        with self.assertRaisesRegex(ValueError, r"differs from retail: \+0x4"):
            cases.linked_proof(good, Image(0x64fe30, [0x3459c5, 8], relative=[0]))
        with self.assertRaisesRegex(ValueError, r"differs from retail: \+0x0"):
            cases.linked_proof(good, Image(0x64fe30, [0x3459c5, 7]))


class KeptWeakTests(unittest.TestCase):
    MENU = {"name": "MenuManager.cpp", "file_symbol_index": 14740}
    READ = "_ZN7Structs9CarRental4ReadER10DataStream"

    def spec(self, name=READ, address="0x3560d9", tu=None):
        return {"verification_mode": r.TU_MODE, "tu": dict(tu or self.MENU),
                "symbols": {name: {"kind": "code", "address": address}}, "kept_weak": [name]}

    def test_anchor_at_the_function_start_of_this_tu(self):
        g.check_kept_weak(self.spec(), self.READ)
        with self.assertRaisesRegex(ValueError, "kept_weak needs a tu.tsv row of this TU"):
            g.check_kept_weak(self.spec(tu=VEHICLE), self.READ)
        below = {"name": "CCustomBatchGridSceneNode.cpp", "file_symbol_index": 5060}
        name = "_ZTv0_n24_N25CCustomBatchGridSceneNodeD0Ev"
        with self.assertRaisesRegex(ValueError, "anchored at the function's own start"):
            g.check_kept_weak(self.spec(name, "0x2d5221", below), name)

    def test_only_retail_weak_selections(self):
        spec = json.loads((g.ROOT / "config/android-arm.json").read_text(encoding="utf-8"))["units"][
            "helicopter-setup-scene-node"]
        spec.update({"verification_mode": r.TU_MODE, "tu": {"name": "Helicopter.cpp", "file_symbol_index": 13840},
                     "kept_weak": list(spec["symbols"])})  # a GLOBAL (not WEAK) function
        with self.assertRaisesRegex(ValueError, "kept_weak lists only retail-WEAK selections"):
            g.validate_spec(spec)

    def test_anchor_must_be_the_first_evidence_item(self):
        rows = {0x3560d8: {"tu": "MenuManager.cpp", "file_symbol_index": "14740",
                           "evidence": "scope:Structs; anchor:start@0x3560d8[$t]=MenuManager.cpp#14740"}}
        with patch.object(r, "read_tu_rows", return_value=rows), \
                self.assertRaisesRegex(ValueError, "anchored at the function's own start"):
            g.check_kept_weak(self.spec(), self.READ)

    def test_only_when_no_matched_caller_covers_it(self):
        compiled = vtable_object()
        removed = {"_ZN1A1gEv": ["_ZN1A1gEv", "0x111", 8, 2]}
        spec = {"verification_mode": r.TU_MODE, "tu": {"name": "A.cpp", "file_symbol_index": 5},
                "symbols": {"_ZN1A1gEv": {"kind": "code", "address": "0x111"}}}
        layout = ({1: (".text.f", 0, 2, []), 3: (".text.g", 0x110, 8, [])}, {})
        compiled = ElfFile("unit.o", vtable_object().data, 1, 40, 0, 0x05000000, vtable_object().sections,
                           [Symbol("", 0, 0, 0, 0, 0), Symbol("_ZN1A1fEv", 1, 2, 0x12, 0, 1),
                            Symbol("_ZN1A1gEv", 1, 8, 0x22, 0, 3)])
        call = Relocation(".rel", ".symtab", 1, 0, 10, 2, None)

        def run(sites, kept):
            with patch.object(g, "selected_layout", return_value=layout), \
                    patch.object(g, "relocations", return_value=sites), \
                    patch.object(g, "check_kept_weak") as anchor:
                result = g.check_comdat_emission(compiled, {**spec, **({"kept_weak": ["_ZN1A1gEv"]} if kept else {})},
                                                 removed)
                return result, anchor.called
        self.assertEqual(run([call], False), ({"_ZN1A1gEv": [compiled.sections[1].name]}, False))  # index fix
        self.assertEqual(run([], True), ({"_ZN1A1gEv": ["kept_weak"]}, True))
        with self.assertRaisesRegex(ValueError, "kept_weak is not needed"):
            run([call], True)
        with self.assertRaisesRegex(ValueError, "not emitted by a matched caller"):
            run([], False)


class LocalCloneTests(unittest.TestCase):
    """F: a local extra standing in for a LOCAL .clone.N inside the unit TU, untracked by tu.tsv."""
    CLONE = "_ZN9stlp_priv12_String_baseIcSaIcEE17_M_allocate_blockEj.clone.5"
    ROWS = {0x32d42c: {"tu": "SpawnPoint.cpp", "file_symbol_index": "13113"},
            0x32d560: {"tu": "SpawnPoint.cpp", "file_symbol_index": "13113"},
            0x32d600: {"tu": "Other.cpp", "file_symbol_index": "9"}}
    CLONES = {CLONE: [(0x32d559, 2, 13113)], "_Zfar.clone.1": [(0x32d5a1, 2, 13113)],
              "_Zother.clone.2": [(0x32d55d, 2, 77)]}

    def run_rules(self, retail_name, address, clones=CLONES, rows=ROWS):
        spec = {"source": "src/game/SpawnPoint.cpp", "verification_mode": r.TU_MODE,
                "tu": {"name": "SpawnPoint.cpp", "file_symbol_index": 13113}, "symbols": {},
                "local_extras": {"_Z26stringAllocateDefaultBlockPv": {"retail_name": retail_name,
                                                                        "address": address, "size": 2}}}
        return r.check_units({"tu-spawn-point": spec}, rows, [], {}, set(), set(), lambda p: "",
                             frozenset(), clones)

    def test_accepted_inside_the_tu(self):
        self.assertEqual(self.run_rules(self.CLONE, "0x32d558"), [])

    def test_refusals(self):
        for args, message in (
                ((self.CLONE, "0x32d55c"), "is not one LOCAL FUNC .clone.N symbol at 0x32d55c"),
                (("_Zother.clone.2", "0x32d55c"), "is not in the .symtab file group of the unit TU"),
                (("_Zfar.clone.1", "0x32d5a0"), "a tu.tsv neighbour of 0x32d5a0 is not a function of the unit TU"),
                ((self.CLONE, "0x32d558", {}), "is not one LOCAL FUNC"),
                ((self.CLONE, "0x32d558", self.CLONES, {0x32d560: self.ROWS[0x32d560]}), "neighbour")):
            with self.subTest(args=args):
                errors = self.run_rules(*args)
                self.assertEqual(len(errors), 1)
                self.assertIn("is not a game function in config/tu.tsv", errors[0])
                self.assertIn(message, errors[0])

    def test_reader_keeps_only_local_clone_functions(self):
        import tempfile
        from pathlib import Path
        header = "index\tname\tsection\tvalue\tsize\ttype\tbinding\tisa\tpreceding_local_file\n"
        rows = ["1\ta.clone.5\t.text\t0x11\t2\t2\t0\tthumb\t7", "2\tb.clone.5\t.text\t0x21\t2\t2\t1\tthumb\t7",
                "3\tc\t.text\t0x31\t2\t2\t0\tthumb\t7", "4\td.clone.x\t.text\t0x41\t2\t2\t0\tthumb\t7",
                "5\te.clone.1\t.rodata\t0x51\t2\t1\t0\t\t7"]
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / "symbols.tsv"
            path.write_text(header + "\n".join(rows) + "\n", encoding="utf-8")
            self.assertEqual(r.read_local_clones(path), {"a.clone.5": [(0x11, 2, 7)]})


class SuggestLocalExtraCallTests(unittest.TestCase):
    """suggest must not look a called local extra up as a retail global (KeyError before v3.7.6)."""

    def test_selected_call_to_a_local_extra(self):
        stand_in = "_Z26stringAllocateDefaultBlockPv"
        sections = [sec(0, ""), sec(1, ".text._ZN1A1fEv", size=8), sec(2, ".text." + stand_in, size=2, offset=8)]
        symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol("_ZN1A1fEv", 1, 8, 0x12, 0, 1),
                   Symbol(stand_in, 1, 2, 0x12, 0, 2)]
        compiled = ElfFile("unit.o", bytes(16), 1, 40, 0, 0x05000000, sections, symbols)
        spec = {"symbols": {"_ZN1A1fEv": {"kind": "code", "address": "0x32d501"}},
                "local_extras": {stand_in: {"retail_name": LocalCloneTests.CLONE, "address": "0x32d558", "size": 2}}}

        class Retail:
            symbols = []

            def read_at(self, address, size):
                return struct.pack("<HH", 0xF000, 0xF800)[:size]
        call = Relocation(".rel", ".symtab", 1, 0, 10, 2, None)
        with patch.object(g, "load_base", return_value={"plt_imports": [], "global_references": []}), \
                patch.object(g, "references_by_slot", return_value={}), \
                patch.object(g, "retail_definition_rows", return_value={}), \
                patch.object(g, "plt_by_name", return_value={}), \
                patch.object(g, "selected_layout", return_value=({1: (".text._ZN1A1fEv", 0x32d500, 8, [])}, {})), \
                patch.object(g, "relocations", return_value=[call]), \
                patch.object(g, "suggest_static_initializer", return_value=None), \
                patch.object(g, "merged_string_report", return_value=[]):
            unit = g.suggest(spec, compiled, Retail())
        self.assertNotIn("external_functions", unit)
        self.assertEqual(list(unit["local_extras"]), [stand_in])

class SuffixTextTests(unittest.TestCase):
    """got-tools-v3.7.7.1: a suffix's walked-back retail span must be one text string."""

    def run_check(self, image, address, data, suffix=True, relocs=()):
        spec = {"verification_mode": r.TU_MODE, "tu": VEHICLE,
                "local_rodata": merged(address, data, **({"suffix": True} if suffix else {}))}
        with patch.object(g, "own_rodata_ranges", return_value=[]), \
                patch.object(g, "relocations", return_value=list(relocs)):
            g.check_merged_foreign_retail(image, spec)

    def test_crlf_terminated_predecessor_is_text(self):
        # emptyText at 0x5fb19c: "" as the tail of "...GPClient\r\n\r\n".
        image = Rodata(0x5fb190, b"GPClient\r\n\r\n\0\0\0\0")
        self.run_check(image, 0x5fb19c, b"\0\0\0\0")
        self.run_check(Rodata(0x500, b"a\tb\r\n%f\0"), 0x505, b"%f\0")

    def test_walk_back_stops_after_a_sized_object(self):
        # IGPUpdater: 4-byte "\r\n\r\n" arrays (no NUL) end where "GET ...\r\n\r\n" begins.
        image = Rodata(0x900, b"\r\n\r\n" + b"GET\r\n\r\n\0\0\0\0")
        image.sections = [None, image.rodata]
        array = Symbol("_ZZN1A1fEvE4C.34", 0x900, 4, 1, 0, 1)
        image.symbols = [array]
        self.run_check(image, 0x90b, b"\0")
        array.st_size, array.st_value = 0, 0x902  # unsized, mid-run: a symbol inside the walked span
        with self.assertRaisesRegex(ValueError, "retail symbol lies inside"):
            self.run_check(image, 0x90b, b"\0")

    def test_utf8_predecessor_is_text(self):
        korean = "\ud55c\uad6d up".encode()
        image = Rodata(0x600, korean + b"\0")
        self.run_check(image, 0x600 + len(korean) - 2, b"up\0")

    def test_jump_table_predecessor_refused(self):
        # SoundManager "%f" at 0x5bab30: jump-table words (..d1 ff a2 02 d1 ff) precede it.
        image = Rodata(0x5bab24, bytes.fromhex("b802d1ff5a02d1ffa202d1ff") + b"%f\0\0")
        with self.assertRaisesRegex(ValueError, "is not one text string"):
            self.run_check(image, 0x5bab30, b"%f\0\0")
        # Words that are all printable still fail on a symbol or a relocation inside the span.
        image = Rodata(0x700, b"ABCDxx%f\0\0")
        image.symbols = [Symbol("$d", 0x704, 0, 0, 0, 1)]
        with self.assertRaisesRegex(ValueError, "retail symbol lies inside"):
            self.run_check(image, 0x706, b"%f\0")
        image.symbols = []
        with self.assertRaisesRegex(ValueError, "relocation lies inside"):
            self.run_check(image, 0x706, b"%f\0", relocs=[Relocation(".rel.dyn", ".dynsym", 0, 0x700, 23, 0, None)])
        self.run_check(image, 0x706, b"%f\0")

    def test_string_after_a_sized_retail_object(self):
        image = Rodata(0x800, bytes.fromhex("b802d1ff5a02d1ff") + b"%f\0\0")
        image.sections = [None, image.rodata]
        with self.assertRaisesRegex(ValueError, "does not start on a retail string boundary"):
            self.run_check(image, 0x808, b"%f\0\0", suffix=False)
        table = Symbol("_ZL5table", 0x800, 8, 1, 0, 1)
        table.table = ".symtab"
        image.symbols = [table]
        self.run_check(image, 0x808, b"%f\0\0", suffix=False)
        table.st_size = 4  # ends before the string
        with self.assertRaisesRegex(ValueError, "does not start on a retail string boundary"):
            self.run_check(image, 0x808, b"%f\0\0", suffix=False)


if __name__ == "__main__":
    unittest.main()
