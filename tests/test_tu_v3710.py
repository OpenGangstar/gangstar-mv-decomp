"""got-tools-v3.7.10: kept_weak virtual thunks that continue their anchored function's input section,
and shared code sections whose members are all foreign COMDATs (CCustomSceneManager.cpp)."""

import json
import struct
import unittest
from unittest.mock import patch

from tools import got_generic as g
from tools import tu_rules as r
from tools.elf import ElfFile, Section, Symbol
from tools.project import Relocation
from tests.test_tu_v378 import CODE_ROWS, TD1, THUNK, SharedCodeGroupTests, code_object

SCENE = {"name": "CCustomSceneManager.cpp", "file_symbol_index": 5361}
KEY = ("CCustomSceneManager.cpp", "5361")
D0 = "_ZN23CLowResCitySceneManagerD0Ev"
N24 = "_ZTv0_n24_N23CLowResCitySceneManagerD0Ev"
BASE, PLACE = 0x2d7d24, 0x2d7d38
# The compiled section: D0 (18 bytes, two calls), Thumb nop padding, the thunk.
D0_BODY = bytes.fromhex("10b5041cfff7feff201cfff7feff201c10bd")
THUNK_BODY = bytes.fromhex("10b50368183b1b68c018fff7efff10bd")
SECTION = D0_BODY + b"\xc0\x46" + THUNK_BODY
CALLS = [Relocation(".rel", ".symtab", 1, 4, 10, 1, None), Relocation(".rel", ".symtab", 1, 10, 10, 1, None)]
REMOVED = {D0: [D0, hex(BASE | 1), 18, 2, 2, 0, False], N24: [N24, hex(PLACE | 1), 16, 2, 2, 0, False]}


def anchor(kind, tu=KEY):
    return {"tu": tu[0], "file_symbol_index": tu[1],
            "evidence": f"anchor:{kind}[$t]={tu[0]}#{tu[1]}; scope:CLowResCitySceneManager"}


TU_ROWS = {BASE: anchor(f"start@{BASE:#x}"), PLACE: anchor(f"below-0x14@{BASE:#x}")}


def thunk_object(data=SECTION, d0=(1, 18, 0x22), thunk=(0x15, 16, 0x22), name=".text." + D0, split=False,
                 grouped=True):
    group = struct.pack("<II", 1, 1) if grouped else struct.pack("<I", 1)
    offset = len(data)
    sections = [Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0), Section(1, name, 1, 6, 0, 0, len(data), 0, 0, 4, 0),
                Section(2, ".group", 17, 0, 0, offset, len(group), 0, 0, 4, 4),
                Section(3, ".text." + N24, 1, 6, 0, 0, len(data), 0, 0, 4, 0)]
    table = [Symbol("", 0, 0, 0, 0, 0), Symbol(D0, d0[0], d0[1], d0[2], 0, 1),
             Symbol(N24, thunk[0], thunk[1], thunk[2], 0, 3 if split else 1)]
    return ElfFile("unit.o", data + group, 1, 40, 0, 0x05000000, sections, table)


