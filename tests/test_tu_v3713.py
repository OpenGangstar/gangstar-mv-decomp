"""got-tools-v3.7.13: strings that GNU ld merged into the tail of a longer one, in another TU's pool
(`suffix_alignment` on a merged_foreign suffix) or in the unit's own pool (`tail_merged`)."""

import json
from types import SimpleNamespace
import unittest
from unittest.mock import patch

from tools import got_generic as g
from tools import tu_rules as r
from tools.elf import Section, Symbol
from tools.project import Relocation
from tests.test_tu_v376 import CAR, Rodata, merged, sha

POOL = ".rodata.str1.4"


def pack(*texts):
    """Strings as GCC lays them out: each at the next 4-byte boundary, the end padded."""
    data = b""
    for text in texts:
        data += text + b"\0"
        data += bytes(-len(data) % 4)
    return data


def symbol(name, value, size=0, kind=0, bind=0):
    result = Symbol(name, value, size, bind << 4 | kind, 0, 1)
    result.table = ".symtab"
    return result


class NoRelocations(unittest.TestCase):
    def setUp(self):
        patcher = patch.object(g, "relocations", return_value=[])
        self.relocations = patcher.start()
        self.addCleanup(patcher.stop)


class ForeignSuffixTests(NoRelocations):
    """StringManager::GetLanguagePackId: "es" is the tail of Application.cpp's "perfFarHighRes" and
    the unit's own pool holds "tunes"."""

    FOREIGN = pack(b"perfFarHighRes")   # 0x1000, "es" at 0x100c
    OWN = 0x1010

    def check(self, own, foreign=FOREIGN, start=0x100c, text=b"es\0\0", symbols=(), owned=True, **extra):
        image = Rodata(0x1000, foreign + own)
        image.symbols, image.sections = list(symbols), [None, image.rodata]
        extra = {"suffix": True, "suffix_alignment": 4, **extra}
        entry = {k: v for k, v in merged(start, text, **extra)[".rodata._ZL1k"].items() if v is not None}
        spec = {"verification_mode": r.TU_MODE, "tu": CAR, "local_rodata": {".rodata._ZL1k": entry}}
        runs = [(0x1000 + len(foreign), 0x1000 + len(foreign) + len(own))] if owned else []
        with patch.object(g, "own_rodata_ranges", return_value=runs):
            g.check_merged_foreign_retail(image, spec)

    def refuse(self, message, *args, **kwargs):
        with self.assertRaisesRegex(ValueError, message):
            self.check(*args, **kwargs)

    def test_own_tail_off_the_alignment(self):
        self.check(pack(b"chx", b"tunes", b"chr"))

    def test_own_aligned_tail_that_ld_sorts_later(self):
        # Script.cpp: "Target" is in "MRTColorTarget" ('r'), not the own "FollowTargetTarget" ('t').
        self.check(pack(b"FollowTargetTarget"), pack(b"MRTColorTarget"), 0x1008, b"Target\0\0")

    def test_without_suffix_alignment_the_old_rule_holds(self):
        self.refuse("also carries this string at 0x1017", pack(b"chx", b"tunes"), suffix_alignment=None)

    def test_own_aligned_tail_that_ld_sorts_first(self):
        self.refuse("ld would merge the string into another string", pack(b"aaBBes"))

    def test_third_tu_tail_that_ld_sorts_first(self):
        self.refuse("ld would merge the string into another string", pack(b"aaBBes"), owned=False)

    def test_equal_containers_are_ambiguous(self):
        self.refuse("ld would merge the string into another string", pack(b"perfFarHighRes"), owned=False)

    def test_whole_own_copy(self):
        self.refuse("also carries this string at 0x1010", pack(b"es"))
        self.refuse("also carries this string at 0x1011", b"\0es\0")

    def test_whole_own_copy_after_an_object_or_non_text(self):
        table = symbol("_ZL5table", 0x1010, 5, 1)
        self.refuse("also carries this string at 0x1015", b"\x01\x02\x03\x04\x05es\0", symbols=[table])
        self.refuse("is not one text string", b"\x01\x02\x03\x04\x05es\0")
        self.refuse("retail symbol lies inside", b"xxxxxes\0", symbols=[symbol("$d", 0x1013)])

    def test_container_starting_before_the_own_run(self):
        image = Rodata(0x1000, self.FOREIGN + pack(b"tunes"))
        spec = {"verification_mode": r.TU_MODE, "tu": CAR,
                "local_rodata": merged(0x100c, b"es\0\0", suffix=True, suffix_alignment=4)}
        with patch.object(g, "own_rodata_ranges", return_value=[(0x1012, 0x1018)]), \
                self.assertRaisesRegex(ValueError, "also carries this string at 0x1013"):
            g.check_merged_foreign_retail(image, spec)

    def test_retail_tail_off_the_alignment(self):
        # The container starts unaligned, so ld could not have put a 4-aligned string in it.
        self.refuse("starts unaligned at 0x1001", b"", b"\0erfFarHigRes\0\0\0", 0x100c, b"s\0\0\0")

    def test_whole_string_is_no_suffix(self):
        self.refuse("is not the 4-aligned tail", b"", pack(b"abc", b"es"), 0x1004, b"es\0\0")

    def test_unaligned_possible_container(self):
        table = symbol("_ZL5table", 0x1010, 2, 1)
        self.refuse("starts unaligned at 0x1012", b"\x01\x02zzes\0\0", symbols=[table], owned=False)

    def test_empty_string(self):
        self.refuse("not a 4-aligned nonempty tail", b"", pack(b"abcd"), 0x1004, b"\0\0\0\0")

    def test_existing_checks_still_apply(self):
        self.refuse("merged_foreign retail bytes differ", b"", text=b"ez\0\0")
        image = Rodata(0x1000, self.FOREIGN)
        spec = {"verification_mode": r.TU_MODE, "tu": CAR,
                "local_rodata": merged(0x100c, b"es\0\0", suffix=True, suffix_alignment=4)}
        with patch.object(g, "own_rodata_ranges", return_value=[(0x1000, 0x1010)]), \
                self.assertRaisesRegex(ValueError, "holding the suffix lies in the unit"):
            g.check_merged_foreign_retail(image, spec)


