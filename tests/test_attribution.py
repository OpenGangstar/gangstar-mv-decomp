import unittest
from types import SimpleNamespace

from tools.attribution import attribute_symbols, outer_scope
from tools.elf import STT_FILE, STT_FUNC, Symbol


def file(name):
    return Symbol(name, 0, 0, STT_FILE, 0, 0xfff1)


def function(name, value, local=False):
    return Symbol(name, value, 4, STT_FUNC | (0 if local else 16), 0, 1)


class AttributionTests(unittest.TestCase):
    def test_scope_and_manifest_and_platform_classes(self):
        table = [file("Vehicle.cpp"), function("_ZN7Vehicle6UpdateEv", 0x101),
                 function("_ZN10CFlyingHud6UpdateEv", 0x105)]
        result = attribute_symbols(SimpleNamespace(symbols=table))
        self.assertEqual(result[1].area, "vehicles")
        self.assertEqual(result[1].source_file, "Vehicle.cpp")
        self.assertIn("candidate", result[1].evidence)
        self.assertEqual(result[2].area, "hud")

    def test_library_namespace_and_local_source(self):
        table = [file("Weapon.cpp"), function("_ZN6glitch3gui7Vehicle6UpdateEv", 0x101),
                 file("png.c"), function("helper", 0x105, True)]
        result = attribute_symbols(SimpleNamespace(symbols=table))
        self.assertEqual((result[1].area, result[1].component), ("libraries", "glitch"))
        self.assertEqual((result[3].area, result[3].component), ("libraries", "libpng"))

    def test_local_alias_and_conflicting_areas_and_scope_precedence(self):
        table = [file("Vehicle.cpp"), function("helper", 0x101, True),
                 function("global_alias", 0x101),
                 file("Weapon.cpp"), function("other_helper", 0x105, True),
                 file("Character.cpp"), function("folded_helper", 0x105, True),
                 function("_ZN7Vehicle6UpdateEv", 0x109, True)]
        result = attribute_symbols(SimpleNamespace(symbols=table))
        self.assertEqual(result[2].area, "vehicles")
        self.assertEqual(result[2].source_file, "Vehicle.cpp")
        self.assertEqual(result[4].area, "unassigned")
        self.assertIn("conflicting", result[4].evidence)
        self.assertEqual(result[7].area, "vehicles")
        self.assertIn("differs", result[7].evidence)

    def test_unrecognised_scope_stays_unassigned(self):
        result = attribute_symbols(SimpleNamespace(symbols=[function("_ZN4Data3FooEv", 0x101)]))
        self.assertEqual(result[0].area, "unassigned")

    def test_scope_parser_handles_thunks_qualifiers_and_truncated_names(self):
        self.assertEqual(outer_scope("_ZNK7Vehicle3FooEv"), "Vehicle")
        self.assertEqual(outer_scope("_ZThn8_N7Vehicle3FooEv"), "Vehicle")
        self.assertEqual(outer_scope("_ZTv0_n24_N7Vehicle3FooEv"), "Vehicle")
        self.assertEqual(outer_scope("_ZNSt6vectorIiE3fooEv"), "std")
        self.assertIsNone(outer_scope("_ZN999Vehicle"))


if __name__ == "__main__":
    unittest.main()
