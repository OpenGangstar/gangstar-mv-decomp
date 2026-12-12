"""Retail-free tests for the closed Miami MissionConditionProtectCar destructor family."""
from copy import deepcopy
import json
import unittest

from tools import build
from tools import mission_condition_protect_car_destructors as p


class MissionConditionProtectCarDestructorsTest(unittest.TestCase):
    def setUp(self):
        self.record = p.context_record()
        self.spec = p.unit_spec(self.record)

    def test_registered_family_and_credit_boundary(self):
        self.assertEqual(build.CONFIG["units"][p.UNIT], self.spec)
        self.assertEqual(build.got_manifest(self.spec), self.record)
        self.assertEqual(tuple(self.spec["symbols"]), p.SELECTED)
        self.assertEqual(sum(row["size"] for row in self.record["selected"].values()), 130)
        self.assertEqual(sum(row["allocated_bytes"] for row in self.record["allocations"]), 164)
        self.assertEqual(self.record["credit"], p.ZERO)
        project = json.loads((p.ROOT / "objdiff.json").read_bytes())
        routes = [u for u in project["units"] if u["name"] == p.UNIT]
        self.assertEqual(routes, [{"name": p.UNIT, "base_path": "build/android-arm/base/mission-condition-protect-car-destructors.objdiff.elf",
                                   "target_path": "build/android-arm/target/mission-condition-protect-car-destructors.o"}])

    def test_cannot_detach_a_destructor_or_claim_table(self):
        for name in p.ALLOCATIONS:
            with self.subTest(name=name), self.assertRaises(ValueError):
                build.verification_mode({"symbols": {name: {}}})
        for name in p.SELECTED:
            spec = deepcopy(self.spec)
            del spec["symbols"][name]
            with self.assertRaises(ValueError):
                build.verification_mode(spec)
        with self.assertRaises(ValueError):
            build.verification_mode({**self.spec, "symbols": {**self.spec["symbols"], p.VTABLE: {}}})

    def test_spec_seals_flags_bindings_and_entry_mode(self):
        for field, value in (("source", "other.cpp"), ("context_sha256", "0"*64),
                             ("flags", self.spec["flags"][::-1]), ("external_functions", {}),
                             ("external_globals", {p.VTABLE: {}})):
            with self.subTest(field=field), self.assertRaises(ValueError):
                build.got_manifest({**self.spec, field: value})
        self.spec["symbols"][p.D1]["address"] = "0x2e6318"
        with self.assertRaises(ValueError):
            build.got_manifest(self.spec)

    def test_table_coverage_and_relative_pointer_identity(self):
        for field, value in (("type", 2), ("offset", 0), ("raw_value", "0x2e6318")):
            bad = deepcopy(self.record)
            bad["vt_runtime_relocations"][3][field] = value
            with self.subTest(field=field), self.assertRaises(ValueError):
                p.validate_ownership(bad)
        for slot in (0, 1, 3, 4):
            bad = deepcopy(self.record)
            bad["allocations"][3]["input_relocations"][slot][2] = p.D2
            with self.subTest(slot=slot), self.assertRaises(ValueError):
                p.validate_ownership(bad)
        bad = deepcopy(self.record)
        bad["auxiliary_absolute_bindings"].pop()
        with self.assertRaises(ValueError):
            p.validate_ownership(bad)

    def test_all_code_fields_and_both_tails_are_pinned(self):
        for index, allocation in enumerate(self.record["allocations"][:3]):
            for slot in range(len(allocation["input_relocations"])):
                bad = deepcopy(self.record)
                bad["allocations"][index]["input_relocations"][slot][1] = 2
                with self.subTest(index=index, slot=slot), self.assertRaises(ValueError):
                    p.validate_ownership(bad)
        for index in (2, 3):
            bad = deepcopy(self.record)
            bad["allocations"][index]["file_tail"] = ""
            with self.assertRaises(ValueError):
                p.validate_ownership(bad)

    def test_recorded_replay_cannot_expand_d0_or_count_data(self):
        row = self.record["selected"][p.D0]
        proof = dict(origin="game", section=".text", size=18, sha256=row["sha256"],
                     verification="got_linked_code", external_functions=self.spec["external_functions"],
                     external_globals={}, context_profile=p.PROFILE, context_sha256=p.CONTEXT_SHA)
        self.assertEqual(build.validate_unit_record(self.spec, proof), self.spec["external_functions"])
        for field, value in (("size", 20), ("size", True), ("context_profile", "other"),
                             ("external_functions", {}), ("sha256", self.record["allocations"][3]["sha256"])):
            with self.subTest(field=field), self.assertRaises(ValueError):
                build.validate_unit_record(self.spec, {**proof, field: value})

    def test_context_regeneration_and_exclusions(self):
        context = p.expand(self.record)
        self.assertEqual(len(context["context_symbols"]), 26626)
        self.assertFalse(set(p.ALLOCATIONS).intersection(row[0] for row in context["context_symbols"]))
        for name, source in p.render(context, self.record).values():
            self.assertEqual(p.identity(source.encode("ascii")), self.record["artifacts"][name])
        damaged = deepcopy(self.record)
        damaged["got_declarations"]["count"] -= 1
        with self.assertRaises(ValueError):
            p.expand(damaged)

    def test_real_diagnostic_routes_and_tail(self):
        args = p.diagnostic_view_args("in.elf", "out.elf", self.record)
        self.assertEqual([x for x in args if x.startswith("--only-section=")],
                         ["--only-section=.protect_d0", "--only-section=.protect_d1", "--only-section=.protect_d2"])
        self.assertFalse(any(p.VTABLE in x for x in args))
        observed = self.record["observed_objdiff"]
        self.assertEqual(observed["raw"]["relocation"], 25)
        self.assertFalse(observed["raw"]["report_emitted"])
        self.assertIsNone(observed["raw"]["scores"])
        for name, rows in zip(p.SELECTED, (23, 23, 7), strict=True):
            self.assertEqual(observed["linked_scores"][name], {"left": 100, "right": 100, "rows_each": rows})


if __name__ == "__main__":
    unittest.main()