class SchemaTests(unittest.TestCase):
    def check(self, section, entry, mode=r.TU_MODE):
        g.validate_string_merge_keys({"verification_mode": mode}, section, entry, int(entry["address"], 16))

    def test_suffix_alignment(self):
        good = merged(0x100c, b"es\0\0", suffix=True, suffix_alignment=4)[".rodata._ZL1k"]
        self.check(".rodata._ZL1k", good)
        for change in ({"suffix_alignment": 1}, {"suffix_alignment": True}, {"suffix_alignment": 4.0},
                       {"address": "0x100e"}, {"suffix": False}):
            with self.subTest(change=change), self.assertRaisesRegex(ValueError, "suffix_alignment must be 4"):
                self.check(".rodata._ZL1k", {**good, **change})
        with self.assertRaisesRegex(ValueError, "suffix_alignment must be 4"):
            self.check(".rodata._ZL1k", {k: v for k, v in good.items() if k != "suffix"})
        with self.assertRaisesRegex(ValueError, "suffix_alignment must be 4"):
            self.check(".rodata._ZL1k", good, g.MODE)

    def test_tail_merged(self):
        good = {"address": "0x2000", "size": 20, "sha256": "0" * 64, "tail_merged": [[0, 8]]}
        self.check(POOL, good)
        for change in ({"tail_merged": []}, {"tail_merged": [[0, 0]]}, {"tail_merged": [[2, 8]]},
                       {"tail_merged": [[0, 6]]}, {"tail_merged": [[0, 8, 4]]}, {"tail_merged": [[-4, 8]]},
                       {"tail_merged": [[8, 0], [4, 0]]}, {"tail_merged": [[0, 8], [0, 8]]},
                       {"tail_merged": {"0": 8}}, {"tail_merged": [[False, 8]]}, {"address": "0x2002"},
                       {"merged_foreign": True}, {"local_objects": [[0, 4]]}):
            with self.subTest(change=change), self.assertRaisesRegex(ValueError, "tail_merged is a sorted"):
                self.check(POOL, {**good, **change})
        for section, mode in ((".rodata.str1.1", r.TU_MODE), (".rodata._ZL1k", r.TU_MODE), (POOL, g.MODE)):
            with self.subTest(section=section, mode=mode), self.assertRaisesRegex(ValueError, "tail_merged is a"):
                self.check(section, good, mode)

    def test_validate_spec_applies_the_schema(self):
        spec = json.loads((g.ROOT / "config/android-arm.json").read_text(encoding="utf-8"))["units"]["tu-script"]
        entry = {**spec["local_rodata"][POOL], "tail_merged": [[1, 0]]}
        spec["local_rodata"] = {POOL: entry}
        with self.assertRaisesRegex(ValueError, "tail_merged is a sorted"):
            g.validate_spec(spec)


