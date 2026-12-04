"""Closed production policy for the compiler-owned Objective localization caller."""
from collections import Counter
import json
import struct

from .elf import EM_ARM, ET_DYN, ET_REL
from .nobits_globals import _same_typed
from .objective_localization_pins import (CALLS, CONTEXT, CONTEXT_SHA, EXTERNAL, FLAGS, MODE, NAME,
                                         OBJECT_CODE_SHA, POOLS, PROFILE, RET_SHA, SOURCE, SOURCE_SHA)
from .project import ROOT, assert_relocation_free, digest, relocations, select, symbol_bytes
from .retail_got import RETAIL_SHA256
from .thumb_calls import retail_bindings

START = 0x35e864
INPUT = ".text." + NAME
SYMBOLS = {NAME:{"address":"0x35e865","kind":"code"}}
CREDIT = {"code_bytes":0,"data_bytes":0,"complete_units":0}


def require(condition,message):
    if not condition:
        raise ValueError(message)


def read_manifest(spec, root=ROOT):
    expected = {"source":SOURCE,"flags":FLAGS,"symbols":SYMBOLS,"external_functions":EXTERNAL,
                "external_globals":{},"verification_mode":MODE,"context":CONTEXT,"context_sha256":CONTEXT_SHA}
    require(_same_typed(spec,expected),"Objective unit differs from its closed source/flags/context spec")
    raw = (root/CONTEXT).read_bytes()
    require(digest(raw) == CONTEXT_SHA and digest((root/SOURCE).read_bytes()) == SOURCE_SHA,
            "Objective context/source bytes differ")
    return validate_manifest_bytes(raw)


def validate_manifest_bytes(raw):
    require(type(raw) is bytes and digest(raw) == CONTEXT_SHA,"Objective context file hash differs")
    manifest = json.loads(raw)
    require(_same_typed(manifest.get("schema_version"),1)
            and manifest["profile"] == PROFILE and manifest["retail"]["sha256"] == RETAIL_SHA256
            and _same_typed(manifest["credit"],CREDIT) and _same_typed(manifest["external_globals"],{})
            and _same_typed(manifest["external_functions"],EXTERNAL)
            and _same_typed(manifest["readonly"],list(POOLS))
            and _same_typed(manifest["selected"],{NAME:{"address":"0x35e865","size":100,"sha256":RET_SHA}}),
            "Objective closed context semantics differ")
    return manifest


def check_record(spec,manifest,record,entries):
    desired = {"origin":"game","section":".text","size":100,"sha256":RET_SHA,
               "verification":"got_linked_code","external_functions":EXTERNAL,"external_globals":{},
               "context_sha256":spec["context_sha256"],"context_profile":PROFILE}
    require(_same_typed(record,desired) and _same_typed(entries,EXTERNAL)
            and manifest["profile"] == PROFILE,"Objective recorded verification metadata differs")
    return entries


def validate_retail(retail,manifest):
    require(digest(retail.data) == RETAIL_SHA256 and (retail.e_type,retail.e_machine,retail.e_flags) ==
            (ET_DYN,EM_ARM,0x05000002),"Objective retail identity changed")
    symbol = select(retail,NAME,START|1,kind="code")
    assert_relocation_free(retail,symbol)
    require(digest(symbol_bytes(retail,symbol)) == RET_SHA and symbol.st_size == 100,
            "Objective retail selected bytes differ")
    require(_same_typed(retail_bindings(retail,{"symbols":SYMBOLS,"external_functions":EXTERNAL}),EXTERNAL),
            "Objective real five native bindings differ")
    sites = list(relocations(retail))
    for pool in POOLS:
        where = int(pool["address"],16)
        extent = where + pool["size"]
        raw = retail.read_at(where,pool["size"])
        rodata = retail.section_for_address(where)
        require(rodata is not None and rodata.name == ".rodata" and rodata.sh_type == 1 and rodata.sh_flags == 2
                and extent <= rodata.sh_addr + rodata.sh_size and where % pool["alignment"] == 0,
                "Objective retail readonly placement differs")
        require(digest(raw) == pool["sha256"] and raw[pool["string_size"]-1:] == bytes(pool["padding_size"]+1)
                and b"\0" not in raw[:pool["string_size"]-1],
                "Objective retail string or padding differs")
        require(not any(site.type_id and site.location < extent and where < site.location + site.overlap_width
                        for site in sites),"Loader relocation touches original Objective path")
        require(not any(s.is_object and s.st_shndx == rodata.index and s.st_value < extent
                        and where < s.st_value + s.st_size for s in retail.defined_symbols(".symtab")),
                "Named original storage overlaps the anonymous path")
    require(manifest.get("readonly") == list(POOLS),"Objective context pool metadata differs")


