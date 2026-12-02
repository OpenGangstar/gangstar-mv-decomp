"""Pure Vehicle context inventory/replay isolation and mutation fixtures."""

import copy
from contextlib import ExitStack
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

from tools import retail_got as got, local_string_calls, thumb_calls
from tools.elf import Section
from tools.project import Relocation, digest
from test_retail_got import fixture as table_fixture
from test_vehicle_string_calls import fixture as vehicle_fixture
from test_local_string_calls import fixture as spawn_fixture


class VehicleStringContextTests(unittest.TestCase):
    def setUp(self):
        self.retail,_,self.dso=table_fixture()
        self.obj,_,_=vehicle_fixture();self.obj.path='structs-vehicle-read.o'
        self.retail.data+=self.obj.data[464:532]
        self.retail.sections.append(Section(5,'.rodata',1,2,0x5b9218,512,68,0,0,4,0))
        original=got.relocations
        patches=[patch.object(got,'RETAIL_SHA256',digest(self.retail.data)),
            patch.object(got,'DSO_PINS',(('test.so',digest(self.dso.data)),)),
            patch.object(got,'relocations',side_effect=lambda e:
                iter(e.test_relocations) if hasattr(e,'test_relocations') else original(e)),
            patch.object(thumb_calls,'retail_bindings',return_value=copy.deepcopy(local_string_calls.VEHICLE_FUNCTION_PINS))]
        self.helper_check=patches[-1].start();self.addCleanup(patches[-1].stop)
        for p in patches[:-1]:p.start();self.addCleanup(p.stop)

    def inventory(self):
        return got.inventory(self.retail,[self.obj],[self.dso],profile=got.VEHICLE_LOCAL_STRING_PROFILE)

    def fixture_pins(self,stack):
        m=self.inventory()
        sources=got._render_sources(m)
        pins={k:digest(text.encode('ascii')) for k,(_,text) in sources.items()}
        tables={name:{k:v for k,v in m[name].items() if k!='relocations'} for name in ('got','plt')}
        stack.enter_context(patch.object(got,'VEHICLE_LOCAL_STRING_CONTEXT_SHA256',m['context_sha256']))
        stack.enter_context(patch.object(got,'VEHICLE_LOCAL_STRING_SOURCE_PINS',pins))
        stack.enter_context(patch.object(got,'TABLE_PINS',tables))

    def generate(self,destination):
        return got.generate_context(self.retail,[self.obj],[self.dso],destination,
                                    profile=got.VEHICLE_LOCAL_STRING_PROFILE)

    def replay(self,m,destination):
        return got.generate_recorded_context(m,[self.obj],[self.dso],destination,
                                             profile=got.VEHICLE_LOCAL_STRING_PROFILE)

    def test_live_derives_pool_string_padding_and_six_helper_pins(self):
        m=self.inventory()
        self.assertEqual(m['local_strings'],got.VEHICLE_LOCAL_STRINGS)
        self.assertEqual(m['local_strings']['.LC0']['size'],68)
        self.assertEqual(m['local_strings']['.LC0']['string_size'],66)
        self.assertEqual(m['local_strings']['.LC0']['padding_hex'],'0000')
        self.assertEqual(m['context_sha256'],got.context_digest(m,profile=got.VEHICLE_LOCAL_STRING_PROFILE))
        self.helper_check.assert_called_once_with(self.retail,{
            'symbols':{local_string_calls.VEHICLE_SELECTED:{'kind':'code'}},
            'external_functions':local_string_calls.VEHICLE_FUNCTION_PINS})
        m['local_strings']['.LC0']['size']=0
        self.assertEqual(got.VEHICLE_LOCAL_STRINGS['.LC0']['size'],68)

    def test_replay_without_retail_regenerates_identical_sources(self):
        with tempfile.TemporaryDirectory() as folder,ExitStack() as stack:
            self.fixture_pins(stack)
            record=self.generate(Path(folder)/'live');self.helper_check.reset_mock()
            with patch.object(got,'inventory',side_effect=AssertionError('retail forbidden')):
                replay=self.replay(record,Path(folder)/'replay')
            self.helper_check.assert_not_called()
            self.assertEqual(record,replay)
            for item in record['artifacts'].values():
                self.assertEqual((Path(folder)/'live'/item['path']).read_bytes(),
                                 (Path(folder)/'replay'/item['path']).read_bytes())

    def test_unknown_profiles_and_wrong_selected_reader_or_record_reject(self):
        for profile in ('vehicle','vehicle_read_local_string_v1',None,{}):
            with self.assertRaises(ValueError):
                got.inventory(self.retail,[self.obj],[self.dso],profile=profile)
        spawn,_,_=spawn_fixture()
        with self.assertRaises(ValueError):
            got.inventory(self.retail,[spawn],[self.dso],profile=got.VEHICLE_LOCAL_STRING_PROFILE)
        with self.assertRaises(ValueError):
            got.inventory(self.retail,[self.obj],[self.dso],profile=got.LOCAL_STRING_PROFILE)
        with tempfile.TemporaryDirectory() as folder,ExitStack() as stack:
            self.fixture_pins(stack);record=self.generate(Path(folder)/'live')
            for profile in (got.PROFILE,got.LOCAL_STRING_PROFILE):
                with self.assertRaises(ValueError):
                    got.generate_recorded_context(record,[self.obj],[self.dso],Path(folder)/'bad',profile=profile)

    def test_literal_raw_string_or_padding_changes_reject_independently_of_whole_image_pin(self):
        for offset in (512,530,576,577,578,579):
            with self.subTest(offset=offset):
                original=self.retail.data
                raw=bytearray(original);raw[offset]^=1;self.retail.data=bytes(raw)
                with patch.object(got,'RETAIL_SHA256',digest(self.retail.data)):
                    with self.assertRaises(ValueError):self.inventory()
                self.retail.data=original

    def test_literal_requires_progbits_allocation_readonly_full_span_without_holes_or_relocations(self):
        for field,value in (('sh_type',3),('sh_type',8),('sh_flags',0),('sh_flags',3),
            ('sh_flags',6),('sh_size',66),('sh_addr',0x5b9219)):
            with self.subTest(field=field,value=value):
                old=getattr(self.retail.sections[5],field);setattr(self.retail.sections[5],field,value)
                with self.assertRaises(ValueError):self.inventory()
                setattr(self.retail.sections[5],field,old)
        self.retail.sections.append(Section(6,'.alias',1,2,0x5b9258,576,4,0,0,4,0))
        with self.assertRaises(ValueError):self.inventory()
        self.retail.sections.pop()
        for address in (0x5b9216,0x5b9218,0x5b9258):
            self.retail.test_relocations.append(Relocation('.rel.dyn','.dynsym',None,address,23,0,None))
            with self.assertRaises(ValueError):self.inventory()
            self.retail.test_relocations.pop()

    def test_fixed_new_source_recipe_and_helper_validation_fail_before_writing(self):
        self.helper_check.side_effect=ValueError('retail helper differs')
        with self.assertRaisesRegex(ValueError,'retail helper differs'):self.inventory()
        self.helper_check.side_effect=None
        with tempfile.TemporaryDirectory() as folder,ExitStack() as stack:
            self.fixture_pins(stack)
            pins=dict(got.VEHICLE_LOCAL_STRING_SOURCE_PINS);pins['early_metadata']='0'*64
            with patch.object(got,'VEHICLE_LOCAL_STRING_SOURCE_PINS',pins),self.assertRaises(ValueError):
                self.generate(Path(folder)/'wrong')
            self.assertFalse((Path(folder)/'wrong').exists())

    def test_record_descriptor_metadata_source_input_options_and_credit_mutations_reject(self):
        with tempfile.TemporaryDirectory() as folder,ExitStack() as stack:
            self.fixture_pins(stack);record=self.generate(Path(folder)/'live')
            mutations={
                'padding_hex':lambda r:r['local_strings']['.LC0'].__setitem__('padding_hex','ffff'),
                'padding_size':lambda r:r['local_strings']['.LC0'].__setitem__('padding_size',0),
                'string_size':lambda r:r['local_strings']['.LC0'].__setitem__('string_size',68),
                'string_hash':lambda r:r['local_strings']['.LC0'].__setitem__('string_sha256','0'*64),
                'pool_hash':lambda r:r['local_strings']['.LC0'].__setitem__('sha256','0'*64),
                'address':lambda r:r['local_strings']['.LC0'].__setitem__('address','0x5b921a'),
                'source':lambda r:r['artifacts']['early_metadata'].__setitem__('sha256','0'*64),
                'context':lambda r:r['context_symbols'][0].__setitem__(1,'0x1234'),
                'selected':lambda r:r['selected_objects'][0].__setitem__('sha256','0'*64),
                'dso':lambda r:r['dsos'][0].__setitem__('sha256','0'*64),
                'policy':lambda r:r['build_hints']['link_flags'].append('--no-check-sections'),
                'extra':lambda r:r.__setitem__('arbitrary',True),
                'credit_data':lambda r:r['credit'].__setitem__('data_bytes',68),
                'credit_bool':lambda r:r['credit'].__setitem__('data_bytes',False),
                'credit_float':lambda r:r['credit'].__setitem__('data_bytes',0.0)}
            for label,mutate in mutations.items():
                with self.subTest(label=label):
                    trial=copy.deepcopy(record);mutate(trial)
                    destination=Path(folder)/label
                    with self.assertRaises(ValueError):self.replay(trial,destination)
                    self.assertFalse(destination.exists())

    def test_self_asserted_object_hash_does_not_allow_changed_calls_pool_or_padding(self):
        with tempfile.TemporaryDirectory() as folder,ExitStack() as stack:
            self.fixture_pins(stack);record=self.generate(Path(folder)/'live')
            for offset in (6,456,464,530,531):
                old=self.obj.data;raw=bytearray(old);raw[offset]^=1;self.obj.data=bytes(raw)
                trial=copy.deepcopy(record);trial['selected_objects'][0]['sha256']=digest(self.obj.data)
                with self.assertRaises(ValueError):self.replay(trial,Path(folder)/'bad')
                self.obj.data=old

    def test_previous_fixed_constants_are_unchanged(self):
        self.assertEqual(got.PROFILE,'miami-got-v1')
        self.assertEqual(got.CONTEXT_SHA256,'e7f2668a3c779c07b65a3d15d18abd47a671cb0f4bbc7bb18261732ae8e85e62')
        self.assertEqual(got.LOCAL_STRING_PROFILE,'miami-local-string-v1')
        self.assertEqual(got.LOCAL_STRING_CONTEXT_SHA256,'572bf75b58297f056e56a731da6a3b252d6459dcc5c3734c3385c1868286ddd1')
        self.assertEqual(got.SOURCE_PINS['early_metadata'],'846d448b9528ed0ea0c1c1e56296088730bd8c8cfabc6178d34f86e68a6c71e2')
        self.assertEqual(got.LOCAL_STRING_SOURCE_PINS['early_metadata'],'fdb99c693783edd53a8bb2c96c98fe89656b61cc346f26cf69578f50358148df')


if __name__=='__main__':unittest.main()
