"""got-tools-v3.7.6: bespoke-profile legacy units coexisting with the TU unit of their TU."""

import json
import os
from pathlib import Path
import subprocess
import tempfile
import unittest

from tools import tu_rules as r
from tests.test_tu_rules import ROWS, RANGES, SYMBOLS, unit

ROOT = Path(__file__).resolve().parents[1]
FOCUS = "miami_menu_focus_v1"


def profile(mode=FOCUS, address="0x121", **extra):
    spec = {"source": "src/game/a/Focus.cpp", "flags": [], "verification_mode": mode,
            "symbols": {"_ZN1A5focusEv": {"kind": "code", "address": address}}}
    spec.update(extra)
    if mode == "default":
        del spec["verification_mode"]
    return spec


def check(units, legacy=("focus",), listed=("focus",)):
    return r.check_units(units, ROWS, RANGES, SYMBOLS, set(legacy), set(), lambda path: "int f();\n",
                         frozenset(listed))


class ProfileUnitRuleTests(unittest.TestCase):
    def test_a_listed_profile_unit_coexists_with_its_tu_unit(self):
        self.assertEqual(check({"tu-a": unit(), "focus": profile()}), [])

    def test_an_unlisted_legacy_unit_is_still_refused(self):
        self.assertEqual(check({"tu-a": unit(), "focus": profile()}, listed=()),
                         ["focus: legacy selection _ZN1A5focusEv lies in A.cpp, which has TU unit tu-a"])

    def test_only_a_file_without_functions_may_have_an_unlisted_data_unit(self):
        from dataclasses import replace

        tables = replace(RANGES[0], tu="Tables.cpp", file_symbol_index=999, start=0x9000, end=0x9010)
        spec = {"source": "src/game/a/Tables.cpp", "flags": [],
                "symbols": {"_ZN1T5tableE": {"kind": "data", "address": "0x9000"}}}

        def errors(entry, **more):
            return r.check_units({"tables": entry, **more}, ROWS, [*RANGES, tables], SYMBOLS, set(), set(),
                                 lambda path: "int f();\n", frozenset())
        refused = [f'tables: a unit without "tu" must be on {r.LEGACY_LIST}']
        self.assertEqual(errors(spec), [])
        self.assertEqual(errors(spec | {"source": "src/game/a/A.cpp"}), refused)
        self.assertEqual(errors(spec | {"source": "src/game/a/Unknown.cpp"}), refused)
        self.assertEqual(errors(spec | {"symbols": {"_Z1fv": {"kind": "code", "address": "0x9000"}}}), refused)
        # The selected data must lie in that file's own ranges, and the file gets one unit.
        self.assertEqual(errors(spec | {"symbols": {"_ZN1T5tableE": {"kind": "data", "address": "0x9010"}}}), refused)
        self.assertEqual(errors(spec, tables2=spec), ["tables2: Tables.cpp already has the unit tables"])

    def test_a_listed_unit_must_keep_a_bespoke_mode(self):
        for mode in r.PLAIN_MODES:
            with self.subTest(mode=mode):
                errors = check({"tu-a": unit(), "focus": profile(mode)})
                self.assertIn(f"focus: a unit on {r.PROFILE_LIST} must keep a bespoke verification mode, "
                              f"not {mode}", errors)

    def test_a_listed_unit_must_exist_and_stay_legacy(self):
        self.assertEqual(check({"tu-a": unit()}),
                         [f"focus: listed on {r.PROFILE_LIST} but not a configured unit"])
        self.assertEqual(check({"tu-a": unit(), "focus": profile()}, legacy=()),
                         [f'focus: a unit without "tu" must be on {r.LEGACY_LIST}',
                          f"focus: a unit on {r.PROFILE_LIST} must stay a legacy unit on {r.LEGACY_LIST}"])

    def test_no_tu_unit_may_select_a_profile_symbol(self):
        same_address = unit(symbols={"_ZN1A1fEv": {"kind": "code", "address": "0x101"},
                                     "_ZN1AC1Ev": {"kind": "code", "address": "0x121"}})
        self.assertIn("focus: profile selection _ZN1A5focusEv is also selected by TU unit tu-a",
                      check({"tu-a": same_address, "focus": profile()}))
        same_name = unit(symbols={"_ZN1A5focusEv": {"kind": "code", "address": "0x101"}})
        self.assertIn("focus: profile selection _ZN1A5focusEv is also selected by TU unit tu-a",
                      check({"tu-a": same_name, "focus": profile()}))


def git(root, *args):
    subprocess.run(["git", "-C", str(root), "-c", "user.name=t", "-c", "user.email=t@t", *args],
                   check=True, stdout=subprocess.DEVNULL)


def base_repo(directory, lists):
    root = Path(directory)
    git(root, "init", "-q")
    (root / "config").mkdir()
    for path, text in lists.items():
        (root / path).write_text(text, encoding="utf-8")
    git(root, "add", ".")
    git(root, "commit", "-q", "-m", "base")
    return root


