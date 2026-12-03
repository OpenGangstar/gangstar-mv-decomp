"""Pure fixed-recipe orchestration; real caller proof, mocked tool/context layers.

No compiler/retail binary is needed. Dedicated caller/context/generator tests
and retained real normal-link evidence validate the mocked boundaries.
"""
import copy,json,subprocess,tempfile,unittest
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch
from contextlib import ExitStack
from tools import got_build as gb,retail_got as rg,character_onspawn_calls as calls
from tools import character_onspawn_context as context
from tools.elf import ElfFile,Section,Symbol
from tools.project import digest
from test_character_onspawn_calls import fixture
from test_character_onspawn_map import MAP

class CharacterOnSpawnBuilderTests(unittest.TestCase):
 def run_pipeline(self,*,mutation=None,live=False):
  with tempfile.TemporaryDirectory() as tmp,ExitStack() as scope:
   root=Path(tmp);scope.enter_context(patch.object(gb,'FOLLOW_RECORD_ROOT',root))
   compiled,*_=fixture();obj=root/'base/character-onspawn.o';obj.parent.mkdir();obj.write_bytes(compiled.data);compiled.path=str(obj)
   output=obj.parent/'character-onspawn.elf';record=root/calls.CONTEXT_PATH;record.parent.mkdir();source=root/calls.SOURCE_PATH;source.parent.mkdir(parents=True);source.write_bytes(b'fixture source\n')
   scope.enter_context(patch.object(calls,'SOURCE_SHA256',digest(source.read_bytes())))
   if mutation=='hardlink':output.hardlink_to(source)
   artifacts={}
   for key,filename in [('global_source','global-seed.cpp'),('import_source','import-seed.cpp'),('early_metadata','early-context.s'),('late_metadata','late-context.s')]:
    raw=(key+'\n').encode();artifacts[key]={'path':filename,'size':len(raw),'sha256':digest(raw)}
   manifest={'schema_version':1,'profile':rg.CHARACTER_ONSPAWN_PROFILE,'selected_objects':[{'name':obj.name,'sha256':digest(compiled.data),'definitions':[calls.SELECTED]}],
    'external_globals':fixture()[3],'artifacts':artifacts,'build_hints':rg._build_hints('arm-eabi-'),
    'context_symbol_fields':list(rg.SYMBOL_FIELDS),'context_symbols':[],'global_references':[],'credit':{'code_bytes':0,'data_bytes':0,'complete_units':0}}
   record.write_bytes((json.dumps(manifest,separators=(',',':'))+'\n').encode());scope.enter_context(patch.object(calls,'CONTEXT_FILE_SHA256',digest(record.read_bytes())))
   bins={name:root/(name+'.exe') for name in ['gcc','as','ld']}
   for name,path in bins.items():path.write_bytes(('tool '+name).encode())
   dsos=[]
   for name,_ in rg.DSO_PINS:
    path=root/name;path.write_bytes(('dso '+name).encode());dsos.append(path)
   linked=ElfFile(str(output),b'linked fixture',e_type=3,e_machine=40,e_flags=0x05000002,
    sections=[Section(0,'',0,0,0,0,0,0,0,0,0),Section(1,'.character_onspawn',1,6,0x31067c,0,152,0,0,4,0)],
    symbols=[Symbol(calls.SELECTED,0x31067d,152,18,0,1)])
   events=[];state={'root':root,'record':record,'source':source,'obj':obj,'output':output,'bins':bins,'events':events,'linked':linked}
   def loader(path):
    return copy.deepcopy(compiled) if Path(path)==obj else linked
   scope.enter_context(patch.object(gb.ElfFile,'load',side_effect=loader))
   scope.enter_context(patch.object(gb,'_binary',side_effect=lambda name:bins[name]))
   scope.enter_context(patch.object(gb,'_dsos',return_value=dsos))
   def generate(*args,**kwargs):
    directory=Path(args[3]);directory.mkdir(exist_ok=True)
    for key,artifact in artifacts.items():(directory/artifact['path']).write_bytes((key+'\n').encode())
    (directory/'context-manifest.json').write_bytes(record.read_bytes())
    return copy.deepcopy(manifest)
   generator=scope.enter_context(patch.object(rg,'generate_context' if live else 'generate_recorded_context',side_effect=generate))
   other=scope.enter_context(patch.object(rg,'generate_recorded_context' if live else 'generate_context',side_effect=AssertionError('wrong profile dispatch')))
   def metadata(path,rows):
    events.append(('metadata',str(path)))
    if mutation=='metadata':Path(path).write_bytes(b'changed metadata')
   meta=scope.enter_context(patch.object(gb,'_metadata_object',side_effect=metadata))
   seed=scope.enter_context(patch.object(context,'validate_seed_objects'))
   def final(*args,**kwargs):
    events.append(('final',kwargs.get('profile')))
    mapping=output.parent/(output.stem+'.context')/'context.map'
    if mutation=='output':output.write_bytes(b'changed output')
    if mutation=='map':mapping.write_bytes(MAP+b'changed')
    if mutation=='parsed':linked.data=b'changed parsed image'
   finalcheck=scope.enter_context(patch.object(gb,'validate_linked_context',side_effect=final))
   def tool(name,*args,**kwargs):
    events.append((name,list(map(str,args)),kwargs));argv=[str(bins[name]),*map(str,args)]
    if args==('--version',):
     result=SimpleNamespace(returncode=0,args=argv,stdout='GNU tool 2.19\n')
     if mutation=='compiler':bins['gcc'].write_bytes(b'changed compiler')
     return result
    destination=Path(args[args.index('-o')+1]);destination.write_bytes(b'linked fixture' if name=='ld' else (name+' object '+destination.name).encode())
    if mutation=='seed' and name=='gcc' and 'import-seed.cpp' in str(args):
     (destination.parent/'global-seed.o').write_bytes(b'changed previous seed')
    if name=='ld':
     mapping=Path(args[args.index('-Map')+1]);
     if mutation!='missingmap':mapping.write_bytes(MAP if mutation!='badmap' else MAP.replace(b'character-onspawn.o',b'other.o'))
    if mutation=='command':argv.append('-unexpected')
    return SimpleNamespace(returncode=0,args=argv,stdout='')
   if mutation=='record-before-snapshot' or mutation=='source-before-snapshot':
    original=gb._hashes
    def hash_inputs(paths):
     paths=list(paths)
     if obj in paths:
      target=record if mutation.startswith('record') else source;target.write_bytes(target.read_bytes()+b' ')
     return original(paths)
    scope.enter_context(patch.object(gb,'_hashes',side_effect=hash_inputs))
   retail=None
   if live:
    retail=SimpleNamespace(path=str(root/'retail.so'),data=b'pinned synthetic retail')
    Path(retail.path).write_bytes(retail.data)
    scope.enter_context(patch.object(rg,'RETAIL_SHA256',digest(retail.data)))
    scope.enter_context(patch.object(gb,'retail_blob',side_effect=lambda path:Path(path).read_bytes()))
    if mutation=='retail-disk':Path(retail.path).write_bytes(b'changed retail disk')
    if mutation=='retail-pin':retail.data=b'changed parsed retail'
   placement=float(0x31067c) if mutation=='placement-float' else 0x31067c
   result=gb.build_context(obj,output,{'.text.'+calls.SELECTED:placement},manifest,tool=tool,retail=retail,profile=rg.CHARACTER_ONSPAWN_PROFILE)
   self.assertIs(result,linked);self.assertEqual(generator.call_count,1);other.assert_not_called();self.assertEqual(meta.call_count,2);seed.assert_called_once();finalcheck.assert_called_once()
   provenance=json.loads((output.parent/(output.stem+'.context')/'provenance.json').read_text())
   self.assertEqual(provenance['profile'],rg.CHARACTER_ONSPAWN_PROFILE);self.assertEqual(len(provenance['fixed_commands']),7)
   self.assertIn(str(record.resolve()),provenance['input_sha256']);self.assertIn(str(source.resolve()),provenance['parsed_input_sha256'])
   normal=[event for event in events if event[0] in ['gcc','as','ld'] and event[1]!=['--version']]
   self.assertEqual(len(normal),5);self.assertEqual(normal[-1][2]['cwd'],obj.parent);self.assertIn(obj.name,normal[-1][1]);self.assertNotIn(str(obj),normal[-1][1])
   return provenance
 def test_retail_free_fixed_recipe_and_provenance(self):self.run_pipeline()
 def test_float_placement_is_not_an_exact_typed_address(self):
  with self.assertRaisesRegex(ValueError,'exact typed addresses'):self.run_pipeline(mutation='placement-float')
 def test_live_dispatch_uses_same_closed_profile(self):self.run_pipeline(live=True)
 def test_stale_parsed_record_and_source_reject(self):
  for key in ['record-before-snapshot','source-before-snapshot']:
   with self.subTest(key=key),self.assertRaisesRegex(ValueError,'parsed record/source'):self.run_pipeline(mutation=key)
 def test_compiler_and_executed_argument_drift_reject(self):
  for key in ['compiler','command']:
   with self.subTest(key=key),self.assertRaises(ValueError):self.run_pipeline(mutation=key)
 def test_metadata_map_and_final_output_mutations_reject(self):
  for key in ['metadata','badmap','map','output','parsed']:
   with self.subTest(key=key),self.assertRaises(ValueError):self.run_pipeline(mutation=key)
 def test_output_hardlink_and_previous_seed_mutation_reject(self):
  for key in ['hardlink','seed']:
   with self.subTest(key=key),self.assertRaises(ValueError):self.run_pipeline(mutation=key)
 def test_live_parsed_pin_and_disk_tie_reject(self):
  for key in ['retail-disk','retail-pin']:
   with self.subTest(key=key),self.assertRaises(ValueError):self.run_pipeline(mutation=key,live=True)
 def test_missing_map_propagates_failure(self):
  with self.assertRaises(FileNotFoundError):self.run_pipeline(mutation='missingmap')
 def test_fixed_request_detects_changed_flags_order_and_cwd(self):
  root=Path('/tmp/fixture');sources={k:root/v for k,v in [('global_source','global-seed.cpp'),('import_source','import-seed.cpp'),('early_metadata','early-context.s'),('late_metadata','late-context.s')]};obj=root/'character-onspawn.o';output=root/'out.elf';dsos=[root/n for n,_ in rg.DSO_PINS];plan=gb._follow_plan(sources,obj,output,dsos)
  for index,(name,args,kwargs) in enumerate(plan):gb._follow_request(plan,index,name,args,dict(kwargs))
  for index,name,args,kwargs in [(2,'gcc',(*plan[2][1],'-bad'),{}),(0,'ld',('--version',),{'capture_output':True,'text':True}),(6,'ld',plan[6][1],{'cwd':root/'other'})]:
   with self.subTest(index=index),self.assertRaises(ValueError):gb._follow_request(plan,index,name,args,kwargs)
 def test_join_refuses_rebaselined_records_or_tools(self):
  gb._follow_join({'record':'a','source':'b','gcc':'c'},{'record':'a','source':'b'},{'gcc':'c'})
  for snapshot in [{'record':'new','source':'b','gcc':'c'},{'record':'a','source':'new','gcc':'c'},{'record':'a','source':'b','gcc':'new'}]:
   with self.assertRaises(ValueError):gb._follow_join(snapshot,{'record':'a','source':'b'},{'gcc':'c'})
if __name__=='__main__':unittest.main()
