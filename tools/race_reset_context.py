"""Closed Race show complete allocation and seed proofs; no context credit."""
import json
from pathlib import Path
from .elf import ElfFile, ET_REL, EM_ARM
from .project import digest, relocations
from .application_instance_calls import _require

ALLOCATED = {'.plt': {'sh_type': 1, 'sh_flags': 6, 'sh_addr': 2614216, 'sh_size': 3656, 'sh_addralign': 4, 'sh_entsize': 4, 'sha256': 'ca5d74670217f37bc5cd76485fd6da2d380b3eaeca64ffeb2b98f80798b34604'}, '.race_reset': {'sh_type': 1, 'sh_flags': 6, 'sh_addr': 3043676, 'sh_size': 276, 'sh_addralign': 4, 'sh_entsize': 0, 'sha256': '0c44b3897db25303f3ab59fa2429dd18ff04c083b348fce3a97e4cb448bdb3c9'}, '.dynamic': {'sh_type': 6, 'sh_flags': 3, 'sh_addr': 6765216, 'sh_size': 208, 'sh_addralign': 4, 'sh_entsize': 8, 'sha256': 'ac3e87a050f5610fcc61fc0fc5c7c920c4a58e04ea78e0ba4fda9451e08fc85b'}, '.got': {'sh_type': 1, 'sh_flags': 3, 'sh_addr': 6765448, 'sh_size': 14000, 'sh_addralign': 4, 'sh_entsize': 4, 'sha256': 'b68aebebfe3e5dc915cc6a914273606dddb9e6632b8cd465e59077dff27fc44a'}, '.seeds': {'sh_type': 1, 'sh_flags': 6, 'sh_addr': 11534336, 'sh_size': 38080, 'sh_addralign': 8, 'sh_entsize': 0, 'sha256': '8a3863fe583a2ed3932038ed7118d43a50ffb8d52d867d7416a847428331900c'}, '.hash': {'sh_type': 5, 'sh_flags': 2, 'sh_addr': 12582912, 'sh_size': 172188, 'sh_addralign': 4, 'sh_entsize': 4, 'sha256': '2f7d59c524d0d4e3811495973da21cbe81378063299bc6e27eb52211f58d4623'}, '.dynsym': {'sh_type': 11, 'sh_flags': 2, 'sh_addr': 12755100, 'sh_size': 426144, 'sh_addralign': 4, 'sh_entsize': 16, 'sha256': '76a4ce1ae91a7ec559349804fd27ab139c0a0bea0c4990c7be6efc81d4d3bf3f'}, '.dynstr': {'sh_type': 3, 'sh_flags': 2, 'sh_addr': 13181244, 'sh_size': 1636477, 'sh_addralign': 1, 'sh_entsize': 0, 'sha256': '339b702788166e00ae8d2cc5fe1544d56f9682e9b0f7bbaefc83b2877880cb5a'}, '.rel.plt': {'sh_type': 9, 'sh_flags': 2, 'sh_addr': 14843276, 'sh_size': 2424, 'sh_addralign': 4, 'sh_entsize': 8, 'sha256': '916ad4989006acb9699b789fca311538c326bc135c6c89ade78459cd015cefe1'}, '.rel.dyn': {'sh_type': 9, 'sh_flags': 2, 'sh_addr': 14817724, 'sh_size': 25552, 'sh_addralign': 4, 'sh_entsize': 8, 'sha256': 'ebee0b9bb11574068bcfbfba27e2cf267365b0efbf7cf2c8f4a3cef14c92b849'}}
SEEDS = {'global-seed': {'size': 32012, 'sha256': 'be9e9cb26702c5503e7e720e680cd7e1219356b4a34b556877393063bd6e113f', 'roles': 3195, 'role_sha256': 'c3c12607b5b4b525d330f941120f2dd6dd8b2317ffa63c98dd79e813ff37605e', 'public': {'name': 'seed_globals', 'st_value': 1, 'st_size': 32012, 'st_info': 18, 'st_other': 0, 'st_shndx': 1, 'table': '.symtab'}}, 'import-seed': {'size': 1220, 'sha256': '6ab5b13b28b830d988da4c7ecde0937d3f92756c199d57047aab9a4c35300f60', 'roles': 303, 'role_sha256': '205ebec728880c3cd4b718b7f0a3cccd41d92d843e74834afbbe1b2d538369af', 'public': {'name': 'seed_imports', 'st_value': 1, 'st_size': 1220, 'st_info': 18, 'st_other': 0, 'st_shndx': 1, 'table': '.symtab'}}}

def validate_linked_allocations(elf):
    actual=[s for s in elf.sections if s.is_alloc and s.sh_size]
    _require(len(actual)==len(ALLOCATED) and {s.name for s in actual}==set(ALLOCATED),
             "Race linked allocated section inventory differs")
    for section in actual:
        pin=ALLOCATED[section.name]
        _require(all(type(getattr(section,k)) is int and getattr(section,k)==pin[k]
                     for k in ('sh_type','sh_flags','sh_addr','sh_size','sh_addralign','sh_entsize')),
                 "Race allocated section identity/extent differs")
        _require(section.sh_type!=8 and 0<=section.sh_offset<=section.sh_offset+section.sh_size<=len(elf.data)
                 and digest(elf.data[section.sh_offset:section.sh_offset+section.sh_size])==pin['sha256'],
                 "Race allocated context bytes differ")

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