class AnchoredThunkTests(unittest.TestCase):
    def spec(self, symbols=None, kept=(N24,)):
        symbols = symbols or {D0: hex(BASE | 1), N24: hex(PLACE | 1)}
        return {"verification_mode": r.TU_MODE, "tu": dict(SCENE), "kept_weak": list(kept),
                "symbols": {name: {"kind": "code", "address": value} for name, value in symbols.items()}}

    def check(self, compiled=None, spec=None, rows=TU_ROWS, removed=REMOVED, sites=CALLS, name=N24):
        with patch.object(r, "read_tu_rows", return_value=rows), \
                patch.object(g, "relocations", return_value=list(sites)):
            g.check_kept_weak(spec or self.spec(), name, g.ROOT, compiled or thunk_object(), removed)

    def refuse(self, message, **arguments):
        with self.assertRaisesRegex(ValueError, "anchored at the function's own start") as caught:
            self.check(**arguments)
        self.assertRegex(str(caught.exception), message)

    def test_thunk_continuing_its_anchored_destructor(self):
        self.check()

    def test_committed_tu_rows_carry_this_evidence(self):
        with patch.object(g, "relocations", return_value=CALLS):
            g.check_kept_weak(self.spec(), N24, g.ROOT, thunk_object(), REMOVED)

    def test_the_start_anchor_rule_needs_no_object(self):
        g.check_kept_weak(self.spec(), D0)

    def test_without_the_compiled_object_a_below_anchor_is_refused(self):
        with self.assertRaisesRegex(ValueError, "anchored at the function's own start"):
            g.check_kept_weak(self.spec(), N24)

    def test_tu_table_refusals(self):
        other = ("CGameFactory.cpp", "5474")
        cases = (
            ("own start$", {PLACE: TU_ROWS[PLACE], BASE: TU_ROWS[BASE], }, {N24: hex(PLACE + 0x11)}),  # no row
            ("own start$", {**TU_ROWS, PLACE: anchor(f"below-0x14@{BASE:#x}", other)}, None),  # thunk of another TU
            ("no tu.tsv row of this TU anchored", {**TU_ROWS, BASE: anchor(f"start@{BASE:#x}", other)}, None),
            ("no tu.tsv row of this TU anchored", {**TU_ROWS, BASE: anchor(f"below-0x4@{BASE - 4:#x}")}, None),
            ("no tu.tsv row of this TU anchored", {PLACE: TU_ROWS[PLACE]}, None),
            ("not the start of its function", {**TU_ROWS, PLACE: anchor(f"below-0x4@{PLACE - 4:#x}")}, None),
            ("not the start of its function", {**TU_ROWS, PLACE: anchor(f"below-0x10@{BASE:#x}")}, None),
            ("not the start of its function",  # two owners in the evidence
             {**TU_ROWS, PLACE: {**TU_ROWS[PLACE], "evidence":
                                 f"anchor:below-0x14@{BASE:#x}[$t]={KEY[0]}#{KEY[1]},CGameFactory.cpp#5474; scope:-"}}, None),
            ("directly after its function", {**TU_ROWS, BASE + 4: anchor(f"start@{BASE + 4:#x}")}, None),
        )
        for message, rows, moved in cases:
            spec = self.spec({D0: hex(BASE | 1), N24: hex(PLACE | 1), **(moved or {})})
            with self.subTest(message=message, rows=rows):
                self.refuse(message, rows=rows, spec=spec)

    def test_only_a_virtual_thunk_of_a_selected_weak_function(self):
        plain = "_ZN23CLowResCitySceneManager3fooEv"
        self.refuse("not a virtual thunk", name=plain, spec=self.spec({D0: hex(BASE | 1), plain: hex(PLACE | 1)}))
        self.refuse("is not a retail-WEAK selection", spec=self.spec({N24: hex(PLACE | 1)}))
        self.refuse("is not a retail-WEAK selection", removed={**REMOVED, D0: [*REMOVED[D0][:3], 1, 2, 0, False]})
        # A thunk of another class, or of D1, does not belong to the anchored D0.
        for name in ("_ZTv0_n24_N19CCustomSceneManagerD0Ev", "_ZTv0_n24_N23CLowResCitySceneManagerD1Ev"):
            with self.subTest(name=name):
                self.refuse("is not a retail-WEAK selection", name=name,
                            spec=self.spec({D0: hex(BASE | 1), name: hex(PLACE | 1)}),
                            removed={D0: REMOVED[D0], name: [name, *REMOVED[N24][1:]]})

    def test_a_selected_but_different_function_is_not_its_anchor(self):
        # The thunk's own function D1 is selected and anchored elsewhere; the anchor below is D0's.
        name, d1 = N24.replace("D0Ev", "D1Ev"), D0.replace("D0Ev", "D1Ev")
        rows = {**TU_ROWS, 0x2d7cac: anchor("start@0x2d7cac")}
        self.refuse("not the start of its function", name=name, rows=rows,
                    spec=self.spec({D0: hex(BASE | 1), d1: "0x2d7cad", name: hex(PLACE | 1)}),
                    removed={d1: [d1, "0x2d7cad", 88, 2, 2, 0, False], name: [name, *REMOVED[N24][1:]]})

    def test_retail_contiguity(self):
        for size in (12, 22):  # a gap of 8 bytes; an overlap
            with self.subTest(size=size):
                self.refuse("directly after its function",
                            removed={**REMOVED, D0: [D0, hex(BASE | 1), size, 2, 2, 0, False]})

    def test_compiled_section_refusals(self):
        shared = "does not share the compiled COMDAT section"
        for message, compiled in (
                (shared, thunk_object(split=True)),
                (shared, thunk_object(name=".text." + N24)),
                (shared, thunk_object(d0=(1, 18, 0x12))),                       # D0 not WEAK
                (shared, thunk_object(thunk=(0x15, 16, 0x12))),                 # thunk not WEAK
                ("not a 16-byte Thumb", thunk_object(d0=(0, 18, 0x22))),                     # ARM-mode function
                ("not a 16-byte Thumb", thunk_object(thunk=(0x14, 16, 0x22))),                  # ARM-mode thunk
                (shared, thunk_object(d0=(1, 16, 0x22))),                       # wrong function size
                (shared, thunk_object(thunk=(0x15, 14, 0x22))),                 # wrong thunk size
                (shared, thunk_object(data=SECTION + bytes(4), thunk=(0x19, 16, 0x22))),  # wrong base
                ("not alignment padding", thunk_object(data=D0_BODY + b"\x01\x46" + THUNK_BODY))):
            with self.subTest(message=message):
                self.refuse(message, compiled=compiled)

    def test_thunk_body_refusals(self):
        def body(**words):
            values = list(struct.unpack("<8H", THUNK_BODY))
            for index, value in words.items():
                values[int(index[1:])] = value
            return thunk_object(data=D0_BODY + b"\xc0\x46" + struct.pack("<8H", *values))
        self.refuse("not the virtual thunk its name declares", compiled=body(w2=0x3B0C))  # -12, not -24
        self.refuse("not the virtual thunk its name declares", compiled=body(w7=0x4770))
        self.refuse("does not branch to", compiled=body(w6=0xFFF1))                       # D0 + 4
        self.refuse("not a Thumb BL/BLX", compiled=body(w5=0x46C0))
        self.refuse("carries a relocation",
                    sites=[*CALLS, Relocation(".rel", ".symtab", 1, 0x1E, 10, 1, None)])

    def test_emission_still_needs_a_group_and_a_justified_function(self):
        def run(compiled, kept):
            spec = self.spec(kept=kept)
            layout = ({1: (".text." + D0, BASE, len(SECTION), [])}, {})
            with patch.object(g, "relocations", return_value=CALLS), \
                    patch.object(g, "selected_layout", return_value=layout):
                return g.check_comdat_emission(compiled, spec, REMOVED)
        self.assertEqual(run(thunk_object(), [D0, N24]), {D0: ["kept_weak"], N24: ["kept_weak"]})
        with self.assertRaisesRegex(ValueError, f"{D0}: retail WEAK .* not emitted by a matched caller"):
            run(thunk_object(), [N24])  # the thunk does not justify its function
        with self.assertRaisesRegex(ValueError, "not emitted by a matched caller"):
            run(thunk_object(), [D0])   # nor does sharing a section justify an undeclared thunk
        with self.assertRaisesRegex(ValueError, "not a hand-written one"):
            run(thunk_object(grouped=False), [D0, N24])


