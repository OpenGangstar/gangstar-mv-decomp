"""Pure new-mode/schema/record tests; original ARM and old modes stay separate."""
import copy
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch
from tools import build, retail_got, nobits_globals as ng
from tools.driving_hud_show_calls import SELECTED, EXTERNAL_FUNCTIONS
from tools.project import digest


class DrivingHudShowModeTests(unittest.TestCase):
    def setUp(self):
        directory=tempfile.TemporaryDirectory();self.addCleanup(directory.cleanup)
        self.root=Path(directory.name);self.context='config/android-arm-driving-hud-show-context.json'
        self.path=self.root/self.context;self.path.parent.mkdir()
        descriptor=ng._descriptor(ng._PLAYER_REGISTERED)
        self.manifest={'schema_version':1,'profile':'miami-driving-hud-show-v1',
            'retail':{'name':'libGangster2.so','sha256':build.CONFIG['retail_sha256']},
            'external_globals':{ng.PLAYER_GLOBAL:descriptor},
            'credit':{'code_bytes':0,'data_bytes':0,'complete_units':0}}
        self.spec={'verification_mode':build.DRIVING_HUD_SHOW_MODE,'context':self.context,
            'symbols':{SELECTED:{'kind':'code','address':'0x2b4f35'}},
            'external_globals':copy.deepcopy(self.manifest['external_globals']),
            'external_functions':copy.deepcopy(EXTERNAL_FUNCTIONS)}
        self.save();scope=patch.object(build,'ROOT',self.root);scope.start();self.addCleanup(scope.stop)

    def save(self):
        self.path.write_text(json.dumps(self.manifest));self.spec['context_sha256']=digest(self.path.read_bytes())

    def record(self):
        return {'verification':'got_linked_code','external_functions':copy.deepcopy(EXTERNAL_FUNCTIONS),
            'external_globals':copy.deepcopy(self.spec['external_globals']),
            'context_sha256':self.spec['context_sha256'],'context_profile':self.manifest['profile']}

    def test_explicit_new_mode_and_record(self):
        self.assertEqual(build.verification_mode(self.spec),build.DRIVING_HUD_SHOW_MODE)
        self.assertEqual(build.got_manifest(self.spec),self.manifest)
        self.assertEqual(build.validate_unit_record(self.spec,self.record()),EXTERNAL_FUNCTIONS)

    def test_old_or_unknown_mode_does_not_accept_player_context(self):
        for value in ('default',build.GOT_MODE,build.APPLICATION_INSTANCE_MODE,
                      build.LOCAL_STRING_MODE,build.VEHICLE_LOCAL_STRING_MODE,None,False,{}):
            spec=copy.deepcopy(self.spec);spec['verification_mode']=value
            with self.subTest(value=value),self.assertRaises(ValueError):build.got_manifest(spec)

    def test_exact_filename_manifest_hash_selected_extent_and_dependency_pins(self):
        for key,value in (('context','../'+self.context),('context_sha256','0'*64),
            ('symbols',{}),('external_functions',{}),('external_globals',{}),('local_strings',{})):
            spec=copy.deepcopy(self.spec);spec[key]=value
            with self.subTest(key=key),self.assertRaises(ValueError):build.got_manifest(spec)
        for key,value in (('kind','data'),('address','0x2b4f34')):
            spec=copy.deepcopy(self.spec);spec['symbols'][SELECTED][key]=value
            with self.assertRaises(ValueError):build.got_manifest(spec)
        for name in EXTERNAL_FUNCTIONS:
            spec=copy.deepcopy(self.spec);spec['external_functions'][name]['size']=True
            with self.assertRaises(ValueError):build.got_manifest(spec)

    def test_integer_zero_credit_and_player_storage_closed(self):
        for field in ('code_bytes','data_bytes','complete_units'):
            for value in (False,0.0,1):
                self.manifest['credit'][field]=value;self.save()
                with self.subTest(field=field,value=value),self.assertRaises(ValueError):build.got_manifest(self.spec)
                self.manifest['credit'][field]=0
        self.manifest['external_globals'][ng.PLAYER_GLOBAL]['storage'].pop('load_segment')
        self.spec['external_globals']=copy.deepcopy(self.manifest['external_globals']);self.save()
        with self.assertRaises(ValueError):build.got_manifest(self.spec)

    def test_record_cannot_claim_raw_equality_or_change_context_or_helpers(self):
        for key,value in (('verification','default'),('verification','linked_code'),
            ('context_profile','miami-application-instance-v1'),('context_sha256','0'*64),
            ('external_functions',{}),('external_globals',{})):
            record=self.record();record[key]=value
            with self.subTest(key=key),self.assertRaises(ValueError):build.validate_unit_record(self.spec,record)

    def test_replay_selected_object_nested_schema_is_exact(self):
        from test_driving_hud_show_calls import fixture
        obj,_,_,globals_=fixture();obj.path='driving-hud-show.o'
        record={key:{} for key in retail_got.CONTEXT_KEYS}
        record.update(schema_version=1,profile=retail_got.DRIVING_HUD_SHOW_PROFILE,
            retail={'name':'libGangster2.so','sha256':retail_got.RETAIL_SHA256},
            credit={'code_bytes':0,'data_bytes':0,'complete_units':0},external_globals=globals_,
            context_sha256=retail_got.DRIVING_HUD_SHOW_CONTEXT_SHA256,
            build_hints=retail_got._build_hints('arm-eabi-'),dsos=[],artifacts={},
            selected_objects=[{'name':'driving-hud-show.o','sha256':digest(obj.data),'definitions':[SELECTED]}])
        for key,value in retail_got.TABLE_PINS.items():record[key]=copy.deepcopy(value)
        # Isolate the nested schema boundary; the real original-object proof is
        # still executed, and a valid row must reach the later DSO boundary.
        with patch.object(retail_got,'context_digest',return_value=retail_got.DRIVING_HUD_SHOW_CONTEXT_SHA256):
            with self.assertRaisesRegex(ValueError,'recorded DSO list differs'):
                retail_got.generate_recorded_context(record,[obj],[],self.root/'valid',profile=record['profile'])
            for key,value in (('unknown_nested_field',0),('sha256','0'*64),('definitions',[SELECTED,'alias'])):
                bad=copy.deepcopy(record);bad['selected_objects'][0][key]=value
                with self.subTest(key=key),self.assertRaisesRegex(ValueError,'Driving replay selected object'):
                    retail_got.generate_recorded_context(bad,[obj],[],self.root/'bad',profile=record['profile'])

if __name__=='__main__':unittest.main()
