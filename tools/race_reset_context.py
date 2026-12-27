"""Complete seed-object proof for the shared linked context; no context credit.

tools/got_generic.py imports validate_seed_objects from this module.
"""
import json
from .elf import ElfFile, ET_REL, EM_ARM
from .project import digest, relocations

SEEDS = {'global-seed': {'size': 32012, 'sha256': 'be9e9cb26702c5503e7e720e680cd7e1219356b4a34b556877393063bd6e113f', 'roles': 3195, 'role_sha256': 'c3c12607b5b4b525d330f941120f2dd6dd8b2317ffa63c98dd79e813ff37605e', 'public': {'name': 'seed_globals', 'st_value': 1, 'st_size': 32012, 'st_info': 18, 'st_other': 0, 'st_shndx': 1, 'table': '.symtab'}}, 'import-seed': {'size': 1220, 'sha256': '6ab5b13b28b830d988da4c7ecde0937d3f92756c199d57047aab9a4c35300f60', 'roles': 303, 'role_sha256': '205ebec728880c3cd4b718b7f0a3cccd41d92d843e74834afbbe1b2d538369af', 'public': {'name': 'seed_imports', 'st_value': 1, 'st_size': 1220, 'st_info': 18, 'st_other': 0, 'st_shndx': 1, 'table': '.symtab'}}}

def _require(condition, message):
    if not condition:
        raise ValueError(message)


def validate_seed_objects(global_object,import_object):
    for stem,path in (('global-seed',global_object),('import-seed',import_object)):
        elf=path if isinstance(path,ElfFile) else ElfFile.load(str(path));pin=SEEDS[stem]
        _require((elf.e_type,elf.e_machine,elf.e_flags)==(ET_REL,EM_ARM,0x05000000),"Race seed header differs")
        allocated=[s for s in elf.sections if s.is_alloc and s.sh_size]
        _require(len(allocated)==1,"Race seed has extra allocated data/code")
        text=allocated[0]
        _require((text.name,text.sh_type,text.sh_flags,text.sh_size,text.sh_addralign)==('.text',1,6,pin['size'],4)
                 and digest(elf.data[text.sh_offset:text.sh_offset+text.sh_size])==pin['sha256'],
                 "Race seed original text differs")
        public=[s for s in elf.defined_symbols('.symtab') if s.st_bind>0]
        _require(len(public)==1 and vars(public[0])==pin['public'],"Race seed public definitions differ")
        _require(not any(s.st_size and s.name!=public[0].name and s.st_type in (1,2)
                         for s in elf.defined_symbols('.symtab')),"Race seed hidden definition")
        rows=[]
        for site in relocations(elf):
            table=[s for s in elf.symbols if s.table==site.symbol_table]
            _require(site.symbol_table=='.symtab' and site.target_section==text.index
                     and site.addend is None and site.overlap_width==4
                     and 0<=site.location<=text.sh_size-4 and 0<=site.symbol_index<len(table),
                     "Race seed relocation shape differs")
            symbol=table[site.symbol_index]
            rows.append([site.location,site.type_id,symbol.name,symbol.st_value,symbol.st_size,
                         symbol.st_info,symbol.st_other,symbol.st_shndx,text.name,
                         elf.data[text.sh_offset+site.location:text.sh_offset+site.location+4].hex()])
        _require(len(rows)==pin['roles'] and digest(json.dumps(rows,separators=(',',':')).encode())==pin['role_sha256'],
                 "Race complete seed relocation identities differ")