DIGESTS = {"sha256": "0" * 64, "relocations_sha256": "0" * 64}
FOREIGN = {"verification_mode": r.TU_MODE, "tu": dict(SCENE), "flags": ["-O2"],
           "extra_definitions": sorted(CODE_ROWS), "foreign_comdats": {TD1: DIGESTS, THUNK: DIGESTS},
           "symbols": {"_ZN1A1fEv": {"kind": "code", "address": "0x101"}}}


def foreign_group_object():
    """code_object's shared D1 + thunk section as a WEAK COMDAT, and a selected caller section."""
    shared = code_object()
    group = struct.pack("<II", 1, 1)
    sections = [*shared.sections, Section(2, ".group", 17, 0, 0, 52, len(group), 0, 0, 4, 4),
                Section(3, ".text._ZN1A1fEv", 1, 6, 0, 0, 8, 0, 0, 4, 0)]
    return ElfFile("unit.o", shared.data + group, 1, 40, 0, 0x05000000, sections, list(shared.symbols))


class Linked:
    """A linked or retail image of the shared section."""

    def __init__(self, data, base=0x2ce61c):
        self.data, self.base, self.symbols = data, base, []
        self.text = Section(1, ".text", 1, 6, base, 0, len(data), 0, 0, 4, 0)

    def read_at(self, address, size):
        return self.data[address - self.base:address - self.base + size]

    def section_for_address(self, address):
        return self.text if self.base <= address < self.base + len(self.data) else None