class ModelTests(unittest.TestCase):
    def test_script_pool(self):
        raw = pack(b"GuardZone", b"Vehicle", b"FollowTargetVehicle", b"Teleport")
        rows, linked, image = g.tail_merge_model(raw, POOL)
        self.assertEqual(rows, [[12, 20]])
        self.assertEqual(linked, {0: 0, 12: 24, 20: 12, 40: 32})
        self.assertEqual(image, pack(b"GuardZone", b"FollowTargetVehicle", b"Teleport")[:len(image)])
        self.assertEqual(image[24:32], b"Vehicle\0")

    def test_no_merge_off_the_alignment(self):
        raw = pack(b"es", b"tunes", b"Tutorial", b"widgetTutorial")
        rows, linked, image = g.tail_merge_model(raw, POOL)
        self.assertEqual((rows, linked), ([], {o: o for o in linked}))
        self.assertEqual(image, raw[:len(image)])

    def test_chain_ends_at_the_surviving_string(self):
        rows, linked, _ = g.tail_merge_model(pack(b"bcd", b"xxxxbcd", b"yyyyxxxxbcd"), POOL)
        self.assertEqual(rows, [[0, 12], [4, 12]])
        self.assertEqual(linked, {12: 0, 0: 8, 4: 4})

    def test_refusals(self):
        for raw, message in ((pack(b"bcd", b"xxxxbcd", b"yyyybcd"), "several possible containers"),
                             (pack(b"abc", b"abc"), "repeats the string"),
                             (pack(b"abc", b"", b"def"), "empty or unterminated"),
                             (pack(b"abcd")[:4], "empty or unterminated"),
                             (b"ab\0xcde\0", "padding at 0x3 is not zero")):
            with self.subTest(raw=raw), self.assertRaisesRegex(ValueError, message):
                g.tail_merge_model(raw, POOL)


