import unittest

from tools.compare_catalogues import counts, join


class CatalogueJoinTests(unittest.TestCase):
    def test_span_join_uses_section_address_size_and_isa(self):
        fn = {"section": 7, "address": 0x101, "size": 4, "isa": "thumb"}
        row = {"section_index": "7", "address": "0x100", "size": "4",
               "isa": "thumb", "origin": "game", "status": "matched",
               "source_path": "src/game/unit.cpp"}
        entries = list(join([fn, {**fn, "section": 8}, {**fn, "isa": "arm"}],
                            [row], "span"))
        self.assertEqual(counts(entries), {"matched": 1, "absent": 2})
        self.assertEqual(entries[0]["evidence"][0]["path"], row["source_path"])

    def test_conflicting_legacy_alias_statuses_remain_visible(self):
        fn = {"address": 0x101, "size": 4, "symbols": ["first", "second"]}
        row = {"address": "0x101", "size": "0x4", "symbol": "first",
               "origin": "game", "status": "matched", "source_file": "unit.cpp"}
        entries = list(join([fn], [row, {**row, "symbol": "second", "status": "pending"},
                                   {**row, "address": "0x100"}], "legacy"))
        self.assertEqual(counts(entries), {"conflicting": 1})
        self.assertEqual([item["status"] for item in entries[0]["evidence"]],
                         ["matched", "pending"])