class ForeignSharedCodeTests(unittest.TestCase):
    group = SharedCodeGroupTests.group
    SPEC = FOREIGN

    def members(self):
        return self.group(foreign_group_object())[1]["members"]

    def callers(self, extras, sites, compiled=None, rows=None):
        with patch.object(g, "selected_layout", return_value=({3: (".text._ZN1A1fEv", 0x100, 8, [])}, {})), \
                patch.object(g, "relocations", return_value=list(sites)):
            if rows is None:
                return g.check_foreign_comdats(compiled or foreign_group_object(), FOREIGN, extras)
            with patch.object(r, "read_tu_rows", return_value=rows):
                return g.check_foreign_comdats(compiled or foreign_group_object(), FOREIGN, extras)

    def test_all_foreign_group_is_placed_once(self):
        record = self.group(foreign_group_object())[1]
        self.assertEqual((record["address"], record["size"]), (0x2ce61c, 52))
        self.assertEqual([(m["name"], m["address"], m["size"]) for m in record["members"]],
                         [(TD1, 0x2ce61c, 36), (THUNK, 0x2ce640, 16)])

    def test_mixed_groups_are_refused_either_way(self):
        for name in (TD1, THUNK):
            with self.subTest(foreign=name), self.assertRaisesRegex(ValueError, "mixes foreign COMDATs"):
                self.group(foreign_group_object(), {**FOREIGN, "foreign_comdats": {name: DIGESTS}})

    def test_foreign_members_keep_every_group_check(self):
        row = CODE_ROWS[THUNK]
        for changed, message in (([THUNK, "0x2ce641", 20, *row[3:]], "size, binding and mode equal retail"),
                                 ([THUNK, "0x2ce641", 16, 1, *row[4:]], "size, binding and mode equal retail"),
                                 ([THUNK, "0x2cef09", *row[2:]], "not at one retail base")):
            with self.subTest(row=changed), self.assertRaisesRegex(ValueError, message):
                self.group(foreign_group_object(), rows={**CODE_ROWS, THUNK: changed})
        with self.assertRaisesRegex(ValueError, "defines undeclared symbols: _ZL1f"):
            self.group(code_object(extra_symbols=[Symbol("_ZL1f", 0x31, 2, 0x02, 0, 1)]))
        with self.assertRaisesRegex(ValueError, "alignment padding"):
            self.group(code_object(size=60))  # 8 untiled bytes at the end
        with self.assertRaisesRegex(ValueError, "must be a plain extra function"):
            self.group(foreign_group_object(), {**FOREIGN, "comdat_referrers": {THUNK: DIGESTS}})
        with self.assertRaisesRegex(ValueError, "must be a plain extra function"):
            self.group(foreign_group_object(), {**FOREIGN, "local_extras": {THUNK: {}}})

    def test_an_undeclared_global_member_is_refused(self):
        with self.assertRaisesRegex(ValueError, f"defines undeclared symbols: {THUNK}"):
            compiled = foreign_group_object()
            first = [s for s in compiled.symbols if s.name == TD1]
            with patch.object(g, "relocations", return_value=[]):
                g.check_shared_code_group(compiled, {**FOREIGN, "foreign_comdats": {TD1: DIGESTS}},
                                          compiled.sections[1], first, CODE_ROWS)

    def test_every_member_must_be_reached(self):
        both = [Relocation(".rel", ".symtab", 3, 0, 10, 2, None), Relocation(".rel", ".symtab", 3, 4, 10, 3, None)]
        self.assertEqual(self.callers(self.members(), both),
                         {TD1: [".text._ZN1A1fEv"], THUNK: [".text._ZN1A1fEv"]})
        for sites, name in ((both[:1], THUNK), (both[1:], TD1)):
            with self.subTest(name=name), self.assertRaisesRegex(ValueError, f"{name}: .* is not referenced by"):
                self.callers(self.members(), sites)

    def test_members_have_one_retail_owner_outside_the_unit(self):
        both = [Relocation(".rel", ".symtab", 3, 0, 10, 2, None), Relocation(".rel", ".symtab", 3, 4, 10, 3, None)]
        grid = {"tu": "CCustomBatchGridSceneNode.cpp", "file_symbol_index": "5060"}
        other = {"tu": "CGameFactory.cpp", "file_symbol_index": "5474"}
        own = {"tu": KEY[0], "file_symbol_index": KEY[1]}
        self.callers(self.members(), both, rows={0x2ce61c: grid, 0x2ce640: grid})
        for rows in ({0x2ce61c: grid, 0x2ce640: other}, {0x2ce61c: grid}):
            with self.subTest(rows=rows), self.assertRaisesRegex(ValueError, "different retail owners"):
                self.callers(self.members(), both, rows=rows)
        with self.assertRaisesRegex(ValueError, "must lie outside the unit TU"):
            self.callers(self.members(), both, rows={0x2ce61c: own, 0x2ce640: own})

    def test_every_member_is_compared_with_retail(self):
        body = bytes(range(52))
        spec = {**FOREIGN, "foreign_comdats": {
            name: {"sha256": g.digest(body[a:b]), "relocations_sha256": g.digest(b"[]")}
            for name, a, b in ((TD1, 0, 36), (THUNK, 36, 52))}}
        extras = self.members()

        def run(linked, retail, spec=spec):
            with patch.object(g, "relocations", return_value=[]):
                return g.check_foreign_comdats_linked(Linked(linked), spec, extras,
                                                      None if retail is None else Linked(retail))
        self.assertEqual(run(body, body), spec["foreign_comdats"])
        self.assertEqual(run(body, None), spec["foreign_comdats"])
        for at, name in ((0, TD1), (35, TD1), (36, THUNK), (51, THUNK)):
            changed = bytearray(body)
            changed[at] ^= 0x80
            with self.subTest(at=at):
                with self.assertRaisesRegex(ValueError, f"{name}: linked bytes differ from retail"):
                    run(body, bytes(changed))
                with self.assertRaisesRegex(ValueError, f"{name}: linked digests differ"):
                    run(bytes(changed), None)

    def test_a_selected_or_credited_member_is_refused(self):
        # A selection cannot be an extra, and its section cannot hold unselected globals.
        spec = json.loads((g.ROOT / "config/android-arm.json").read_text(encoding="utf-8"))["units"][
            "helicopter-setup-scene-node"]
        spec.update({"verification_mode": r.TU_MODE, "tu": {"name": "Helicopter.cpp", "file_symbol_index": 13840}})
        name = sorted(spec["symbols"])[0]
        with self.assertRaisesRegex(ValueError, "must be an unselected defined retail global"):
            g.validate_spec({**spec, "extra_definitions": [name], "foreign_comdats": {name: DIGESTS}})
        spec.pop("extra_definitions", None)
        with self.assertRaisesRegex(ValueError, "must be a retail-WEAK extra_definitions entry"):
            g.validate_spec({**spec, "foreign_comdats": {name: DIGESTS}})
        chosen = {**FOREIGN, "symbols": {TD1: {"kind": "code", "address": "0x2ce61d"}},
                  "extra_definitions": [THUNK], "foreign_comdats": {THUNK: DIGESTS}}
        with self.assertRaisesRegex(ValueError, "expected its own function section"):
            g.selected_layout(foreign_group_object(), chosen)


if __name__ == "__main__":
    unittest.main()
