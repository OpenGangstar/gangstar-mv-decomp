"""Pure build-dispatch and retail literal checks for the closed Spawn mode."""
import copy
import json
import struct
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from tools import build, got_context, retail_got
from tools.elf import ElfFile, Section
from tools.local_string_calls import FUNCTION_PINS, SELECTED
from tools.project import digest


class LocalStringModeTests(unittest.TestCase):
    def setUp(self):
        directory=tempfile.TemporaryDirectory();self.addCleanup(directory.cleanup)
        self.root=Path(directory.name);self.path=self.root/'config/android-arm-local-string-context.json'
        self.path.parent.mkdir()
        self.manifest={'schema_version':1,'profile':'miami-local-string-v1',
            'retail':{'sha256':got_context.PROFILE['retail_sha256']},
            'credit':{'code_bytes':0,'data_bytes':0,'complete_units':0},
            'external_globals':{},'local_strings':copy.deepcopy(got_context.LOCAL_STRING_PROFILE['local_strings'])}
        self.spec={'verification_mode':build.LOCAL_STRING_MODE,
            'context':'config/android-arm-local-string-context.json','external_globals':{},
            'symbols':{SELECTED:{'kind':'code','address':'0x29dd95'}},
            'external_functions':copy.deepcopy(FUNCTION_PINS)}
        self.save()
        self.addCleanup(patch.stopall);patch.object(build,'ROOT',self.root).start()

    def save(self):
        self.path.write_text(json.dumps(self.manifest));self.spec['context_sha256']=digest(self.path.read_bytes())

    def record(self):
        return {'verification':'local_string_got_linked_code',
            'external_functions':copy.deepcopy(FUNCTION_PINS),'external_globals':{},
            'context_sha256':self.spec['context_sha256'],'context_profile':'miami-local-string-v1',
            'local_strings':copy.deepcopy(self.manifest['local_strings'])}

    def test_closed_mode_and_default_dispatch(self):
        self.assertEqual(build.verification_mode(self.spec),build.LOCAL_STRING_MODE)
        self.assertEqual(build.verification_mode({}),'default')
        self.assertIn(build.LOCAL_STRING_MODE,build.CONTEXT_MODES)
        self.assertEqual(build.got_manifest(self.spec),self.manifest)
        for mode in ('miami-local-string-v1','other',False,None,{}):
            with self.subTest(mode=mode),self.assertRaises(ValueError):
                build.verification_mode({'verification_mode':mode})
        for key in ('context','context_sha256','external_globals','local_strings'):
            with self.subTest(key=key),self.assertRaises(ValueError):
                build.verification_mode({key:self.spec.get(key,{})})

    def test_config_has_no_caller_profile_or_literal_override(self):
        for key,value in [('context','../config/android-arm-local-string-context.json'),
                          ('context','config/android-arm-got-context.json'),
                          ('context_sha256','0'*64),('external_globals',{'fake':{}}),
                          ('external_functions',{}),('symbols',{}),('local_strings',{})]:
            spec=copy.deepcopy(self.spec);spec[key]=value
            with self.subTest(key=key,value=value),self.assertRaises(ValueError):build.got_manifest(spec)
        for field,value in [('kind','data'),('address','0x29dd94')]:
            spec=copy.deepcopy(self.spec);spec['symbols'][SELECTED][field]=value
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
        record=self.record();self.assertEqual(build.validate_unit_record(self.spec,record),FUNCTION_PINS)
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
        payload=b'synthetic-filename-'+b'x'*56+b'\0';assert len(payload)==76
        descriptor=copy.deepcopy(self.manifest['local_strings']['.LC0']);descriptor['sha256']=digest(payload)
        profile=copy.deepcopy(got_context.LOCAL_STRING_PROFILE);profile['local_strings']={'.LC0':descriptor}
        self.manifest['local_strings']=copy.deepcopy(profile['local_strings']);self.save()
        sections=[Section(0,'',0,0,0,0,0,0,0,0,0),
                  Section(1,'.rodata',1,2,0x5b91cc,0,76,0,0,4,0)]
        elf=ElfFile('synthetic',payload,e_type=3,e_machine=40,e_flags=0x05000002,sections=sections,symbols=[])
        return elf,profile

    def check_retail(self,elf,profile):
        with patch.object(got_context,'LOCAL_STRING_PROFILE',profile):
            return build.validate_got_retail(elf,self.spec)

    def test_independent_retail_literal_safety(self):
        elf,profile=self.retail_fixture();self.assertEqual(self.check_retail(elf,profile),self.manifest)
        for field,value in [('name','.data'),('sh_flags',3),('sh_flags',6),('sh_type',8),('sh_type',3),
                            ('sh_size',75),('sh_offset',1)]:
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
        for location in (0x5b91cc,0x5b91ca,0x5b9217):
            elf,profile=self.retail_fixture()
            # Synthetic REL sections use symbol zero; normalization must reject
            # partial overlaps or return a nonempty effective relocation list.
            payload=struct.pack('<II',location,23)
            elf.sections.extend([Section(2,'.dynsym',11,0,0,len(elf.data),16,0,0,4,16),
                Section(3,'.rel.dyn',9,0,0,len(elf.data)+16,8,2,0,4,8)])
            from tools.elf import Symbol
            elf.symbols=[Symbol('',0,0,0,0,0,'.dynsym')];elf.data+=bytes(16)+payload
            with self.subTest(location=location),self.assertRaises(ValueError):self.check_retail(elf,profile)

if __name__=='__main__':unittest.main()