def section_data(elf,section):
    start = section.sh_offset
    end = start + section.sh_size
    require(not section.is_nobits and 0 <= start <= end <= len(elf.data),"Invalid Objective file-backed allocation")
    return elf.data[start:end]


def validate_object(elf,binding_records):
    """Validate every source-produced region and original REL; apply no relocations."""
    require((elf.e_type,elf.e_machine,elf.e_flags) == (ET_REL,EM_ARM,0x05000000)
            and _same_typed(binding_records,EXTERNAL),"Objective object ABI/helper binding differs")
    symbol = select(elf,NAME,1,kind="code")
    code = elf.sections[symbol.st_shndx]
    require((symbol.st_value,symbol.st_size,symbol.st_info,symbol.st_other) == (1,100,0x12,0)
            and (code.name,code.sh_type,code.sh_flags,code.sh_addr,code.sh_size,code.sh_addralign,code.sh_entsize) ==
                (INPUT,1,6,0,100,4,0),"Objective selected raw section/symbol differs")
    body = section_data(elf,code)
    require(digest(body) == OBJECT_CODE_SHA,"Objective original 100-byte template differs")
    symtab = [sym for sym in elf.symbols if sym.table == ".symtab"]
    require([s for s in symtab if s.is_func and not s.is_undefined] == [symbol]
            and {s.name for s in symtab if s.name and s.is_undefined} == set(EXTERNAL)|{"_GLOBAL_OFFSET_TABLE_"},
            "Objective original definitions/imports differ")
    require([(s.name,s.st_value,s.st_info,s.st_size,s.st_other) for s in symtab
             if s.st_shndx == code.index and s.name.startswith("$")] ==
            [("$t",0,0,0,0),("$d",80,0,0,0)],"Objective original mapping differs")
    sections = [s for s in elf.sections if s.is_alloc and s.sh_size]
    require(len(sections) == 3 and {s.name for s in sections} == {INPUT,*[pool["input"] for pool in POOLS]},
            "Unexpected Objective allocated payload")
    target_sections = {}
    for pool in POOLS:
        ro = elf.section(pool["input"])
        require((ro.sh_type,ro.sh_flags,ro.sh_addr,ro.sh_size,ro.sh_addralign,ro.sh_entsize) ==
                (1,2,0,pool["size"],4,0),"Objective original readonly section identity differs")
        raw = section_data(elf,ro)
        require(digest(raw) == pool["sha256"] and raw[pool["string_size"]-1:] == bytes(1+pool["padding_size"])
                and b"\0" not in raw[:pool["string_size"]-1],"Objective compiler-owned readonly payload differs")
        owned = [(s.name,s.st_value,s.st_size,s.st_info,s.st_other) for s in symtab if s.st_shndx == ro.index]
        require(len(owned) == 3 and set(owned) == {("",0,0,3,0),(pool["anchor"],0,0,0,0),
                (pool["owner"],0,pool["string_size"],1,0)},"Objective literal anchor/object ownership differs")
        target_sections[pool["anchor"]] = ro.index
    roles = [(off,10,name,0,b"\xff\xf7\xfe\xff") for off,name in CALLS]
    roles += [(80,25,"_GLOBAL_OFFSET_TABLE_",0,struct.pack("<I",54)),
              (88,24,".LANCHOR0",target_sections[".LANCHOR0"],bytes(4)),
              (96,24,".LANCHOR1",target_sections[".LANCHOR1"],bytes(4))]
    sites = sorted(relocations(elf),key=lambda rel:rel.location)
    require(len(sites) == 10 and Counter(rel.type_id for rel in sites) == {10:7,25:1,24:2},
            "Wrong number/type of original Objective REL roles")
    for entry,(off,kind,name,index,encoded) in zip(sites,roles,strict=True):
        require((entry.location,entry.type_id,entry.symbol_table,entry.target_section,entry.addend,
                 entry.overlap_width,entry.section) == (off,kind,".symtab",code.index,None,4,".rel"+INPUT)
                and 0 <= entry.symbol_index < len(symtab) and body[off:off+4] == encoded,
                f"Objective original REL framing/addend at {off:#x} differs")
        target = symtab[entry.symbol_index]
        require((target.name,target.st_value,target.st_size,target.st_info,target.st_other,target.st_shndx) ==
                (name,0,0,0x10 if not index else 0,0,index),"Objective original relocation symbol differs")
    return symbol