class ProfileListBaseTests(unittest.TestCase):
    def test_the_list_may_only_shrink(self):
        seeded = sorted(r.PROFILE_SEED)
        with tempfile.TemporaryDirectory() as directory:
            root = base_repo(directory, {r.LEGACY_LIST: "", r.EXCEPTION_LIST: "",
                                                   r.PROFILE_LIST: "\n".join(seeded[:2]) + "\n"})
            current = {r.LEGACY_LIST: [], r.EXCEPTION_LIST: []}
            self.assertEqual(r.check_lists_against_base(root, "HEAD", False,
                                                        {**current, r.PROFILE_LIST: seeded[:1]}), [])
            self.assertEqual(r.check_lists_against_base(root, "HEAD", False,
                                                        {**current, r.PROFILE_LIST: seeded[:3]}),
                             [f"{r.PROFILE_LIST} may only shrink; added: {seeded[2]}"])

    def test_a_new_list_is_bounded_by_the_seed(self):
        with tempfile.TemporaryDirectory() as directory:
            root = base_repo(directory, {r.LEGACY_LIST: "", r.EXCEPTION_LIST: ""})
            current = {r.LEGACY_LIST: [], r.EXCEPTION_LIST: []}
            self.assertEqual(r.check_lists_against_base(root, "HEAD", False,
                                                        {**current, r.PROFILE_LIST: sorted(r.PROFILE_SEED)}), [])
            errors = r.check_lists_against_base(root, "HEAD", False,
                                                {**current, r.PROFILE_LIST: [
                                                    "menu-focus-family\tprofile\tprofile",
                                                    "plain-unit\tresidual\tflags",
                                                    "setup-render-layer\tresidual\tanother reason"]})
            self.assertEqual(errors, [f"{r.PROFILE_LIST} is new at this commit and may hold only PROFILE_SEED "
                                      "lines; not in the seed: plain-unit, setup-render-layer"])
            # TU_BOOTSTRAP stays refused once the other lists exist.
            self.assertIn("TU_BOOTSTRAP is only for the commit that first creates the lists",
                          r.check_lists_against_base(root, "HEAD", True,
                                                     {**current, r.PROFILE_LIST: []})[0])


class ResidualUnitTests(unittest.TestCase):
    ROWS = {0x100: {"tu": "Car.cpp", "file_symbol_index": "7"}}

    def units(self, mode="miami_got_generic_v1", flags=("-O2", "-fno-tree-ch")):
        return {"tu-car": {"tu": {"name": "Car.cpp", "file_symbol_index": 7}, "flags": ["-O2"],
                           "symbols": {"_Z1fv": {"address": "0x201"}}},
                "residual": {"verification_mode": mode, "flags": list(flags),
                             "symbols": {"_Z16setupRenderLayerv": {"address": "0x101"}}}}

    def test_residual_allowed_in_plain_modes(self):
        # Flags may equal the TU unit's (hud-wanted-meter-draw2d-thunk: a thunk whose target is
        # unmatched); the reason column, fixed by the seed, says why it cannot join.
        self.assertEqual(r.check_profile_units(self.units(flags=("-O2",)), {"residual": "residual"},
                                               {"residual"}, self.ROWS), [])
        for mode in ("default", "miami_got_generic_v1"):
            self.assertEqual(r.check_profile_units(self.units(mode), {"residual": "residual"}, {"residual"},
                                                   self.ROWS), [])

    def test_residual_refusals(self):
        for units, message in (
                (self.units("miami_tu_v1"), "must use a mode in default, miami_got_generic_v1, not miami_tu_v1"),
                (self.units("menu_focus_v1"), "must use a mode in")):
            with self.subTest(message=message):
                errors = r.check_profile_units(units, {"residual": "residual"}, {"residual"}, self.ROWS)
                self.assertEqual(len(errors), 1)
                self.assertIn(message, errors[0])

    def test_line_format(self):
        good = ["a\tprofile\tprofile", "b\tresidual\tneeds -fno-tree-ch"]
        self.assertEqual(r.parse_coexist(good), ({"a": "profile", "b": "residual"}, []))
        for line in ("a", "a\tprofile\treason", "a\tresidual\tprofile", "a\tresidual\t ", "a\tother\tx",
                     "a\tprofile\tprofile\textra"):
            with self.subTest(line=line):
                self.assertIn("malformed line", r.parse_coexist([line])[1][0])
        self.assertIn("more than once", r.parse_coexist(good + ["a\tprofile\tprofile"])[1][0])


class ProfileListRepositoryTests(unittest.TestCase):
    def test_the_committed_list_is_the_bespoke_profile_units(self):
        lines = r.read_list((ROOT / r.PROFILE_LIST).read_text(encoding="utf-8"))
        units = json.loads((ROOT / "config/android-arm.json").read_bytes())["units"]
        # v3.7.7.1: checked by the rules, not compared with the seed. Guard retirement removes seed
        # lines; residual growth adds residual lines against TU_BASE_REF (default HEAD, so a clean
        # checkout checks only uncommitted additions; CI sets the PR base).
        base_ref = os.environ.get("TU_BASE_REF") or "HEAD"
        if r.resolve_ref(ROOT, base_ref) is None:
            self.skipTest(f"TU_BASE_REF {base_ref!r} does not resolve")
        self.assertEqual(r.profile_list_errors(ROOT, {"units": units}, lines, base_ref), [])
        listed, errors = r.parse_coexist(lines)
        self.assertEqual(errors, [])
        legacy = set(r.read_list((ROOT / r.LEGACY_LIST).read_text(encoding="utf-8")))
        rows = r.read_tu_rows(ROOT / "config/tu.tsv")
        self.assertEqual(r.check_profile_units(units, listed, legacy, rows), [])
        bespoke = {name for name, spec in units.items()
                   if spec.get("verification_mode", "default") not in r.PLAIN_MODES}
        self.assertTrue({n for n, k in listed.items() if k == "profile"} <= bespoke)


if __name__ == "__main__":
    unittest.main()
