"""Retail-free profile isolation, replay and literal-context rejection fixtures.

Small table/DSO pins are test substitutions; actual retail/source pins are
additionally exercised by the preserved research smoke, not required by CI.
"""

import copy
from contextlib import ExitStack
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

from tools import retail_got as got, local_string_calls, thumb_calls
from tools.elf import Section
from tools.project import Relocation, digest
from test_retail_got import fixture as table_fixture
from test_local_string_calls import fixture as object_fixture


class LocalStringContextTests(unittest.TestCase):
    def setUp(self):
        self.retail, _, self.dso = table_fixture()
        self.obj, _, _ = object_fixture()
        self.obj.path = 'spawn.o'
        pool = self.obj.data[108:184]
        self.retail.data += pool
        self.retail.sections.append(Section(5,'.rodata',1,2,0x5b91cc,512,76,0,0,4,0))
        original_relocations = got.relocations
        patches = [patch.object(got,'RETAIL_SHA256',digest(self.retail.data)),
                   patch.object(got,'DSO_PINS',(('test.so',digest(self.dso.data)),)),
                   patch.object(got,'relocations',side_effect=lambda e:
                       iter(e.test_relocations) if hasattr(e,'test_relocations') else original_relocations(e)),
                   patch.object(thumb_calls,'retail_bindings',return_value=copy.deepcopy(local_string_calls.FUNCTION_PINS))]
        self.helper_check = patches[-1].start()
        self.addCleanup(patches[-1].stop)
        for p in patches[:-1]:
            p.start(); self.addCleanup(p.stop)

    def inventory(self):
        return got.inventory(self.retail,[self.obj],[self.dso],profile=got.LOCAL_STRING_PROFILE)

    def fixture_pins(self, stack):
        manifest = self.inventory()
        sources = got._render_sources(manifest)
        source_pins = {key:digest(text.encode('ascii')) for key,(_,text) in sources.items()}
        tables = {name:{key:value for key,value in manifest[name].items() if key!='relocations'}
                  for name in ('got','plt')}
        stack.enter_context(patch.object(got,'LOCAL_STRING_CONTEXT_SHA256',manifest['context_sha256']))
        stack.enter_context(patch.object(got,'LOCAL_STRING_SOURCE_PINS',source_pins))
        stack.enter_context(patch.object(got,'TABLE_PINS',tables))
        return manifest

    def test_live_derives_descriptor_validates_object_and_helper_pins(self):
        before=copy.deepcopy((self.retail.data,self.obj))
        manifest=self.inventory()
        self.assertEqual(manifest['profile'],'miami-local-string-v1')
        self.assertEqual(manifest['local_strings'],got.LOCAL_STRINGS)
        self.assertEqual(manifest['external_globals'],{})
        self.assertEqual(manifest['context_sha256'],got.context_digest(manifest,profile=got.LOCAL_STRING_PROFILE))
        self.assertNotEqual(manifest['context_sha256'],got.context_digest(manifest))
        self.assertEqual((self.retail.data,self.obj),before)
        self.helper_check.assert_called_once_with(self.retail,{
            'symbols':{local_string_calls.SELECTED:{'kind':'code'}},
            'external_functions':local_string_calls.FUNCTION_PINS})
        manifest['local_strings']['.LC0']['size']=0
        self.assertEqual(got.LOCAL_STRINGS['.LC0']['size'],76)

    def test_new_replay_needs_no_retail_and_regenerates_identical_sources(self):
        with tempfile.TemporaryDirectory() as folder, ExitStack() as stack:
            self.fixture_pins(stack)
            record=got.generate_context(self.retail,[self.obj],[self.dso],Path(folder)/'live',
                                        profile=got.LOCAL_STRING_PROFILE)
            self.helper_check.reset_mock()
            with patch.object(got,'inventory',side_effect=AssertionError('no retail access')):
                replay=got.generate_recorded_context(record,[self.obj],[self.dso],Path(folder)/'replay',
                                                     profile=got.LOCAL_STRING_PROFILE)
            self.helper_check.assert_not_called()
            self.assertEqual(replay,record)
            for item in record['artifacts'].values():
                self.assertEqual((Path(folder)/'live'/item['path']).read_bytes(),
                                 (Path(folder)/'replay'/item['path']).read_bytes())

    def test_unknown_and_cross_profile_requests_reject(self):
        for profile in ('',None,'vehicle','spawnpoint_read_local_string_v1'):
            with self.subTest(profile=profile),self.assertRaises(ValueError):
                got.inventory(self.retail,[self.obj],[self.dso],profile=profile)
            with self.assertRaises(ValueError):
                got.context_digest({},profile=profile)
        with tempfile.TemporaryDirectory() as folder,ExitStack() as stack:
            self.fixture_pins(stack)
            record=got.generate_context(self.retail,[self.obj],[self.dso],Path(folder)/'live',profile=got.LOCAL_STRING_PROFILE)
            with self.assertRaises(ValueError):
                got.generate_recorded_context(record,[self.obj],[self.dso],Path(folder)/'wrong-default')
            record['profile']=got.PROFILE
            with self.assertRaises(ValueError):
                got.generate_recorded_context(record,[self.obj],[self.dso],Path(folder)/'wrong-new',profile=got.LOCAL_STRING_PROFILE)

    def test_default_inventory_digest_and_sources_remain_legacy(self):
        retail,selected,dso=table_fixture()
        with patch.object(got,'RETAIL_SHA256',digest(retail.data)):
            manifest=got.inventory(retail,[selected],[dso])
        self.assertEqual(manifest['profile'],got.PROFILE)
        self.assertNotIn('local_strings',manifest)
        expected=digest(json.dumps({k:manifest[k] for k in got.CONTEXT_KEYS},
                                  sort_keys=True,separators=(',',':')).encode('ascii'))
        self.assertEqual(got.context_digest(manifest),expected)
        self.assertEqual(got.CONTEXT_SHA256,'e7f2668a3c779c07b65a3d15d18abd47a671cb0f4bbc7bb18261732ae8e85e62')
        self.assertEqual(got.SOURCE_PINS['early_metadata'],'846d448b9528ed0ea0c1c1e56296088730bd8c8cfabc6178d34f86e68a6c71e2')

    def test_live_rejects_wrong_object_or_multiple_objects(self):
        self.obj.data=self.obj.data[:108]+b'x'+self.obj.data[109:]
        with self.assertRaises(ValueError):self.inventory()
        self.obj,_,_=object_fixture()
        with self.assertRaises(ValueError):
            got.inventory(self.retail,[self.obj,self.obj],[self.dso],profile=got.LOCAL_STRING_PROFILE)

    def test_live_rejects_literal_hash_flags_overlap_and_relocation(self):
        for field,value in [('sh_flags',3),('sh_flags',6),('sh_type',8),('sh_size',75),('sh_addr',0x5b91cd)]:
            with self.subTest(field=field,value=value):
                old=getattr(self.retail.sections[5],field)
                setattr(self.retail.sections[5],field,value)
                with self.assertRaises(ValueError):self.inventory()
                setattr(self.retail.sections[5],field,old)
        self.retail.sections.append(Section(6,'.alias',1,2,0x5b91cc,512,76,0,0,4,0))
        with self.assertRaises(ValueError):self.inventory()
        self.retail.sections.pop()
        self.retail.test_relocations.append(Relocation('.rel.dyn','.dynsym',None,0x5b91cc,23,0,None))
        with self.assertRaises(ValueError):self.inventory()

    def test_live_rejects_changed_helpers_or_retail_hash(self):
        self.helper_check.side_effect=ValueError('changed helper bytes')
        with self.assertRaisesRegex(ValueError,'changed helper'):self.inventory()
        self.helper_check.side_effect=None
        self.retail.data=self.retail.data[:-1]+b'x'
        with self.assertRaises(ValueError):self.inventory()

    def test_replay_rejects_descriptor_context_source_input_and_schema_changes(self):
        with tempfile.TemporaryDirectory() as folder,ExitStack() as stack:
            self.fixture_pins(stack)
            record=got.generate_context(self.retail,[self.obj],[self.dso],Path(folder)/'live',profile=got.LOCAL_STRING_PROFILE)
            mutations={
                'literal_address':lambda r:r['local_strings']['.LC0'].__setitem__('address','0x5b9218'),
                'literal_size':lambda r:r['local_strings']['.LC0'].__setitem__('size',75),
                'literal_hash':lambda r:r['local_strings']['.LC0'].__setitem__('sha256','0'*64),
                'literal_offset':lambda r:r['local_strings']['.LC0'].__setitem__('input_offset',1),
                'literal_flags':lambda r:r['local_strings']['.LC0'].__setitem__('flags',51),
                'literal_alias':lambda r:r['local_strings'].__setitem__('other',r['local_strings']['.LC0']),
                'literal_reloc':lambda r:r['local_strings']['.LC0'].__setitem__('relocations',[{}]),
                'extra_field':lambda r:r.__setitem__('arbitrary_policy',True),
                'context_row':lambda r:r['context_symbols'][0].__setitem__(1,'0x1234'),
                'source_pin':lambda r:r['artifacts']['early_metadata'].__setitem__('sha256','0'*64),
                'object_pin':lambda r:r['selected_objects'][0].__setitem__('sha256','0'*64),
                'dso_pin':lambda r:r['dsos'][0].__setitem__('sha256','0'*64),
                'credit':lambda r:r['credit'].__setitem__('data_bytes',76),
                'options':lambda r:r['build_hints']['link_flags'].append('--no-check-sections'),
            }
            for label,mutate in mutations.items():
                with self.subTest(label=label):
                    trial=copy.deepcopy(record);mutate(trial)
                    destination=Path(folder)/label
                    with self.assertRaises(ValueError):
                        got.generate_recorded_context(trial,[self.obj],[self.dso],destination,profile=got.LOCAL_STRING_PROFILE)
                    self.assertFalse(destination.exists())

    def test_replay_validates_actual_object_bytes_even_with_self_asserted_hash(self):
        with tempfile.TemporaryDirectory() as folder,ExitStack() as stack:
            self.fixture_pins(stack)
            record=got.generate_context(self.retail,[self.obj],[self.dso],Path(folder)/'live',profile=got.LOCAL_STRING_PROFILE)
            self.obj.data=self.obj.data[:100]+b'\x40'+self.obj.data[101:]
            record['selected_objects'][0]['sha256']=digest(self.obj.data)
            with self.assertRaises(ValueError):
                got.generate_recorded_context(record,[self.obj],[self.dso],Path(folder)/'bad',profile=got.LOCAL_STRING_PROFILE)
            self.assertFalse((Path(folder)/'bad').exists())


if __name__=='__main__':
    unittest.main()
