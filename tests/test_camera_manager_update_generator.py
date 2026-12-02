"""Generator entry guards exercise actual retail helper checking without retail payload."""
import copy
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch
from tools import retail_got as rg, nobits_globals as ng
from tools import camera_manager_update_calls as calls
from tools.elf import ElfFile, Section, Symbol
from tools.project import digest
from test_camera_manager_update_calls import fixture

class ReachedInventory(Exception):pass

class CameraManagerUpdateGeneratorTests(unittest.TestCase):
    def setup_boundary(self):
        obj,*_=fixture();obj.path='camera-manager-update.o'
        retail=ElfFile('synthetic-retail',b'')
        descriptor=ng._descriptor(ng._PLAYER_REGISTERED)
        return obj,retail,descriptor

    def test_full_spec_all_eighteen_helpers_are_mandatory(self):
        obj,retail,descriptor=self.setup_boundary()
        from tools import thumb_calls
        def check(image,spec):
            self.assertIs(image,retail)
            self.assertEqual(set(spec),{'symbols','external_functions'})
            self.assertEqual(spec['external_functions'],calls.EXTERNAL_FUNCTIONS)
            self.assertEqual(set(spec['external_functions']),set(calls.EXTERNAL_FUNCTIONS))
            self.assertEqual(len(spec['external_functions']),18)
            return copy.deepcopy(spec['external_functions'])
        with patch.object(rg,'_elf_identity'),patch.object(ng,'describe_global',return_value=descriptor),patch.object(thumb_calls,'retail_bindings',side_effect=check) as checker,patch.object(rg,'_inventory_tables',side_effect=ReachedInventory):
            with self.assertRaisesRegex(ValueError,'every pinned ordered DSO'):rg.inventory(retail,[obj],[],profile=rg.CAMERA_MANAGER_UPDATE_PROFILE)
            self.assertEqual(checker.call_count,1)

    def test_silent_empty_binding_result_is_rejected(self):
        obj,retail,descriptor=self.setup_boundary()
        from tools import thumb_calls
        with patch.object(rg,'_elf_identity'),patch.object(ng,'describe_global',return_value=descriptor),patch.object(thumb_calls,'retail_bindings',return_value={}),patch.object(rg,'_inventory_tables') as later:
            with self.assertRaisesRegex(ValueError,'all eighteen verified retail helpers'):
                rg.inventory(retail,[obj],[],profile=rg.CAMERA_MANAGER_UPDATE_PROFILE)
            later.assert_not_called()

    def test_actual_binding_validator_rejects_changed_first_helper_body(self):
        obj,_,descriptor=self.setup_boundary()
        # Original first dependency's full metadata/extent, but deliberately
        # altered bytes: the real canonical binding verifier must reject it.
        name,entry=next(iter(calls.EXTERNAL_FUNCTIONS.items()))
        address=int(entry['address'],0)
        retail=ElfFile('synthetic-retail',bytes(entry['size']+20),sections=[
            Section(0,'',0,0,0,0,0,0,0,0,0),
            Section(1,'.plt',1,6,address-20,0,entry['size']+20,0,0,4,0)],
            symbols=[Symbol('',0,0,0,0,0),Symbol(name,address,entry['size'],0x12,0,1)])
        with patch.object(rg,'_elf_identity'),patch.object(ng,'describe_global',return_value=descriptor),patch.object(rg,'_inventory_tables') as later:
            with self.assertRaisesRegex(ValueError,'ARM PLT entry hash differs'):
                rg.inventory(retail,[obj],[],profile=rg.CAMERA_MANAGER_UPDATE_PROFILE)
            later.assert_not_called()

    def test_noncanonical_recorded_tool_prefix_rejected_before_inputs(self):
        with tempfile.TemporaryDirectory() as tmp:
            for prefix in ("custom-", None, False):
                with self.subTest(prefix=prefix),self.assertRaises(ValueError):
                    rg.generate_context(None,[],[],Path(tmp)/'live',profile=rg.CAMERA_MANAGER_UPDATE_PROFILE,tool_prefix=prefix)
                with self.subTest(prefix=prefix),self.assertRaises(ValueError):
                    rg.generate_recorded_context({},[],[],Path(tmp)/'replay',profile=rg.CAMERA_MANAGER_UPDATE_PROFILE,tool_prefix=prefix)
    def test_new_profile_writer_is_canonical_lf(self):
        import json
        record={'schema_version':1,'profile':rg.CAMERA_MANAGER_UPDATE_PROFILE}
        with tempfile.TemporaryDirectory() as tmp:
            root=Path(tmp);rg._write_follow_camera_sources(record,{'sample':('sample.s','name\n')},root,'arm-eabi-')
            raw=(root/'context-manifest.json').read_bytes();self.assertNotIn(b'\r',raw);self.assertTrue(raw.endswith(b'\n'));self.assertFalse(raw.endswith(b'\n\n'))
            self.assertEqual(json.loads(raw),record);self.assertEqual((root/'sample.s').read_bytes(),b'name\n')
    def test_retail_free_replay_actual_metadata_rendering_without_game_binary(self):
        import json
        from tools.elf import ET_REL,ET_DYN
        from tools.project import digest
        root=Path(__file__).resolve().parents[1]
        record=json.loads((root/'config/android-arm-camera-manager-update-context.json').read_text())
        obj,*_=fixture();obj.path='camera-manager-update.o'
        record['selected_objects']=[{'name':obj.path,'sha256':digest(obj.data),'definitions':[calls.SELECTED]}]
        dsos=[]
        for row in record['dsos']:
            elf=ElfFile(row['name'],bytes(row['size']),e_type=ET_DYN,e_machine=40,e_flags=0x05000000)
            elf.soname=lambda name=row['name']:name;dsos.append(elf)
        before=copy.deepcopy(record)
        # Synthetic DSO headers/payloads do not stand in for real DSO identity;
        # this fixture isolates the record/render boundary after that validator.
        with tempfile.TemporaryDirectory() as tmp,patch.object(rg,'_elf_identity') as identity:
            replay=rg.generate_recorded_context(record,[obj],dsos,Path(tmp),profile=rg.CAMERA_MANAGER_UPDATE_PROFILE)
            self.assertEqual(record,before);self.assertEqual(replay['context_sha256'],rg.CAMERA_MANAGER_UPDATE_CONTEXT_SHA256)
            for key,item in replay['artifacts'].items():self.assertEqual(digest((Path(tmp)/item['path']).read_bytes()),rg.CAMERA_MANAGER_UPDATE_SOURCE_PINS[key])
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