class ObjectTests(unittest.TestCase):
    RAW = pack(b"Vehicle", b"FollowTargetVehicle", b"Teleport")
    IMAGE = pack(b"FollowTargetVehicle", b"Teleport")
    ENTRY = {"address": "0x2000", "size": len(IMAGE), "sha256": sha(IMAGE), "tail_merged": [[0, 8]]}

    def prove(self, raw=RAW, flags=0x32, align=4, entsize=1, **change):
        section = Section(1, POOL, 1, flags, 0, 0, len(raw), 0, 0, align, entsize)
        return g.tail_merged_pool(SimpleNamespace(data=raw), section, POOL, {**self.ENTRY, **change})

    def test_proven_pool(self):
        self.assertEqual(self.prove(), {0: 12, 8: 0, 28: 20})

    def test_refusals(self):
        for kwargs, message in (({"flags": 0x2}, "must be a mergeable"), ({"flags": 0x12}, "must be a mergeable"),
                                ({"align": 1}, "must be a mergeable"), ({"entsize": 4}, "must be a mergeable"),
                                ({"tail_merged": [[0, 28]]}, "differ from tail_merged"),
                                ({"tail_merged": [[0, 8], [28, 8]]}, "differ from tail_merged"),
                                ({"raw": IMAGE_WITHOUT_TAIL}, "differ from tail_merged"),
                                ({"size": len(self.RAW)}, "differs from its declaration"),
                                ({"sha256": "0" * 64}, "differs from its declaration"),
                                ({"raw": pack(b"Vehicle", b"FollowTargetVehicle", b"Teleporx")},
                                 "differs from its declaration")):
            with self.subTest(kwargs=kwargs), self.assertRaisesRegex(ValueError, message):
                self.prove(**kwargs)

    def test_literal_targets(self):
        pool = {0: 12, 8: 0, 28: 20}
        self.assertEqual(g.tail_pool_target(pool, 0, 0, "f"), (0, 12))
        self.assertEqual(g.tail_pool_target(pool, 0, 28, "f"), (28, -8))  # section symbol + addend
        for value, word in ((0, 1), (12, 0), (20, 0), (0, 40)):
            with self.subTest(value=value, word=word), self.assertRaisesRegex(ValueError, "string start"):
                g.tail_pool_target(pool, value, word, "f")

    def test_extra_definitions_may_not_address_the_pool(self):
        pools = {3: {0: 0}}
        g.check_extra_tail_reference(pools, Symbol(".LC0", 0, 0, 0, 0, 2), "x")
        g.check_extra_tail_reference(pools, Symbol("import", 0, 0, 0x10, 0, 0), "x")
        with self.assertRaisesRegex(ValueError, "extra definition addresses a tail_merged pool"):
            g.check_extra_tail_reference(pools, Symbol(".LC0", 0, 0, 0, 0, 3), "x")

    def test_merged_string_needs_a_selected_reference(self):
        rodata = {POOL: self.ENTRY, ".rodata._ZL1k": {}}
        site = {"section": POOL, "compiled_offset": 0, "function": "_Z1fv"}
        g.check_tail_merged_uses([site], rodata)
        for sites in ([], [{**site, "compiled_offset": 8}], [{**site, "section": ".rodata._ZL1k"}],
                      [{**site, "companion": True}], [{**site, "function": g.STATIC_INIT_KEY}],
                      [{"section": POOL, "function": "_Z1fv"}]):
            with self.subTest(sites=sites), self.assertRaisesRegex(ValueError, "no selected function addresses"):
                g.check_tail_merged_uses(sites, rodata)

    def test_linked_section_has_the_merged_size(self):
        def elf(**sections):
            return SimpleNamespace(sections_named=lambda name: [
                Section(1, name, 1, 2, 0x2000, 0, sections[name.replace(".", "_")], 0, 0, 4, 1)]
                if name.replace(".", "_") in sections else [])
        compiled = elf(_rodata_str1_4=len(self.RAW))
        plain = {k: v for k, v in self.ENTRY.items() if k != "tail_merged"}
        g.validate_linked_unit_sections(elf(_lro0=len(self.IMAGE)), compiled, {}, {POOL: self.ENTRY})
        for size, entry in ((len(self.RAW), self.ENTRY), (len(self.IMAGE) - 4, self.ENTRY), (len(self.IMAGE), plain)):
            with self.subTest(size=size), self.assertRaisesRegex(ValueError, "unit output section differs"):
                g.validate_linked_unit_sections(elf(_lro0=size), compiled, {}, {POOL: entry})


IMAGE_WITHOUT_TAIL = ObjectTests.IMAGE


