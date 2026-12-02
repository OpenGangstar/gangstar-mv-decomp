"""Pure new-mode/schema/record tests; original ARM and old modes stay separate."""
import copy
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch
from tools import build, retail_got, nobits_globals as ng, camera_manager_update_calls as calls
from tools.camera_manager_update_calls import SELECTED, EXTERNAL_FUNCTIONS
from tools.project import digest


class CameraManagerUpdateModeTests(unittest.TestCase):
    def setUp(self):
        directory=tempfile.TemporaryDirectory();self.addCleanup(directory.cleanup)
        self.root=Path(directory.name);self.context='config/android-arm-camera-manager-update-context.json'
        self.path=self.root/self.context;self.path.parent.mkdir()
        descriptor=ng._descriptor(ng._PLAYER_REGISTERED)
        self.manifest={'schema_version':1,'profile':'miami-camera-manager-update-v1',
            'retail':{'name':'libGangster2.so','sha256':build.CONFIG['retail_sha256']},
            'external_globals':{ng.PLAYER_GLOBAL:descriptor},
            'credit':{'code_bytes':0,'data_bytes':0,'complete_units':0}}
        self.context_pin_patch=None
        self.spec={'source':calls.SOURCE_PATH,'flags':list(calls.REQUIRED_FLAGS),'verification_mode':build.CAMERA_MANAGER_UPDATE_MODE,'context':self.context,
            'symbols':{SELECTED:{'kind':'code','address':'0x3512e5'}},
            'external_globals':copy.deepcopy(self.manifest['external_globals']),
            'external_functions':copy.deepcopy(EXTERNAL_FUNCTIONS)}
        self.save();scope=patch.object(build,'ROOT',self.root);scope.start();self.addCleanup(scope.stop)
        self.addCleanup(lambda:self.context_pin_patch.stop())

    def save(self):
        self.path.write_text(json.dumps(self.manifest));self.spec['context_sha256']=digest(self.path.read_bytes())
        if self.context_pin_patch:self.context_pin_patch.stop()
        self.context_pin_patch=patch.object(calls,'CONTEXT_FILE_SHA256',self.spec['context_sha256']);self.context_pin_patch.start()

    def record(self):
        return {'verification':'got_linked_code','external_functions':copy.deepcopy(EXTERNAL_FUNCTIONS),
            'external_globals':copy.deepcopy(self.spec['external_globals']),
            'context_sha256':self.spec['context_sha256'],'context_profile':self.manifest['profile']}

    def test_explicit_new_mode_and_record(self):
        self.assertEqual(build.verification_mode(self.spec),build.CAMERA_MANAGER_UPDATE_MODE)
        self.assertEqual(build.got_manifest(self.spec),self.manifest)
        self.assertEqual(build.validate_unit_record(self.spec,self.record()),EXTERNAL_FUNCTIONS)

    def test_old_or_unknown_mode_does_not_accept_camera_context(self):
        for value in ('default',build.GOT_MODE,build.APPLICATION_INSTANCE_MODE,
                      build.LOCAL_STRING_MODE,build.VEHICLE_LOCAL_STRING_MODE,build.DRIVING_HUD_SHOW_MODE,build.RACE_RESET_MODE,build.FOLLOW_CAMERA_UPDATE_MODE,build.CAMERA_INIT_MODE,None,False,{}):
            spec=copy.deepcopy(self.spec);spec['verification_mode']=value
            with self.subTest(value=value),self.assertRaises(ValueError):build.got_manifest(spec)

    def test_exact_filename_manifest_hash_selected_extent_and_dependency_pins(self):
        for key,value in (('context','../'+self.context),('context_sha256','0'*64),
            ('symbols',{}),('external_functions',{}),('external_globals',{}),('local_strings',{})):
            spec=copy.deepcopy(self.spec);spec[key]=value
            with self.subTest(key=key),self.assertRaises(ValueError):build.got_manifest(spec)
        for key,value in (('kind','data'),('address','0x3512e4')):
            spec=copy.deepcopy(self.spec);spec['symbols'][SELECTED][key]=value
            with self.assertRaises(ValueError):build.got_manifest(spec)
        for name in EXTERNAL_FUNCTIONS:
            spec=copy.deepcopy(self.spec);spec['external_functions'][name]['size']=True
            with self.assertRaises(ValueError):build.got_manifest(spec)

    def test_selected_nested_fields_and_address_types_are_closed(self):
        for field,value in [("extra",0),("address",True),("address",0x3512e5),("address","0x03512e5"),("address","3478245"),("kind",False)]:
            spec=copy.deepcopy(self.spec);spec["symbols"][SELECTED][field]=value
            with self.subTest(field=field,value=value),self.assertRaises(ValueError):build.got_manifest(spec)
    def test_integer_zero_credit_and_camera_storage_closed(self):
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

    def test_record_only_bool_and_float_metadata_aliases_reject(self):
        for field,value in [("binding",True),("size",4.0),("visibility",False)]:
            record=self.record();record["external_globals"][ng.PLAYER_GLOBAL][field]=value
            with self.subTest(field=field),self.assertRaises(ValueError):build.validate_unit_record(self.spec,record)
        for field,value in [("section_flags",3.0),("section_size",4593584.0)]:
            record=self.record();record["external_globals"][ng.PLAYER_GLOBAL]["storage"][field]=value
            with self.subTest(field=field),self.assertRaises(ValueError):build.validate_unit_record(self.spec,record)
        record=self.record();record["external_globals"][ng.PLAYER_GLOBAL]["storage"]["load_segment"]["index"]=2.0
        with self.assertRaises(ValueError):build.validate_unit_record(self.spec,record)
        record=self.record();name=next(iter(EXTERNAL_FUNCTIONS));record["external_functions"][name]["size"]=float(EXTERNAL_FUNCTIONS[name]["size"])
        with self.assertRaises(ValueError):build.validate_unit_record(self.spec,record)
    def test_replay_selected_object_nested_schema_is_exact(self):
        from test_camera_manager_update_calls import fixture
        obj,_,_,globals_=fixture();obj.path='camera-manager-update.o'
        record={key:{} for key in retail_got.CONTEXT_KEYS}
        record.update(schema_version=1,profile=retail_got.CAMERA_MANAGER_UPDATE_PROFILE,
            retail={'name':'libGangster2.so','sha256':retail_got.RETAIL_SHA256},
            credit={'code_bytes':0,'data_bytes':0,'complete_units':0},external_globals=globals_,
            context_sha256=retail_got.CAMERA_MANAGER_UPDATE_CONTEXT_SHA256,
            build_hints=retail_got._build_hints('arm-eabi-'),dsos=[],artifacts={},
            selected_objects=[{'name':'camera-manager-update.o','sha256':digest(obj.data),'definitions':[SELECTED]}])
        for key,value in retail_got.TABLE_PINS.items():record[key]=copy.deepcopy(value)
        # Isolate the nested schema boundary; the real original-object proof is
        # still executed, and a valid row must reach the later DSO boundary.
        with patch.object(retail_got,'context_digest',return_value=retail_got.CAMERA_MANAGER_UPDATE_CONTEXT_SHA256):
            with self.assertRaisesRegex(ValueError,'recorded DSO list differs'):
                retail_got.generate_recorded_context(record,[obj],[],self.root/'valid',profile=record['profile'])
            for key,value in (('unknown_nested_field',0),('sha256','0'*64),('definitions',[SELECTED,'alias'])):
                bad=copy.deepcopy(record);bad['selected_objects'][0][key]=value
                with self.subTest(key=key),self.assertRaisesRegex(ValueError,'CameraManager update replay selected object'):
                    retail_got.generate_recorded_context(bad,[obj],[],self.root/'bad',profile=record['profile'])

    def test_builder_requires_canonical_input_and_complete_original_proof_before_tools(self):
        from tools import got_build
        from test_camera_manager_update_calls import fixture
        obj,_,_,globals_=fixture()
        manifest={'selected_objects':[{'name':'camera-manager-update.o','sha256':digest(obj.data),'definitions':[SELECTED]}],
                  'external_globals':globals_}
        placements={'.text.'+SELECTED:0x3512e4}
        with patch.object(got_build.ElfFile,'load',return_value=obj),patch.object(got_build,'_binary',side_effect=RuntimeError('reached tool discovery')) as tools,patch.object(got_build,'_manager_records',return_value={}):
            with self.assertRaisesRegex(RuntimeError,'reached tool discovery'):
                got_build.build_context(self.root/'camera-manager-update.o',self.root/'out.elf',placements,manifest,tool=None,profile=retail_got.CAMERA_MANAGER_UPDATE_PROFILE)
            tools.reset_mock()
            bad=copy.deepcopy(manifest);bad['selected_objects'][0]['extra']=0
            with self.assertRaisesRegex(ValueError,'selected object.*differ'):
                got_build.build_context(self.root/'camera-manager-update.o',self.root/'out.elf',placements,bad,tool=None,profile=retail_got.CAMERA_MANAGER_UPDATE_PROFILE)
            tools.assert_not_called()
            obj.symbols[12].st_info=0x22
            with self.assertRaises(ValueError):
                got_build.build_context(self.root/'camera-manager-update.o',self.root/'out.elf',placements,manifest,tool=None,profile=retail_got.CAMERA_MANAGER_UPDATE_PROFILE)
            tools.assert_not_called()

    def test_builder_wrong_basename_and_placement_reject_before_tools(self):
        from tools import got_build
        with patch.object(got_build,'_binary') as tools:
            for basename,placement in (('fake-camera-manager-update.o',0x3512e4),('camera-manager-update.o',0x2e715e)):
                with self.subTest(basename=basename,placement=placement),self.assertRaises(ValueError):
                    got_build.build_context(self.root/basename,self.root/'out.elf',{'.text.'+SELECTED:placement},{},tool=None,profile=retail_got.CAMERA_MANAGER_UPDATE_PROFILE)
            tools.assert_not_called()

if __name__=='__main__':unittest.main()
