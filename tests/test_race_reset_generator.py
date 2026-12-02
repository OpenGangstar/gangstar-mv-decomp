"""Generator entry guards exercise actual retail helper checking without retail payload."""
import copy
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch
from tools import retail_got as rg, nobits_globals as ng
from tools import race_reset_calls as calls
from tools.elf import ElfFile, Section, Symbol
from tools.project import digest
from test_race_reset_calls import fixture

class ReachedInventory(Exception):pass

class RaceGeneratorTests(unittest.TestCase):
    def setup_boundary(self):
        obj,*_=fixture();obj.path='race-reset.o'
        retail=ElfFile('synthetic-retail',b'')
        descriptor=ng._descriptor(ng._PLAYER_REGISTERED)
        return obj,retail,descriptor

    def test_full_spec_all_six_helpers_are_mandatory(self):
        obj,retail,descriptor=self.setup_boundary()
        from tools import thumb_calls
        def check(image,spec):
            self.assertIs(image,retail)
            self.assertEqual(set(spec),{'symbols','external_functions'})
            self.assertEqual(spec['external_functions'],calls.EXTERNAL_FUNCTIONS)
            self.assertEqual(set(spec['external_functions']),set(calls.EXTERNAL_FUNCTIONS))
            self.assertEqual(len(spec['external_functions']),6)
            return copy.deepcopy(spec['external_functions'])
        with patch.object(rg,'_elf_identity'),patch.object(ng,'describe_global',return_value=descriptor),patch.object(thumb_calls,'retail_bindings',side_effect=check) as checker,patch.object(rg,'_inventory_tables',side_effect=ReachedInventory):
            with self.assertRaisesRegex(ValueError,'every pinned ordered DSO'):rg.inventory(retail,[obj],[],profile=rg.RACE_RESET_PROFILE)
            self.assertEqual(checker.call_count,1)

    def test_silent_empty_binding_result_is_rejected(self):
        obj,retail,descriptor=self.setup_boundary()
        from tools import thumb_calls
        with patch.object(rg,'_elf_identity'),patch.object(ng,'describe_global',return_value=descriptor),patch.object(thumb_calls,'retail_bindings',return_value={}),patch.object(rg,'_inventory_tables') as later:
            with self.assertRaisesRegex(ValueError,'six verified retail helpers'):
                rg.inventory(retail,[obj],[],profile=rg.RACE_RESET_PROFILE)
            later.assert_not_called()

    def test_actual_binding_validator_rejects_changed_helper_body(self):
        obj,_,descriptor=self.setup_boundary()
        # Original first dependency's full metadata/extent, but deliberately
        # altered bytes: the real canonical binding verifier must reject it.
        name,entry=next(iter(calls.EXTERNAL_FUNCTIONS.items()))
        address=int(entry['address'],0)
        retail=ElfFile('synthetic-retail',bytes(entry['size']),sections=[
            Section(0,'',0,0,0,0,0,0,0,0,0),
            Section(1,'.text',1,6,address&~1,0,entry['size'],0,0,4,0)],
            symbols=[Symbol('',0,0,0,0,0),Symbol(name,address,entry['size'],0x12,0,1)])
        with patch.object(rg,'_elf_identity'),patch.object(ng,'describe_global',return_value=descriptor),patch.object(rg,'_inventory_tables') as later:
            with self.assertRaisesRegex(ValueError,'external Thumb binding differs'):
                rg.inventory(retail,[obj],[],profile=rg.RACE_RESET_PROFILE)
            later.assert_not_called()

    def test_unknown_and_cross_profile_reject_ordinary_race_object(self):
        obj,retail,_=self.setup_boundary()
        with self.assertRaises(ValueError):rg.inventory(retail,[obj],[],profile='unknown')
        with patch.object(rg,'_elf_identity'):
            for profile in (rg.DRIVING_HUD_SHOW_PROFILE,rg.APPLICATION_INSTANCE_PROFILE):
                with self.subTest(profile=profile),self.assertRaises(ValueError):
                    rg.inventory(retail,[obj],[],profile=profile)

if __name__=='__main__':unittest.main()
