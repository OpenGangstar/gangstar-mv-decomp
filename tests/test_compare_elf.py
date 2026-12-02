import unittest

from tools.compare_elf import Function, compare, normalize_namespace


class CompareElfTests(unittest.TestCase):
    def test_namespace_normalization_preserves_qualified_types(self):
        self.assertEqual(
            normalize_namespace("irr::core::f(irr::scene::Node*, my_irr::Node*)",
                                {"irr": "glitch"}),
            "glitch::core::f(glitch::scene::Node*, my_irr::Node*)",
        )

    def test_exact_alias_disambiguates_repeated_code(self):
        source = [Function(1, 1, 4, "thumb", "a", ["first", "alias"]),
                  Function(1, 5, 4, "thumb", "a", ["second"])]
        target = [Function(1, 9, 4, "thumb", "a", ["alias"])]
        names = {name: (name, name) for name in ("first", "alias", "second")}
        self.assertEqual(list(compare(source, target, names)), [
            {"target": 0, "classification": "exact", "evidence": "bytes_and_symbol",
             "source_candidates": [0]},
        ])

    def test_cross_mode_bytes_and_conflicting_evidence(self):
        source = [Function(1, 1, 4, "thumb", "a", ["first"]),
                  Function(1, 8, 4, "arm", "b", ["second"])]
        target = [Function(1, 12, 4, "arm", "a", ["first"]),
                  Function(1, 16, 4, "arm", "b", ["first"]),
                  Function(1, 20, 4, "arm", "a", ["other"])]
        names = {name: (name, name) for name in ("first", "second", "other")}
        rows = list(compare(source, target, names))
        self.assertEqual([row["classification"] for row in rows],
                         ["symbol", "ambiguous", "unique"])
        self.assertEqual(rows[1]["evidence"], "conflicting_bytes_and_symbol")
        self.assertEqual(rows[1]["source_candidates"], [0, 1])
