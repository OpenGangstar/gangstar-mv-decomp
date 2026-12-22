"""got-tools-v3.6.1: local-extra padding recorded in the unit, and linked .dynsym values pinned to
the retail declaration rows."""

import unittest
from unittest.mock import patch

from tools import got_generic as g
from tools.elf import Symbol

NAME = "_ZL11fs_callbackPN7gameswf9characterEPKcS3_"


class LocalExtraPaddingSchemaTests(unittest.TestCase):
    def check(self, entry):
        with patch.object(g, "retail_definition_rows", lambda root=None: {}):
            g.validate_local_extras({"symbols": {}, "local_extras": {NAME: entry}})

    def test_padding(self):
        base = {"retail_name": NAME, "address": "0x3b0961", "size": 2}
        self.check(base)
        self.check({**base, "padding": "c046"})
        for bad in ("C046", "", "c046c046", "zz", 7):
            with self.subTest(bad), self.assertRaises(ValueError):
                self.check({**base, "padding": bad})


class Linked:
    def __init__(self, symbols):
        self.symbols, self.sections = symbols, []


ROWS = [["_end", "0xae2800", 0, 1, 0, 0, False], ["_Z1fv", "0x2c0001", 4, 1, 2, 0, False],
        ["puts", "0x0", 0, 1, 2, 0, True]]


def dyn(name, value):
    return Symbol(name, value, 0, 0x10, 0, 9, ".dynsym")


class DynsymValueTests(unittest.TestCase):
    def check(self, symbols):
        with patch.object(g, "full_rows", lambda base: ROWS):
            g.validate_linked_dynsym_names(Linked(symbols), {}, {"discarded": []})

    def test_values_follow_retail_rows(self):
        good = [dyn("_end", 0xae2800), dyn("_Z1fv", 0x2c0001), dyn("seed_globals", 0xb00000),
                dyn("seed_imports", 0xb00010)]
        self.check(good)
        with self.assertRaisesRegex(ValueError, "values differ.*_end"):
            self.check([dyn("_end", 0xb00100), *good[1:]])
        with self.assertRaisesRegex(ValueError, "names differ"):
            self.check([*good, dyn("__bss_start", 0x681050)])


if __name__ == "__main__":
    unittest.main()
