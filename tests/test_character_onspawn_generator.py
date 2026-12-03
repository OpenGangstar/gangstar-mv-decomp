"""Generator entry guards exercise actual retail helper checking without retail payload."""
import copy
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch
from tools import retail_got as rg, initialized_mutable_globals as ng
from tools import character_onspawn_calls as calls
from tools.elf import ElfFile, Section, Symbol
from tools.project import digest
from test_character_onspawn_calls import fixture

class ReachedInventory(Exception):pass

class CharacterOnSpawnGeneratorTests(unittest.TestCase):
    def replay_fixture(self):
        import json
        root=Path(__file__).resolve().parents[1]
        record=json.loads((root/'config/android-arm-character-onspawn-context.json').read_text())
        obj,*_=fixture();obj.path='character-onspawn.o'
        record['selected_objects']=[{'name':obj.path,'sha256':digest(obj.data),'definitions':[calls.SELECTED]}]
        dsos=[]
        for row in record['dsos']:
            elf=ElfFile(row['name'],bytes(row['size']),e_type=3,e_machine=40,e_flags=0x05000000)
            elf.soname=lambda name=row['name']:name;dsos.append(elf)
        return record,obj,dsos

    def test_closed_typed_replay_rejects_payload_credit_and_nested_numeric_coercions(self):
        record,obj,dsos=self.replay_fixture()
        changes=[lambda r:r['credit'].__setitem__('code_bytes',False),
                 lambda r:r['credit'].__setitem__('data_bytes',0.0),
                 lambda r:r.__setitem__('local_strings',{}),
                 lambda r:r['external_globals'][ng.GLOBAL].__setitem__('binding',True),
                 lambda r:r['external_globals'][ng.GLOBAL]['storage'].__setitem__('payload','ff00'),
                 lambda r:r['dsos'][0].__setitem__('size',float(r['dsos'][0]['size'])),
                 lambda r:r['artifacts']['early_metadata'].__setitem__('size',float(r['artifacts']['early_metadata']['size']))]
        with tempfile.TemporaryDirectory() as tmp,patch.object(rg,'_elf_identity'):
            for index,change in enumerate(changes):
                candidate=copy.deepcopy(record);change(candidate)
                with self.subTest(index=index),self.assertRaises(ValueError):
                    rg.generate_recorded_context(candidate,[obj],dsos,Path(tmp)/str(index),profile=rg.CHARACTER_ONSPAWN_PROFILE)

    def setup_boundary(self):
        obj,*_=fixture();obj.path='character-onspawn.o'
        retail=ElfFile('synthetic-retail',b'')
        descriptor=ng._descriptor()
        return obj,retail,descriptor

    def test_full_spec_all_one_helpers_are_mandatory(self):
        obj,retail,descriptor=self.setup_boundary()
        from tools import thumb_calls
        def check(image,spec):
            self.assertIs(image,retail)
            self.assertEqual(set(spec),{'symbols','external_functions'})
            self.assertEqual(spec['external_functions'],calls.EXTERNAL_FUNCTIONS)
            self.assertEqual(set(spec['external_functions']),set(calls.EXTERNAL_FUNCTIONS))
            self.assertEqual(len(spec['external_functions']),1)
            return copy.deepcopy(spec['external_functions'])
        with patch.object(rg,'_elf_identity'),patch.object(ng,'describe_global',return_value=descriptor),patch.object(thumb_calls,'retail_bindings',side_effect=check) as checker,patch.object(rg,'_inventory_tables',side_effect=ReachedInventory):
            with self.assertRaisesRegex(ValueError,'every pinned ordered DSO'):rg.inventory(retail,[obj],[],profile=rg.CHARACTER_ONSPAWN_PROFILE)
            self.assertEqual(checker.call_count,1)

    def test_silent_empty_binding_result_is_rejected(self):
        obj,retail,descriptor=self.setup_boundary()
        from tools import thumb_calls
        with patch.object(rg,'_elf_identity'),patch.object(ng,'describe_global',return_value=descriptor),patch.object(thumb_calls,'retail_bindings',return_value={}),patch.object(rg,'_inventory_tables') as later:
            with self.assertRaisesRegex(ValueError,'one complete verified retail helper'):
                rg.inventory(retail,[obj],[],profile=rg.CHARACTER_ONSPAWN_PROFILE)
            later.assert_not_called()

    def test_actual_binding_validator_rejects_changed_first_helper_body(self):
        obj,_,descriptor=self.setup_boundary()
        # Original first dependency's full metadata/extent, but deliberately
        # altered bytes: the real canonical binding verifier must reject it.
        name,entry=next(iter(calls.EXTERNAL_FUNCTIONS.items()))
        address=int(entry['address'],0)
        retail=ElfFile('synthetic-retail',bytes(entry['size']+20),sections=[
            Section(0,'',0,0,0,0,0,0,0,0,0),
            Section(1,'.text',1,6,address-20,0,entry['size']+20,0,0,4,0)],
            symbols=[Symbol('',0,0,0,0,0),Symbol(name,address,entry['size'],0x12,0,1)])
        with patch.object(rg,'_elf_identity'),patch.object(ng,'describe_global',return_value=descriptor),patch.object(rg,'_inventory_tables') as later:
            with self.assertRaisesRegex(ValueError,'external Thumb binding differs'):
                rg.inventory(retail,[obj],[],profile=rg.CHARACTER_ONSPAWN_PROFILE)
            later.assert_not_called()

    def test_noncanonical_recorded_tool_prefix_rejected_before_inputs(self):
        with tempfile.TemporaryDirectory() as tmp:
            for prefix in ("custom-", None, False):
                with self.subTest(prefix=prefix),self.assertRaises(ValueError):
                    rg.generate_context(None,[],[],Path(tmp)/'live',profile=rg.CHARACTER_ONSPAWN_PROFILE,tool_prefix=prefix)
                with self.subTest(prefix=prefix),self.assertRaises(ValueError):
                    rg.generate_recorded_context({},[],[],Path(tmp)/'replay',profile=rg.CHARACTER_ONSPAWN_PROFILE,tool_prefix=prefix)
    def test_new_profile_writer_is_canonical_lf(self):
        import json
        record={'schema_version':1,'profile':rg.CHARACTER_ONSPAWN_PROFILE}
        with tempfile.TemporaryDirectory() as tmp:
            root=Path(tmp);rg._write_follow_camera_sources(record,{'sample':('sample.s','name\n')},root,'arm-eabi-')
            raw=(root/'context-manifest.json').read_bytes();self.assertNotIn(b'\r',raw);self.assertTrue(raw.endswith(b'\n'));self.assertFalse(raw.endswith(b'\n\n'))
            self.assertEqual(json.loads(raw),record);self.assertEqual((root/'sample.s').read_bytes(),b'name\n')
    def test_retail_free_replay_actual_metadata_rendering_without_game_binary(self):
        import json
        from tools.elf import ET_REL,ET_DYN
        from tools.project import digest
        root=Path(__file__).resolve().parents[1]
        record=json.loads((root/'config/android-arm-character-onspawn-context.json').read_text())
        obj,*_=fixture();obj.path='character-onspawn.o'
        record['selected_objects']=[{'name':obj.path,'sha256':digest(obj.data),'definitions':[calls.SELECTED]}]
        dsos=[]
        for row in record['dsos']:
            elf=ElfFile(row['name'],bytes(row['size']),e_type=ET_DYN,e_machine=40,e_flags=0x05000000)
            elf.soname=lambda name=row['name']:name;dsos.append(elf)
        before=copy.deepcopy(record)
        # Synthetic DSO headers/payloads do not stand in for real DSO identity;
        # this fixture isolates the record/render boundary after that validator.
        with tempfile.TemporaryDirectory() as tmp,patch.object(rg,'_elf_identity') as identity:
            replay=rg.generate_recorded_context(record,[obj],dsos,Path(tmp),profile=rg.CHARACTER_ONSPAWN_PROFILE)
            self.assertEqual(record,before);self.assertEqual(replay['context_sha256'],rg.CHARACTER_ONSPAWN_CONTEXT_SHA256)
            for key,item in replay['artifacts'].items():self.assertEqual(digest((Path(tmp)/item['path']).read_bytes()),rg.CHARACTER_ONSPAWN_SOURCE_PINS[key])
            checked=[call.args[2] for call in identity.call_args_list if len(call.args)>2]
            self.assertEqual(checked,[pin for _,pin in rg.DSO_PINS])
    def test_unknown_and_cross_profile_reject_ordinary_follow_object(self):
        obj,retail,_=self.setup_boundary()
        with self.assertRaises(ValueError):rg.inventory(retail,[obj],[],profile='unknown')
        with patch.object(rg,'_elf_identity'):
            for profile in (rg.DRIVING_HUD_SHOW_PROFILE,rg.APPLICATION_INSTANCE_PROFILE):
                with self.subTest(profile=profile),self.assertRaises(ValueError):
                    rg.inventory(retail,[obj],[],profile=profile)

if __name__=='__main__':unittest.main()
