"""Closed WarmUp mode, storage schema and original selection guards."""

from copy import deepcopy
import json
from pathlib import Path
import unittest

from tools import build, warmup_family as warm
from tools.bytematch import source_units
from tools.evidence import load_evidence
from tools.project import ROOT as REPO_ROOT, digest

ROOT = Path(__file__).resolve().parents[1]


class WarmUpFamilyTests(unittest.TestCase):
    def setUp(self):
        self.spec = json.loads((ROOT / "config/android-arm.json").read_bytes())["units"][warm.UNIT]

    def test_family_selection_must_be_a_pinned_variant_in_the_closed_mode(self):
        self.assertEqual(build.verification_mode(self.spec), warm.MODE)
        self.assertEqual(list(self.spec["symbols"]), list(warm.REQUIRED))
        for selected in warm.REQUIRED:
            spec = deepcopy(self.spec)
            del spec["symbols"][selected]
            with self.assertRaisesRegex(ValueError, "complete dedicated verification profile"):
                build.verification_mode(spec)
        for mode in ("default", build.GOT_MODE, build.TU_MODE, build.ACHIEVEMENT_UPDATE_RULE_MODE):
            with self.subTest(mode=mode), self.assertRaisesRegex(ValueError, "dedicated verification profile"):
                build.verification_mode(self.spec | {"verification_mode": mode})
        # The original three-member variant stays pinned, but only with its own context and source.
        three = deepcopy(self.spec)
        three["symbols"]["_ZN7Vehicle6WarmUpEv"] = {"kind": "code", "address": "0x348a09"}
        self.assertEqual(build.verification_mode(three), warm.MODE)
        with self.assertRaisesRegex(ValueError, "closed unit specification"):
            warm.read_manifest(three, ROOT)

    def test_vehicle_warmup_may_leave_only_for_a_tu_unit(self):
        vehicle = {"_ZN7Vehicle6WarmUpEv": {"kind": "code", "address": "0x348a09"}}
        units = json.loads((ROOT / "config/android-arm.json").read_bytes())["units"]
        tu = deepcopy(units["tu-vehicle"])
        tu["symbols"] |= vehicle
        for name in ("_ZN11LevelObject6WarmUpEv", "_ZN16SceneNodeManager6manageEiP11LevelObjecti"):
            tu["external_functions"][name] = self.spec["external_functions"][name]
        self.assertEqual(build.verification_mode(tu), build.TU_MODE)
        for mode in ("default", build.GOT_MODE, build.ACHIEVEMENT_UPDATE_RULE_MODE):
            with self.subTest(mode=mode), self.assertRaisesRegex(ValueError, "dedicated verification profile"):
                build.verification_mode({"verification_mode": mode, "symbols": vehicle})
        for name in warm.REQUIRED:
            with self.subTest(name=name), self.assertRaisesRegex(ValueError, "dedicated verification profile"):
                build.verification_mode(tu | {"symbols": {name: self.spec["symbols"][name]}})

    def test_variants_pin_members_source_and_context(self):
        self.assertEqual({entry["members"] for entry in warm.VARIANTS.values()},
                         {tuple(warm.SELECTED), warm.REQUIRED})
        self.assertEqual(warm.digest((ROOT / warm.CONTEXT).read_bytes()), self.spec["context_sha256"])
        context = json.loads((ROOT / warm.CONTEXT).read_bytes())
        self.assertEqual(tuple(warm.variant(context)["members"]), warm.REQUIRED)
        for members in ((), ("_ZN4Item6WarmUpEv",), ("_ZN3NPC6WarmUpEv", "_ZN4Item6WarmUpEv"),
                        ("_ZN4Item6WarmUpEv", "_ZN7Vehicle6WarmUpEv")):
            with self.subTest(members=members), self.assertRaisesRegex(ValueError, "not a pinned variant"):
                warm.variant({"selected": dict.fromkeys(members)})
        source = (ROOT / warm.SOURCE).read_bytes()
        self.assertNotIn(b"Vehicle", source)
        self.assertEqual(warm.digest(source), warm.variant(context)["source_sha256"])

    def test_storage_metadata_and_all_five_generated_inputs_are_pinned(self):
        context = warm.read_manifest(self.spec, ROOT)
        for key, value in (("context_sha256", "0" * 64), ("flags", []), ("external_globals", {})):
            with self.subTest(key=key), self.assertRaisesRegex(ValueError, "closed unit specification"):
                warm.read_manifest(self.spec | {key: value}, ROOT)
        copy = deepcopy(self.spec)
        copy["external_globals"][warm.TABLE]["size"] = 256.0
        with self.assertRaisesRegex(ValueError, "closed unit specification"):
            warm.read_manifest(copy, ROOT)
        expanded = warm.expand(context, ROOT)
        self.assertEqual(len(expanded["context_symbols"]), 26628)
        names = [row[0] for row in expanded["context_symbols"]]
        self.assertFalse(set(warm.REQUIRED) & set(names))
        # Vehicle::WarmUp is an ordinary declaration of the Item+NPC context.
        self.assertEqual(names.count("_ZN7Vehicle6WarmUpEv"), 1)
        for index, row in warm.variant(context)["counterparts"]:
            self.assertEqual(expanded["context_symbols"][index], row)
        for role, (name, source) in warm.render(expanded, context).items():
            raw = source.encode("ascii")
            self.assertEqual(context["artifacts"][role], {"name": name, "size": len(raw), "sha256": digest(raw)})

    def test_shared_source_keeps_each_function_in_its_original_area(self):
        groups = []
        verified = {}
        for (name, (label, address, _)), area in zip(warm.SELECTED.items(), ("meta", "ai", "vehicles"), strict=True):
            start = address & ~1
            groups.append({"area": area, "source_file": label + ".cpp", "total_code": 52,
                           "total_data": 0, "total_functions": 1,
                           "functions": [{"name": name, "address": start, "size": 52}],
                           "verification_spans": {"code": [[start, start + 52]], "data": []}})
            verified[("code", start, 52)] = (name, warm.SOURCE)
        reports = source_units(groups, verified)
        self.assertEqual([(row["name"], row["area"]) for row in reports],
                         [(f"{area}/WarmUpFamily.cpp", area) for area in ("ai", "meta", "vehicles")])
        self.assertTrue(all(row["source_path"] == warm.SOURCE and row["matched_code"] == 52
                            and row["matched_data"] == 0 for row in reports))
        # One retail translation unit may hold several areas: each share is
        # reported under its own area.
        shared = {key: (name, "src/game/world/Other.cpp") for key, (name, _) in verified.items()}
        self.assertEqual(sorted(row["name"] for row in source_units(groups, shared)),
                         ["ai/Other.cpp", "meta/Other.cpp", "vehicles/Other.cpp"])
        # Two different sources must never share one report entry.
        # Here a multi-area world/Other.cpp's "ai" share would collide with a
        # different source, ai/Other.cpp.
        keys = list(shared)
        clash = {keys[0]: (shared[keys[0]][0], "src/game/ai/Other.cpp"),
                 keys[1]: shared[keys[1]], keys[2]: shared[keys[2]]}
        groups_clash = [dict(groups[0], area="ai"), dict(groups[1], area="ai"),
                        dict(groups[2], area="meta")]
        with self.assertRaisesRegex(ValueError, "conflicting report categories"):
            source_units(groups_clash, clash)

        groups[0]["area"] = "world"
        with self.assertRaisesRegex(ValueError, "invalid shared report identity"):
            source_units(groups, verified)
        groups[0]["area"] = "meta"
        key = next(iter(verified))
        verified[key] = ("_ZN4Item7UnknownEv", warm.SOURCE)
        with self.assertRaisesRegex(ValueError, "invalid shared report identity"):
            source_units(groups, verified)

    def test_full_inventory_preserves_all_other_report_owners(self):
        evidence = load_evidence(REPO_ROOT / "config/android-arm-evidence.json")
        config = json.loads((ROOT / "config/android-arm.json").read_bytes())
        observed = evidence["inventory"]["game"]["units"]
        previous = deepcopy(observed)
        projected = deepcopy(observed)
        baseline = {}
        for unit, spec in config["units"].items():
            if unit == warm.UNIT:
                continue
            for name, entry in spec["symbols"].items():
                record = evidence["symbols"][unit][name]
                if record["origin"] == "game":
                    address = int(entry["address"], 0)
                    kind = entry["kind"]
                    start = address & ~1 if kind == "code" else address
                    baseline[kind, start, record["size"]] = (name, spec["source"])
        selected = {(warm.SELECTED[name][1] & ~1, 52): name for name in self.spec["symbols"]}
        new_owners = {("code", start, size): (name, warm.SOURCE) for (start, size), name in selected.items()}
        for start, size in selected:
            def actual_group(inventory):
                groups = [group for group in inventory if any(
                    fn["address"] == start and fn["size"] == size for fn in group["functions"])]
                self.assertEqual(len(groups), 1)
                return groups[0]
            span = [start, start + size]
            old_spans = actual_group(previous)["verification_spans"]["code"]
            old_spans[:] = [value for value in old_spans if value != span]
            next_spans = actual_group(projected)["verification_spans"]["code"]
            if span not in next_spans:
                next_spans.append(span)

        def owners(inventory, verified):
            units = source_units(inventory, verified)
            self.assertEqual(len({unit["name"] for unit in units}), len(units))
            result = {}
            for unit in units:
                for fn, matched in unit["functions"]:
                    key = fn["address"], fn["size"]
                    self.assertNotIn(key, result)
                    result[key] = (fn["name"], unit["name"], unit["area"], unit.get("source_path"), matched)
            self.assertEqual(len(result), 8026)
            return result

        before = owners(previous, baseline)
        after = owners(projected, baseline | new_owners)
        self.assertEqual(before.keys(), after.keys())
        self.assertEqual({key for key, owner in before.items() if after[key] != owner}, set(selected))
        for extent, name in selected.items():
            area = warm.REPORT_AREAS[name]
            self.assertEqual(after[extent], (name, f"{area}/WarmUpFamily.cpp", area, warm.SOURCE, True))

    def test_production_record_rejects_unsupported_claims(self):
        context = warm.read_manifest(self.spec, ROOT)
        for selected in context["selected"].values():
            record = {"origin": "game", "section": ".text", "size": 52, "verification": "got_linked_code",
                      "external_functions": context["external_functions"], "external_globals": context["external_globals"],
                      "context_sha256": self.spec["context_sha256"], "context_profile": warm.PROFILE,
                      "sha256": selected["retail_sha256"]}
            self.assertEqual(warm.check_record(self.spec, record, context), context["external_functions"])
            for altered in ({"size": 52.0}, {"sha256": selected["object_body_sha256"]},
                            {"external_globals": {}}, {"raw_objdiff_percent": 100}):
                with self.subTest(altered=altered), self.assertRaisesRegex(ValueError, "verification record differs"):
                    warm.check_record(self.spec, record | altered, context)

    def test_map_rejects_filler_veneer_and_foreign_original_owner(self):
        rows = warm.placements(warm.read_manifest(self.spec, ROOT))
        for p in rows:
            lines = ["Linker script and memory map",
                     f'{p["output"]} {p["address"]:#x} 0x34', f' {p["owner"]}({p["input"]})',
                     f' {p["input"]} {p["address"]:#x} 0x34 {p["owner"]}',
                     f' {p["address"]:#x} {p["display"]}']
            for entry in (" *fill* 0x3227f4 0x4", " .text.stub 0x3227f4 0x4 linker stubs"):
                modified = "\n".join(lines[:4] + [entry] + lines[4:]).encode()
                with self.assertRaisesRegex(ValueError, "Unexpected symbol map lines"):
                    warm.map_proof(modified, [p], {}, None)
            lines[3] = lines[3].replace(p["owner"], "copy.o")
            with self.assertRaisesRegex(ValueError, "map contribution differs"):
                warm.map_proof("\n".join(lines).encode(), [p], {}, None)


if __name__ == "__main__":
    unittest.main()