class RetailPoolTests(NoRelocations):
    """Script::findObject: "Vehicle" is the tail of the unit's own "FollowTargetVehicle"."""
    LEAD = b"\7\0\0\0"

    def check(self, pool=ObjectTests.IMAGE, before=LEAD, after=b"", own=None, symbols=(), rows=((0, 8),), pools=None,
              digest=None):
        image = Rodata(0x2000 - len(before), before + pool + after)
        image.symbols, image.sections = list(symbols), [None, image.rodata]
        entry = {"address": "0x2000", "size": len(pool), "sha256": digest or sha(pool),
                 "tail_merged": [list(row) for row in rows]}
        spec = {"verification_mode": r.TU_MODE, "tu": CAR, "local_rodata": {POOL: entry}}
        with patch.object(g, "own_rodata_ranges", return_value=own or [(0x2000, 0x2000 + len(pool))]):
            g.check_tail_merged_retail(image, spec, {POOL: pools or {0: 12, 8: 0, 28: 20}})

    def refuse(self, message, **kwargs):
        with self.assertRaisesRegex(ValueError, message):
            self.check(**kwargs)

    def test_own_pool(self):
        self.check(symbols=[symbol("$d", 0x2000)])
        self.check(after=pack(b"zzVehicle", b"zzzzzVehicle"))  # off the alignment; sorted after 't'

    def test_entries_without_the_key_are_ignored(self):
        g.check_tail_merged_retail(None, {"local_rodata": {POOL: {"address": "0x2000", "size": 4}}}, {})

    def test_refusals(self):
        image = ObjectTests.IMAGE
        self.refuse("not inside one of the unit's own TU", own=[(0x2004, 0x2100)])
        self.refuse("not inside one of the unit's own TU", own=[(0x1000, 0x2010), (0x2010, 0x2100)])
        self.refuse("retail bytes differ", digest="0" * 64)
        self.refuse("does not start on a retail string boundary", before=b"abcd")
        self.refuse("a retail symbol lies inside", symbols=[symbol("_ZL1x", 0x2014, 4, 1)])
        self.refuse("a retail symbol lies inside", symbols=[symbol("_ZL1x", 0x2000, 4, 1)])
        self.refuse("retail symbol lies inside", symbols=[symbol("$d", 0x2004)])
        self.refuse("unmerged tail", pool=ObjectTests.RAW)
        self.refuse("is not one text string", pool=image[:20] + pack(b"\x01\x02"))
        self.refuse("into another string", before=pack(b"AAAAVehicle"))
        self.refuse("not in its declared container", rows=((0, 28),))

    def test_relocation_refused(self):
        self.relocations.return_value = [Relocation(".rel.dyn", ".dynsym", 0, 0x2004, 23, 0, None)]
        self.refuse("relocation lies inside")


class SuggestTests(unittest.TestCase):
    RETAIL = Rodata(0x2000, ObjectTests.IMAGE)

    def suggest(self, targets, raw=ObjectTests.RAW, name=POOL, mode=r.TU_MODE):
        section = Section(1, name, 1, 0x32, 0, 0, len(raw), 0, 0, 4, 1)
        return g.suggest_tail_merged(SimpleNamespace(data=raw), section, targets, self.RETAIL,
                                     {"verification_mode": mode})

    def test_proposed_only_where_retail_shows_ld_s_layout(self):
        targets = {0: 0x200c, 8: 0x2000, 28: 0x2014}
        self.assertEqual(self.suggest(targets), ObjectTests.ENTRY)
        for kwargs in ({"targets": {**targets, 0: 0x2010}}, {"targets": {4: 0x2000}},
                       {"targets": targets, "mode": g.MODE}, {"targets": targets, "name": ".rodata.str1.1"},
                       {"targets": {0: 0x2000}, "raw": pack(b"abc")},
                       {"targets": {0: 0x2000}, "raw": pack(b"abc", b"abc")}):
            with self.subTest(kwargs=kwargs):
                self.assertIsNone(self.suggest(**kwargs))


if __name__ == "__main__":
    unittest.main()
