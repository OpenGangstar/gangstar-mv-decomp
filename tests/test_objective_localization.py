"""Pure regression checks for the closed Objective policy and seed proof."""
from copy import deepcopy
from types import SimpleNamespace
import unittest

from tools.build import (CAMERA_INIT_MODE, CHARACTER_ONSPAWN_MODE, LOCAL_STRING_MODE,
                         OBJECTIVE_LOCALIZATION_MODE, VEHICLE_LOCAL_STRING_MODE, verification_mode)
from tools.elf import Symbol
from tools.objective_localization import read_manifest
from tools.objective_localization_pins import EXTERNAL, NAME, UNIT
from tools.objective_localization_seed import (SEED_END, STUB_END, STUB_START, blx_target,
                                               prove_seed_mappings, prove_seed_tail, validate_seed_map)
from tools.project import CONFIG


SEED_MAP = b"""Linker script and memory map
.seeds          0x00b00000     0x94c0
 *global-seed.o(.text)
 .text          0x00b00000     0x7d0c global-seed.o
                0x00b00000                seed_globals
 *import-seed.o(.text)
 .text          0x00b07d0c      0x4c4 import-seed.o
                0x00b07d0c                seed_imports
 .text.stub     0x00b081d0      0xe34 linker stubs

.hash           0x00c00000
LOAD global-seed.o
LOAD import-seed.o
"""


class ObjectiveLocalizationTests(unittest.TestCase):
    def test_closed_policy_and_old_mode_routing(self):
        spec = CONFIG["units"][UNIT]
        self.assertEqual(verification_mode(spec),OBJECTIVE_LOCALIZATION_MODE)
        self.assertEqual(read_manifest(spec)["external_functions"],EXTERNAL)
        for mode in (LOCAL_STRING_MODE,VEHICLE_LOCAL_STRING_MODE,CAMERA_INIT_MODE,CHARACTER_ONSPAWN_MODE):
            self.assertEqual(verification_mode({"verification_mode":mode}),mode)
        changed = deepcopy(spec)
        changed["symbols"][NAME]["address"] = "0x35e867"
        with self.assertRaisesRegex(ValueError,"closed source/flags/context"):
            read_manifest(changed)
        changed = deepcopy(spec)
        changed["verification_mode"] = LOCAL_STRING_MODE
        with self.assertRaisesRegex(ValueError,"closed source/flags/context"):
            read_manifest(changed)

    def test_map_requires_single_canonical_seed_contribution(self):
        self.assertEqual(len(validate_seed_map(SEED_MAP)),8)
        seed = b" .text          0x00b07d0c      0x4c4 import-seed.o\n"
        for data in (SEED_MAP.replace(seed,b""),SEED_MAP.replace(seed,seed*2),SEED_MAP+b"LOAD import-seed.o\n"):
            with self.assertRaises(ValueError):
                validate_seed_map(data)

    def test_mapping_scope_requires_exact_three_way_metadata(self):
        source = SimpleNamespace(section=lambda _:SimpleNamespace(index=1),symbols=[])
        def image(symbols):
            return SimpleNamespace(section=lambda _:SimpleNamespace(index=7),symbols=symbols)
        markers = [Symbol(name,value,0,0,0,7) for stub in range(STUB_START,STUB_END,12)
                   for name,value in (("$a",stub),("$d",stub+8))]
        self.assertEqual(prove_seed_mappings(image(markers),source,source),606)
        for bad in (markers+[markers[0]], markers[1:]+[Symbol("$a",STUB_END,0,0,0,7)],
                    markers[1:]+[Symbol("$a",STUB_START,0,1,0,7)]):
            with self.assertRaisesRegex(ValueError,"out-of-range linked seed mapping"):
                prove_seed_mappings(image(bad),source,source)

    def test_linked_seed_requirements_reject_wrong_mode_and_nonzero_tail(self):
        with self.assertRaisesRegex(ValueError,"seed call encoding"):
            blx_target(bytes.fromhex("fff7feff"),0)
        zero = SimpleNamespace(read_at=lambda a,size:bytes(size))
        partial = SimpleNamespace(read_at=lambda a,size:b"\1"+bytes(size-1))
        self.assertGreater(SEED_END-STUB_END,0)
        prove_seed_tail(zero)
        with self.assertRaisesRegex(ValueError,"Nonzero bytes"):
            prove_seed_tail(partial)


if __name__ == "__main__":
    unittest.main()
