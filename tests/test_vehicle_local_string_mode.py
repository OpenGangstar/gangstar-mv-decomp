"""Pure build-dispatch and retail literal checks for the closed Vehicle mode."""
import copy
import json
import struct
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from tools import build, got_context, retail_got
from tools.elf import ElfFile, Section
from tools.local_string_calls import VEHICLE_FUNCTION_PINS, VEHICLE_SELECTED, FUNCTION_PINS as SPAWN_FUNCTION_PINS
from tools.project import digest


class VehicleLocalStringModeTests(unittest.TestCase):
    def setUp(self):
        directory=tempfile.TemporaryDirectory();self.addCleanup(directory.cleanup)
        self.root=Path(directory.name);self.path=self.root/'config/android-arm-vehicle-local-string-context.json'
        self.path.parent.mkdir()
        self.manifest={'schema_version':1,'profile':'miami-vehicle-local-string-v1',
            'retail':{'sha256':got_context.PROFILE['retail_sha256']},
            'credit':{'code_bytes':0,'data_bytes':0,'complete_units':0},
            'external_globals':{},'local_strings':copy.deepcopy(got_context.VEHICLE_LOCAL_STRING_PROFILE['local_strings'])}
        self.spec={'verification_mode':build.VEHICLE_LOCAL_STRING_MODE,
            'context':'config/android-arm-vehicle-local-string-context.json','external_globals':{},
            'symbols':{VEHICLE_SELECTED:{'kind':'code','address':'0x29df79'}},
            'external_functions':copy.deepcopy(VEHICLE_FUNCTION_PINS)}
        self.save()
        self.addCleanup(patch.stopall);patch.object(build,'ROOT',self.root).start()

    def save(self):
        self.path.write_text(json.dumps(self.manifest));self.spec['context_sha256']=digest(self.path.read_bytes())

    def record(self):
        return {'verification':'local_string_got_linked_code',
            'external_functions':copy.deepcopy(VEHICLE_FUNCTION_PINS),'external_globals':{},
            'context_sha256':self.spec['context_sha256'],'context_profile':'miami-vehicle-local-string-v1',
            'local_strings':copy.deepcopy(self.manifest['local_strings'])}

    def test_closed_mode_and_default_dispatch(self):
        self.assertEqual(build.verification_mode(self.spec),build.VEHICLE_LOCAL_STRING_MODE)
        self.assertEqual(build.verification_mode({}),'default')
        self.assertIn(build.VEHICLE_LOCAL_STRING_MODE,build.CONTEXT_MODES)
        self.assertEqual(build.got_manifest(self.spec),self.manifest)
        for mode in ('miami-vehicle-local-string-v1','other',False,None,{}):
            with self.subTest(mode=mode),self.assertRaises(ValueError):
                build.verification_mode({'verification_mode':mode})
        for key in ('context','context_sha256','external_globals','local_strings'):
            with self.subTest(key=key),self.assertRaises(ValueError):
                build.verification_mode({key:self.spec.get(key,{})})

    def test_config_has_no_caller_profile_or_literal_override(self):
        for key,value in [('context','../config/android-arm-vehicle-local-string-context.json'),
                          ('context','config/android-arm-got-context.json'),
                          ('context_sha256','0'*64),('external_globals',{'fake':{}}),
                          ('external_functions',{}),('symbols',{}),('local_strings',{})]:
            spec=copy.deepcopy(self.spec);spec[key]=value
            with self.subTest(key=key,value=value),self.assertRaises(ValueError):build.got_manifest(spec)
        for field,value in [('kind','data'),('address','0x29df78')]:
            spec=copy.deepcopy(self.spec);spec['symbols'][VEHICLE_SELECTED][field]=value
            with self.assertRaises(ValueError):build.got_manifest(spec)
        for field in ('address','size','sha256'):
            spec=copy.deepcopy(self.spec);entry=next(iter(spec['external_functions'].values()))
            entry[field]=1 if field=='size' else 'bad'
            with self.assertRaises(ValueError):build.got_manifest(spec)

    def test_cross_profile_and_literal_descriptor_rejected(self):
        for key,value in [('profile','miami-got-v1'),('external_globals',{'fake':{}}),
                          ('retail',{'sha256':'0'*64})]:
            original=copy.deepcopy(self.manifest);self.manifest[key]=value;self.save()
            with self.subTest(key=key),self.assertRaises(ValueError):build.got_manifest(self.spec)
            self.manifest=original
        for field in self.manifest['local_strings']['.LC0']:
            original=copy.deepcopy(self.manifest);self.manifest['local_strings']['.LC0'][field]=None;self.save()
            with self.subTest(field=field),self.assertRaises(ValueError):build.got_manifest(self.spec)
            self.manifest=original
        for field,value in [('input_offset',False),('entry_size',True)]:
            original=copy.deepcopy(self.manifest);self.manifest['local_strings']['.LC0'][field]=value;self.save()
            with self.subTest(field=field),self.assertRaises(ValueError):build.got_manifest(self.spec)
            self.manifest=original

    def test_context_credit_must_be_integer_zero(self):
        for field in ('code_bytes','data_bytes','complete_units'):
            for value in (1,False,0.0):
                original=copy.deepcopy(self.manifest);self.manifest['credit'][field]=value;self.save()
                with self.subTest(field=field,value=value),self.assertRaises(ValueError):build.got_manifest(self.spec)
                self.manifest=original

    def test_evidence_profiles_tags_and_owned_literal_are_not_interchangeable(self):
        record=self.record();self.assertEqual(build.validate_unit_record(self.spec,record),VEHICLE_FUNCTION_PINS)
        for field in ('verification','external_functions','external_globals','context_sha256','context_profile','local_strings'):
            trial=copy.deepcopy(record);trial.pop(field)
            with self.subTest(field=field),self.assertRaises(ValueError):build.validate_unit_record(self.spec,trial)
        for tag in ('linked_code','got_linked_code',None):
            trial=copy.deepcopy(record);trial['verification']=tag
            with self.assertRaises(ValueError):build.validate_unit_record(self.spec,trial)
        trial=copy.deepcopy(record);trial['local_strings']['.LC0']['input_offset']=False
        with self.assertRaises(ValueError):build.validate_unit_record(self.spec,trial)
        constructor=copy.deepcopy(self.spec);constructor['verification_mode']=build.GOT_MODE
        with self.assertRaises(ValueError):build.validate_unit_record(constructor,record)
        ordinary={'symbols':self.spec['symbols'],'external_functions':self.spec['external_functions']}
        with self.assertRaises(ValueError):build.validate_unit_record(ordinary,record)

    def retail_fixture(self):
        payload=b'x'*65+b'\0\0\0';assert len(payload)==68
        descriptor=copy.deepcopy(self.manifest['local_strings']['.LC0']);descriptor['sha256']=digest(payload);descriptor['string_sha256']=digest(payload[:66])
        profile=copy.deepcopy(got_context.VEHICLE_LOCAL_STRING_PROFILE);profile['local_strings']={'.LC0':descriptor}
        self.manifest['local_strings']=copy.deepcopy(profile['local_strings']);self.save()
        sections=[Section(0,'',0,0,0,0,0,0,0,0,0),
                  Section(1,'.rodata',1,2,0x5b9218,0,68,0,0,4,0)]
        elf=ElfFile('synthetic',payload,e_type=3,e_machine=40,e_flags=0x05000002,sections=sections,symbols=[])
        return elf,profile

    def check_retail(self,elf,profile):
        with patch.object(got_context,'VEHICLE_LOCAL_STRING_PROFILE',profile):
            return build.validate_got_retail(elf,self.spec)

    def test_independent_retail_literal_safety(self):
        elf,profile=self.retail_fixture();self.assertEqual(self.check_retail(elf,profile),self.manifest)
        for field,value in [('name','.data'),('sh_flags',3),('sh_flags',6),('sh_type',8),('sh_type',3),
                            ('sh_size',67),('sh_offset',1)]:
            elf,profile=self.retail_fixture();setattr(elf.sections[1],field,value)
            with self.subTest(field=field,value=value),self.assertRaises(ValueError):self.check_retail(elf,profile)
        for mutation in ('duplicate','hash','overlap','interior-nul','unterminated'):
            elf,profile=self.retail_fixture()
            if mutation=='duplicate':elf.data+=elf.data
            elif mutation=='hash':elf.data=b'y'+elf.data[1:]
            elif mutation=='overlap':
                alias=copy.deepcopy(elf.sections[1]);alias.name='.alias';elf.sections.append(alias)
            else:
                elf.data=(elf.data[:10]+b'\0'+elf.data[11:]) if mutation=='interior-nul' else elf.data[:-1]+b'y'
                profile['local_strings']['.LC0']['sha256']=digest(elf.data)
                self.manifest['local_strings']=copy.deepcopy(profile['local_strings']);self.save()
            with self.subTest(mutation=mutation),self.assertRaises(ValueError):self.check_retail(elf,profile)

    def test_retail_relocation_inside_or_straddling_literal_is_rejected(self):
        for location in (0x5b9218,0x5b9216,0x5b925b):
            elf,profile=self.retail_fixture()
            # Synthetic REL sections use symbol zero; normalization must reject
            # partial overlaps or return a nonempty effective relocation list.
            payload=struct.pack('<II',location,23)
            elf.sections.extend([Section(2,'.dynsym',11,0,0,len(elf.data),16,0,0,4,16),
                Section(3,'.rel.dyn',9,0,0,len(elf.data)+16,8,2,0,4,8)])
            from tools.elf import Symbol
            elf.symbols=[Symbol('',0,0,0,0,0,'.dynsym')];elf.data+=bytes(16)+payload
            with self.subTest(location=location),self.assertRaises(ValueError):self.check_retail(elf,profile)

    def test_spawn_context_and_identical_tag_cannot_cross_vehicle_boundary(self):
        spec=copy.deepcopy(self.spec);spec['verification_mode']=build.LOCAL_STRING_MODE
        with self.assertRaises(ValueError):build.got_manifest(spec)
        spec=copy.deepcopy(self.spec);spec['context']='config/android-arm-local-string-context.json'
        with self.assertRaises(ValueError):build.got_manifest(spec)
        original=copy.deepcopy(self.manifest);self.manifest['profile']='miami-local-string-v1';self.save()
        with self.assertRaises(ValueError):build.got_manifest(self.spec)
        self.manifest=original;self.save()
        record=self.record();record['context_sha256']='0'*64
        with self.assertRaises(ValueError):build.validate_unit_record(self.spec,record)
        record=self.record();record['context_profile']='miami-local-string-v1'
        with self.assertRaises(ValueError):build.validate_unit_record(self.spec,record)
        record=self.record();record['local_strings']=copy.deepcopy(got_context.LOCAL_STRING_PROFILE['local_strings'])
        with self.assertRaises(ValueError):build.validate_unit_record(self.spec,record)
        record=self.record();record['external_functions']=copy.deepcopy(SPAWN_FUNCTION_PINS)
        with self.assertRaises(ValueError):build.validate_unit_record(self.spec,record)

    def test_string_and_padding_partition_checked_independently(self):
        for offset in (10,65,66,67):
            elf,profile=self.retail_fixture();raw=bytearray(elf.data)
            raw[offset]=0 if offset==10 else ord('y');elf.data=bytes(raw)
            descriptor=profile['local_strings']['.LC0'];descriptor['sha256']=digest(elf.data)
            if offset in (10,65):descriptor['string_sha256']=digest(elf.data[:66])
            self.manifest['local_strings']=copy.deepcopy(profile['local_strings']);self.save()
            with self.subTest(offset=offset),self.assertRaises(ValueError):self.check_retail(elf,profile)
        for key,value in [('string_sha256','0'*64),('padding_size',1),('padding_hex','00')]:
            elf,profile=self.retail_fixture();profile['local_strings']['.LC0'][key]=value
            self.manifest['local_strings']=copy.deepcopy(profile['local_strings']);self.save()
            with self.subTest(key=key),self.assertRaises(ValueError):self.check_retail(elf,profile)
        # Full68 storage can remain unique while its actual66-byte string is duplicated.
        elf,profile=self.retail_fixture();elf.data+=elf.data[:66]
        with self.assertRaises(ValueError):self.check_retail(elf,profile)

    def test_new_descriptor_integer_fields_are_not_booleans_or_floats(self):
        for key,value in [('input_offset',False),('entry_size',True),('string_size',66.0),('padding_size',2.0)]:
            original=copy.deepcopy(self.manifest);self.manifest['local_strings']['.LC0'][key]=value;self.save()
            with self.subTest(key=key),self.assertRaises(ValueError):build.got_manifest(self.spec)
            self.manifest=original

if __name__=='__main__':unittest.main()
