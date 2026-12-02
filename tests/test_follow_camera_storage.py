"""Camera-only synthetic metadata/loader fixtures, no retail binary required."""
import copy,struct,unittest
from unittest.mock import patch
from tools import nobits_globals as n
from tools.elf import ElfFile,Section,Symbol
from tools.project import digest

def fixture():
 data=bytearray(0x680050);data[:7]=b'\x7fELF\x01\x01\x01'
 struct.pack_into('<I',data,28,52);struct.pack_into('<HH',data,42,32,5)
 struct.pack_into('<8I',data,116,1,0x63bbdc,0x63cbdc,0x63cbdc,0x44474,0x4a5c24,6,0x1000)
 sections=[Section(0,'',0,0,0,0,0,0,0,0,0),Section(1,'.symtab',2,0,0,0,0,0,0,4,16),
  Section(2,'.dynsym',11,0,0,0,0,0,0,4,16),Section(3,'.bss',8,3,0x681050,0x680050,4593584,0,0,8,0)]
 symbols=[Symbol(n.CAMERA_GLOBAL,0xaa7e98,4,17,0,3,table=t) for t in ('.symtab','.dynsym')]
 return ElfFile('synthetic-metadata',bytes(data),e_type=3,e_machine=40,e_flags=0x05000002,sections=sections,symbols=symbols)

class CameraStorageTests(unittest.TestCase):
 def test_exact_descriptor_and_old_defaults_unchanged(self):
  old=n._descriptor(n._REGISTERED);player=n._descriptor(n._PLAYER_REGISTERED);new=n._descriptor(n._CAMERA_REGISTERED)
  n.validate_descriptor(n.CAMERA_GLOBAL,new,profile=n.CAMERA_PROFILE)
  self.assertEqual(new['storage']['symbol_offset'],'0x426e48');self.assertNotIn('sha256',new);self.assertNotIn('payload',new)
  self.assertNotIn('load_segment',old['storage']);self.assertEqual(n._descriptor(n._REGISTERED),old);self.assertEqual(n._descriptor(n._PLAYER_REGISTERED),player)
  for profile in [n.PROFILE,n.PLAYER_PROFILE,'unknown',False]:
   with self.assertRaises(ValueError):n.validate_descriptor(n.CAMERA_GLOBAL,new,profile=profile)
 def test_typed_closed_descriptor_rejects_payload_hash_and_alias(self):
  for key,value in [('size',True),('binding',False),('address','0xaa6490'),('sha256','0'*64),('payload','00000000'),('relocations',[{}])]:
   d=n._descriptor(n._CAMERA_REGISTERED);d[key]=value
   with self.subTest(key=key),self.assertRaises(ValueError):n.validate_descriptor(n.CAMERA_GLOBAL,d,profile=n.CAMERA_PROFILE)
  d=n._descriptor(n._CAMERA_REGISTERED);d['storage']['load_segment']['index']=True
  with self.assertRaises(ValueError):n.validate_descriptor(n.CAMERA_GLOBAL,d,profile=n.CAMERA_PROFILE)
 def test_describe_proves_full_metadata_without_reading_bss(self):
  elf=fixture();before=copy.deepcopy(elf)
  with patch.object(n,'RETAIL_SHA256',digest(elf.data)):
   d=n.describe_global(elf,n.CAMERA_GLOBAL,profile=n.CAMERA_PROFILE)
  self.assertEqual(d,n._descriptor(n._CAMERA_REGISTERED));self.assertEqual(elf,before)
  # There is no permitted production bypass for a different retail image.
  with self.assertRaises(ValueError):n.describe_global(elf,n.CAMERA_GLOBAL,profile=n.CAMERA_PROFILE)
 def test_section_symbol_alias_and_effective_relocation_rejects(self):
  for field,value in [('sh_type',1),('sh_flags',2),('sh_addr',0x681054),('sh_size',4),('sh_addralign',4)]:
   elf=fixture();setattr(elf.sections[3],field,value)
   with patch.object(n,'RETAIL_SHA256',digest(elf.data)),self.assertRaises(ValueError):n.describe_global(elf,n.CAMERA_GLOBAL,profile=n.CAMERA_PROFILE)
  for modify in [lambda e:setattr(e.symbols[0],'st_info',33),lambda e:e.symbols.append(copy.deepcopy(e.symbols[0])),lambda e:e.symbols.append(Symbol('wrong_name',0xaa7e98,0,0,0,3))]:
   elf=fixture();modify(elf)
   with patch.object(n,'RETAIL_SHA256',digest(elf.data)),self.assertRaises(ValueError):n.describe_global(elf,n.CAMERA_GLOBAL,profile=n.CAMERA_PROFILE)
  from types import SimpleNamespace
  elf=fixture()
  with patch.object(n,'RETAIL_SHA256',digest(elf.data)),patch.object(n,'relocations',return_value=[SimpleNamespace(type_id=23,location=0xaa7e96,overlap_width=4)]),self.assertRaises(ValueError):
   n.describe_global(elf,n.CAMERA_GLOBAL,profile=n.CAMERA_PROFILE)
 def test_loader_all_fields_coverage_duplicates_and_header_pin(self):
  elf=fixture();self.assertEqual(n._camera_load_segment(elf),n._CAMERA_LOAD)
  for field in range(8):
   elf=fixture();raw=bytearray(elf.data);off=116+field*4;value=struct.unpack_from('<I',raw,off)[0];struct.pack_into('<I',raw,off,value^1);elf.data=bytes(raw)
   with self.subTest(field=field),self.assertRaises(ValueError):n._camera_load_segment(elf)
  elf=fixture();raw=bytearray(elf.data);raw[84:116]=raw[116:148];elf.data=bytes(raw)
  with self.assertRaises(ValueError):n._camera_load_segment(elf)
  elf=fixture();raw=bytearray(elf.data);struct.pack_into('<I',raw,116+20,0xaa7e9a-0x63cbdc);elf.data=bytes(raw)
  with self.assertRaises(ValueError):n._camera_load_segment(elf)
  with patch.object(n,'digest',return_value='0'*64),self.assertRaisesRegex(ValueError,'load header'):n._camera_load_segment(fixture())
 def test_loader_header_table_truncation_and_encoding_reject(self):
  for off in [0,4,5,6,28,42,44]:
   elf=fixture();raw=bytearray(elf.data);raw[off]^=1;elf.data=bytes(raw)
   with self.subTest(offset=off),self.assertRaises(ValueError):n._camera_load_segment(elf)
  for size in [0,51,52,211,0x68004f]:
   elf=fixture();elf.data=elf.data[:size]
   with self.subTest(size=size),self.assertRaises(ValueError):n._camera_load_segment(elf)
if __name__=='__main__':unittest.main()
