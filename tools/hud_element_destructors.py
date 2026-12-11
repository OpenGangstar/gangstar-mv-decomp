"""Verify the closed Miami HudElement destructor family and compiler-owned storage."""
from collections import Counter
from dataclasses import asdict
import json
import os
from pathlib import Path
import re
import shutil
import struct
from tempfile import mkdtemp

from . import got_context, retail_got
from .achievement_update_rule import exact_file_load, program_headers
from .branch_fingerprint import direct_branch
from .character_onspawn_context import validate_seed_objects
from .elf import ElfFile, EM_ARM, ET_DYN, ET_REL, SHN_ABS
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .hit_warning_constructors import BASE, BASE_SHA, COMMON, DSOS, FLAGS, ZERO
from .nobits_globals import _same_typed
from .project import ROOT, assert_relocation_free, digest, relocations, retail_blob, select, symbol_bytes
from .side_mission_next_timer import validate_load_fingerprints
from .statistics_constructor_context import canonical_sha
from .statistics_constructor_link import HEX, map_block, map_proof, typed
from .statistics_constructor_seeds import verify_linked_seeds
from .thumb_calls import retail_bindings

MODE = "miami_hud_element_dtors_v1"
PROFILE = "miami-hud-element-destructors-v1"
UNIT = "hud-element-destructors"
SOURCE = "src/game/hud/HudElementDestructors.cpp"
LICENSE = "src/game/hud/WCH-LICENSE.txt"
CONTEXT = "config/android-arm-hud-element-destructors-context.json"
CONTEXT_SHA = "63064924e7e2f68af9ff3f78a109e513aabbcc49e1fcab8fb5ce4ebfbf5416e6"
RETAIL_SHA = "ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21"
D0, D1, D2 = (f"_ZN10HudElementD{i}Ev" for i in range(3))
T0, T1 = (f"_ZThn4_N10HudElementD{i}Ev" for i in range(2))
SELECTED = (D2,T1,D1,T0,D0)
VTABLE = "_ZTV10HudElement"
DELETE = "_ZdlPv"
ENTRY = 0xb094c0
ELF_IDENT = bytes.fromhex("7f454c46010101000000000000000000")
DYNAMIC_TAGS = (1,1,1,1,1,1,1,16,4,5,6,10,11,3,2,20,23,17,18,19,0x6ffffffa)
DYNAMIC_NULL_ROWS = 5
GOT = 0x673B88
ALTS = ((12197, ["_ZN10AnimObjectC2Ev", "0x36306d", 44, 1, 2, 0, False]),
        (17046, ["_ZN10AnimObjectC1Ev", "0x363041", 44, 1, 2, 0, False]))


def check(ok, message):
    if not ok:
        raise ValueError(message)


def identity(data):
    return {"size": len(data), "sha256": digest(data)}


def context_record(root=ROOT):
    raw = (root / CONTEXT).read_bytes()
    check(digest(raw) == CONTEXT_SHA, "HudElement destructor context differs")
    return json.loads(raw)


def unit_spec(record):
    return {"source": SOURCE, "flags": list(FLAGS), "symbols": {
                name: {"kind": "code", "address": row["address"]} for name, row in record["selected"].items()},
            "verification_mode": MODE, "context": CONTEXT, "context_sha256": CONTEXT_SHA,
            "external_functions": record["runtime_direct_helpers"], "external_globals": {}}


def validate_spec(spec, root=ROOT):
    record = context_record(root)
    check(_same_typed(spec, unit_spec(record)) and tuple(record["selected"]) == SELECTED
          and set(record["runtime_direct_helpers"]) == {DELETE}
          and len(record["owned"]) == 12 and len(record["weak_comdat"]) == 6
          and record["input_inventory"]["physical_alloc_bytes"] == 452
          and record["profile"] == PROFILE and record["schema_version"] == 1 and record["credit"] == ZERO
          and record["flags"] == list(FLAGS), "HudElement destructor unit ownership or ordered flags differ")
    for path, key in ((SOURCE, "source"), (LICENSE, "license")):
        check(record[key] == {"path": path, **identity((root / path).read_bytes())},
              f"HudElement destructor {key} differs")
    return record


def validate_unit_record(spec, runtime, record):
    check(_same_typed(spec, unit_spec(record)), "HudElement destructor unit specification differs")
    selected = [row for row in record["selected"].values() if row["sha256"] == runtime.get("sha256")]
    check(selected and _same_typed(runtime, {"origin":"game", "section":".text", "size":selected[0]["size"],
          "sha256":selected[0]["sha256"], "verification":"got_linked_code",
          "external_functions":record["runtime_direct_helpers"], "external_globals":{},
          "context_profile":PROFILE, "context_sha256":CONTEXT_SHA}), "HudElement destructor recorded proof differs")
    return record["runtime_direct_helpers"]


def expand(record, root=ROOT):
    raw = (root / BASE).read_bytes()
    check(record["got_base_context"] == {"path":BASE, "sha256":BASE_SHA}
          and digest(raw) == BASE_SHA, "HudElement destructor shared GOT context differs")
    base = json.loads(raw)
    check(base["retail"]["sha256"] == record["retail_sha256"] == RETAIL_SHA
          and [x["name"] for x in base["dsos"]] == list(DSOS), "HudElement destructor retail or DSO pins differ")
    rows = base["context_symbols"].copy()
    for index, row in ALTS:
        rows.insert(index, row)
    omitted = set(record["owned"])
    declarations = [row for row in rows if row[0] not in omitted]
    check(len(rows) - len(declarations) == len(omitted)
          and len({row[0] for row in declarations}) == len(declarations)
          and record["got_context_declarations"] == {"count":len(declarations), "sha256":canonical_sha(declarations)},
          "HudElement destructor typed declaration order or scope differs")
    return {**{name:base[name] for name in COMMON}, "context_symbols":declarations, "dsos":base["dsos"],
            "schema_version":1, "profile":PROFILE, "retail":base["retail"], "credit":ZERO,
            "context_symbol_fields":retail_got.SYMBOL_FIELDS}


def section_bytes(elf, section):
    raw = elf.data[section.sh_offset:section.sh_offset + section.sh_size]
    check(len(raw) == section.sh_size and not section.is_nobits, "Truncated HudElement section")
    return raw


def mapping(elf, section, start, size):
    return [(s.name, s.st_value - start, s.st_info, s.st_other, s.st_size) for s in elf.symbols
            if s.table == ".symtab" and s.st_shndx == section.index and s.name.split(".",1)[0] in ("$a","$t","$d")
            and start <= s.st_value < start + size]


def consumer_proof(p,body):
    name=p["name"]
    start=p["start"]
    if name.startswith("_ZThn4_"):
        dest=0x2ba889 if "D1Ev" in name else 0x2baba5
        check(struct.unpack("<5I",body)==(0xe59fc008,0xe08fc00c,0xe2400004,0xe12fff1c,9)
              and start+12+9==dest,"ARM thunk effective target differs")
    elif name=="_ZN10HudElementD0Ev":
        check(direct_branch(body,4,start+4,"thumb")==(4,0xf000d000,0x2ba888)
              and direct_branch(body,10,start+10,"thumb")==(4,0xf000d000,0x281424),"Owned D1 or delete BL differs")
    elif p["scope"]=="selected":
        delta,own,draw,up=struct.unpack_from("<4I",body,32)
        check(start+8+delta==GOT and [GOT+own,GOT+draw,GOT+up]==[0x67700c,0x675fa8,0x67588c],
              "Direct GCC GOT consumers do not resolve to their three original slots")
    elif p["kind"]=="code":
        complete=p["symbol_bytes"]==24
        delta,offset=struct.unpack_from("<2I",body,16 if complete else 24)
        dest=0x67588c if "IUpdatable" in name else 0x675fa8
        check(start+(8 if complete else 12)+delta==GOT and GOT+offset==dest and
              (complete or direct_branch(body,16,start+16,"thumb")==(4,0xf000d000,0x281424)),
              "Weak companion GOT or scalar-delete edge differs")


def verify_sysv(elf,section,count):
    data=elf.read_at(section.sh_addr,section.sh_size)
    buckets,chains=struct.unpack_from("<II",data)
    check(buckets>0 and chains==count and len(data)==4*(buckets+chains+2),"Bad SysV hash layout")
    numbers=[v for v, in struct.iter_unpack("<I",data[8:])]
    directory,chain=numbers[:buckets],numbers[buckets:]
    names=[s.name for s in elf.symbols if s.table==".dynsym"]
    check(len(names)==count and all(n<count for n in numbers),"Bad SysV chain index")
    seen=set()
    for bucket,first in enumerate(directory):
        index=first
        while index:
            check(index not in seen and names[index],"Repeated, cyclic or anonymous SysV chain element")
            seen.add(index)
            h=0
            for byte in names[index].encode("ascii"):
                h=((h<<4)+byte)&0xffffffff
                high=h&0xf0000000
                h=(h^(high>>24))&~high
            check(h%buckets==bucket,"Named symbol falls in the wrong SysV hash bucket")
            index=chain[index]
    check(seen=={i for i,n in enumerate(names) if n} and all(not n or i in seen for i,n in enumerate(chain)),
          "Incomplete SysV chain coverage")
    return {"buckets":buckets,"chains":chains,"named_symbols_covered":len(seen),"sha256":digest(data)}



def placements(record):
    return [{"name":name,"output":row["output"],"input":row["input"],"start":int(row["retail"][1],16)&~1,
             "size":row["section_size"]} for name,row in record["owned"].items()]


def selected_symbols(elf,record,*,original=False):
    symbols={}
    for name,row in record["selected"].items():
        address=int(row["address"],16)
        symbol=select(elf,name,address&1 if original else address,kind="code")
        check((symbol.st_info,symbol.st_other,symbol.st_size)==(18,0,row["size"])
              and symbol.is_thumb==(row["mode"]=="Thumb"),f"Selected code ABI differs: {name}")
        symbols[name]=symbol
    check(len({s.st_shndx for s in symbols.values()})==len(SELECTED),"Five distinct selected owners required")
    return symbols


def validate_object(elf,record):
    check((elf.e_type,elf.e_machine,elf.e_flags,elf.e_entry)==(ET_REL,EM_ARM,0x05000000,0)
          and elf.data[:52].hex()==record["original_header"],"Original ARM EABI5 header differs")
    specs=record["owned"]
    symtab=[s for s in elf.symbols if s.table==".symtab"]
    defined={name:select(elf,name,kind=row["kind"]) for name,row in specs.items()}
    ownership={s.st_shndx for s in defined.values()}
    check(len(ownership)==12 and ownership=={s.index for s in elf.sections if s.is_alloc and s.sh_size}
          and len(symtab)==len(elf.symbols)==85 and len(elf.sections)==40 and
          Counter(s.name for s in symtab if s.st_bind and not s.is_undefined)==Counter(specs.keys()),
          "Exact original allocation or typed symbol roster differs")
    imports=[s for s in symtab if s.name and s.is_undefined]
    check(Counter(s.name for s in imports)==Counter(record["undefined"]) and len(imports)==24 and all(
          (s.st_value,s.st_size,s.st_info,s.st_other)==(0,0,16,0) for s in imports),"Original undefined roles differ")
    aliases={}
    for name,owner in record["thunk_local_aliases"].items():
        matches=[s for s in symtab if s.name==name]
        body=defined[owner]
        check(len(matches)==1 and (matches[0].st_value,matches[0].st_size,matches[0].st_info,matches[0].st_other,
              matches[0].st_shndx)==(1,body.st_size,2,0,body.st_shndx),"Local ARM thunk Thumb alias differs")
        aliases[name]=matches[0]
    targets=defined|aliases|{s.name:s for s in imports}
    reloc_tables=[s for s in elf.sections if s.sh_type in (4,9) or s.name.startswith((".rel.",".rela."))]
    all_rel=list(relocations(elf))
    check(len(reloc_tables)==12 and len(all_rel)==55 and sum(elf.sections[i].sh_size for i in ownership)==452,
          "Compiler-owned extent or original relocation totals differ")
    symtab_sec=elf.section(".symtab")
    for name,row in specs.items():
        sym=defined[name]
        kind,binding=row["retail"][4],row["retail"][3]
        check((sym.st_value,sym.st_size,sym.st_info,sym.st_other)==
              (int(row["kind"]=="code" and int(row["retail"][1],16)&1),row["retail"][2],binding*16+kind,row["retail"][5]),
              f"Original definition metadata differs: {name}")
        sec=elf.sections[sym.st_shndx]
        check((sec.name,sec.sh_addr,sec.sh_type,sec.sh_flags,sec.sh_size,sec.sh_addralign,sec.sh_entsize)==
              (row["input"],0,1,row["original_flags"],row["section_size"],row["alignment"],0),
              f"Original section ownership differs: {name}")
        raw=section_bytes(elf,sec)
        check(digest(raw)==row["original_section_sha256"] and raw[sym.st_size:].hex()==row["tail"],
              f"Original body, vtable or uncredited tail differs: {name}")
        check([list(m) for m in mapping(elf,sec,0,sec.sh_size)]==row["map"],"Original ARM/Thumb/data mapping differs")
        tables=[s for s in reloc_tables if s.sh_info==sec.index]
        check(len(tables)==1,"Original owner needs exactly one REL table")
        rel=tables[0]
        check((rel.name,rel.sh_type,rel.sh_flags,rel.sh_addr,rel.sh_size,rel.sh_link,rel.sh_entsize,rel.sh_addralign)==
              (".rel"+sec.name,9,0,0,8*len(row["input_rel"]),symtab_sec.index,8,4),"Original REL section metadata differs")
        active=[r for r in all_rel if r.target_section==sec.index]
        check([[r.location,r.type_id,symtab[r.symbol_index].name,raw[r.location:r.location+4].hex()] for r in active]==
              row["input_rel"] and all(r.symbol_table==".symtab" and r.section==rel.name and r.addend is None
              and r.overlap_width==4 and symtab[r.symbol_index]==targets.get(symtab[r.symbol_index].name) for r in active),
              f"Original REL typed target, offset, kind or implicit addend differs: {name}")
    groups={}
    for g in elf.sections:
        if g.sh_type!=17:
            continue
        raw=section_bytes(elf,g)
        check((g.name,g.sh_link,g.sh_flags,g.sh_addralign,g.sh_entsize,len(raw))==(".group",symtab_sec.index,0,4,4,8)
              and 0<g.sh_info<len(symtab),"Weak group metadata differs")
        flag,member=struct.unpack("<II",raw)
        signature=symtab[g.sh_info]
        check(flag==1 and member in ownership and signature.name not in groups and signature==defined.get(signature.name)
              and member==signature.st_shndx and signature.st_bind==2,"Weak COMDAT membership or signature differs")
        groups[signature.name]=[elf.sections[member].name]
    check(groups==record["weak_comdat"] and len(groups)==6,"Complete weak COMDAT inventory differs")
    check(identity(elf.data)==record["original"],"Whole original differs from the ordinary GCC object")
    return selected_symbols(elf,record,original=True)


def validate_owned_payload(elf,record,*,linked,retail=None):
    owned={}
    for p in placements(record):
        name=p["name"]
        row=record["owned"][name]
        symbol=select(elf,name,int(row["retail"][1],16),kind=row["kind"])
        sec=elf.sections[symbol.st_shndx]
        body=symbol_bytes(elf,symbol)
        flags=5 if row["kind"]=="code" else 6
        check(list(typed(symbol))==row["retail"] and digest(body)==row["retail_sha256"] and
              (retail is None or body==retail.read_at(p["start"],len(body))),f"Retail or linked owned payload differs: {name}")
        pad=len(bytes.fromhex(row["tail"]))
        check(not pad or elf.read_at(p["start"]+len(body),pad).hex()==row["tail"],f"Owned section tail differs: {name}")
        if linked:
            check((sec.name,sec.sh_addr,sec.sh_type,sec.sh_flags,sec.sh_size,sec.sh_addralign,sec.sh_entsize)==
                  (p["output"],p["start"],1,6 if flags==5 else 3,p["size"],row["alignment"],0),
                  f"Linked owner section differs: {name}")
        owned[name]=symbol
        exact_file_load(elf,sec,flags)
        extent=p["size"] if linked else len(body)
        marks=[list(m) for m in mapping(elf,sec,p["start"],extent)]
        expected_marks=row["map"] if linked else row.get("retail_map",row["map"])
        check(marks==expected_marks,f"Owned ARM/Thumb/data mappings differ: {name}")
        if row["kind"]=="code":
            assert_relocation_free(elf,symbol)
            consumer_proof({**p,"scope":row["scope"],"kind":"code","symbol_bytes":len(body)},body)
        else:
            size=p["size"] if linked else len(body)
            check(retail_got.normalize_relocations(elf,p["start"],size)==row["runtime_relocations"],
                  f"Exact vtable runtime relocation roles differ: {name}")
    return owned


def validate_retail(elf,spec,record):
    check(_same_typed(spec,unit_spec(record)) and digest(elf.data)==RETAIL_SHA
          and elf.needed_libraries()==list(DSOS) and retail_bindings(elf,spec)==record["runtime_direct_helpers"],
          "HudElement retail identity, DSOs or external helper differ")
    context=expand(record)
    check(retail_got._inventory_tables(elf)==tuple(context[k] for k in COMMON),"Live retail GOT/PLT inventory differs")
    validate_owned_payload(elf,record,linked=False)
    return record

def validate_map(raw, record, seeds, elf):
    lines = raw.decode("utf-8").splitlines()
    check(raw.count(b"Linker script and memory map") == 1 and b"\0" not in raw, "Malformed HudElement linker map")
    owners = []
    for placement in placements(record):
        row = {"map_symbol":record["observed_normal"]["map_owner_rows"][placement["name"]]}
        name,section = placement["output"],placement["input"]
        selector = f"*original.o({section})"
        block = map_block(lines,name)
        check(len(block) >= 3 and block[1] == selector,"Wrong HudElement map input selector")
        if block[2] == section:
            block[2:4] = [" ".join(block[2:4])]
        bounds = re.fullmatch(re.escape(name) + rf"\s+({HEX})\s+({HEX})",block[0])
        owned = re.fullmatch(re.escape(section) + rf"\s+({HEX})\s+({HEX})\s+original\.o",block[2])
        extent = (placement["start"],placement["size"])
        check(bounds and owned and len(block) == 4
              and all(tuple(int(value,16) for value in m.groups()) == extent for m in (bounds,owned))
              and block[3].split() == row["map_symbol"].split()
              and sum(line.strip() == selector for line in lines) == 1
              and sum(re.match(re.escape(section) + r"(?:\s|$)",line.strip()) is not None for line in lines) == 1,
              f"HudElement original.o must solely own the full map extent: {name}")
        owners.append({**placement,**row})
    return {"sha256":digest(raw),"original_owners":owners,"seeds":map_proof(raw,[],seeds,elf)}


def symbol_proof(elf,context,mapped):
    dynamic=[s for s in elf.symbols if s.table==".dynsym"]
    named=Counter(typed(s) for s in dynamic if s.name)
    introduced=[select(elf,"seed_globals",kind="code"),select(elf,"seed_imports",kind="code")]
    expected=Counter(tuple(row) for row in context["context_symbols"])
    expected.update(typed(s) for s in introduced)
    expected.update(tuple(p["typed_retail"]) for p in mapped)
    check(named==expected and Counter(typed(s) for s in elf.defined_symbols(".symtab") if s.st_bind)==
          Counter(row for row in expected.elements() if not row[-1]),"Full typed dynsym or defined symtab inventory differs")
    names={p["name"] for p in mapped}
    contexts={row[0] for row in context["context_symbols"] if not row[-1]}
    sections={p["output"]:elf.section(p["output"]).index for p in mapped}
    expected_owned={p["name"]:sections[p["output"]] for p in mapped}
    for s in elf.symbols:
        if s.name in names:
            check(s.st_shndx==expected_owned[s.name],"Owned symbol still resolved to ABS or a foreign section")
        elif s.name in contexts:
            check(s.st_shndx==SHN_ABS,"Context metadata unexpectedly provides storage")
    unnamed=[s for s in dynamic if not s.name]
    check(unnamed and (unnamed[0].st_shndx,unnamed[0].st_value,unnamed[0].st_info,unnamed[0].st_size,unnamed[0].st_other)==
          (0,0,0,0,0) and len({s.st_shndx for s in unnamed})==len(unnamed) and all(
              s.st_shndx in sections.values() and (s.st_info,s.st_size,s.st_other)==(3,0,0)
              and s.st_value==elf.sections[s.st_shndx].sh_addr for s in unnamed[1:]),"Unexpected local dynsym roles")
    got=[s for s in elf.symbols if s.name=="_GLOBAL_OFFSET_TABLE_"]
    check(len(got)==1 and got[0].st_shndx==SHN_ABS and got[0].table==".symtab" and
          typed(got[0])==("_GLOBAL_OFFSET_TABLE_",hex(GOT),0,0,1,2,False),"GOT symbol does not resolve")
    return {"named_dynamic":len(list(expected.elements())),"unnamed_dynamic":[asdict(s) for s in unnamed],
            "named_original_owners":expected_owned}


def loader_proof(elf,mapped):
    ident,kind,machine,version,entry,phoff,shoff,flags,ehsize,phsize,phnum,shsize,shnum,shstrndx=struct.unpack_from(
        "<16sHHIIIIIHHHHHH",elf.data)
    check(ident==ELF_IDENT and (kind,machine,version,entry,flags)==(3,40,1,ENTRY,0x05000002)
          and (phoff,ehsize,phsize,shsize)==(52,52,32,40) and 0<shstrndx<shnum
          and phoff+phsize*phnum<=shoff and shoff+shsize*shnum<=len(elf.data),"Noncanonical linked ELF header")
    expected={".plt":5,".dynamic":6,".got":6,".seeds":5,".hash":4,".dynsym":4,".dynstr":4,".rel.dyn":4,".rel.plt":4}
    expected.update({p["output"]:5 if p["kind"]=="code" else 6 for p in mapped})
    allocated=[s for s in elf.sections if s.is_alloc and s.sh_size]
    check(Counter(s.name for s in allocated)==Counter(expected.keys()),"Unexpected allocated dynamic output")
    headers=program_headers(elf)
    loads=headers[:-2]
    check(len(headers)==phnum and len(loads)>0 and all(h[0]==1 for h in loads) and loads[0][1]==0
          and headers[-1]==(0x6474e551,0,0,0,0,0,7,4),"Unexpected PHDR types, header origin or GNU_STACK")
    membership={i:[] for i in range(len(loads))}
    for section in allocated:
        index=exact_file_load(elf,section,expected[section.name])["index"]
        check(index in membership,"Allocation lacks a canonical PT_LOAD")
        membership[index].append(section)
    details=[]
    for index,row in enumerate(loads):
        _,off,address,physical,filesz,memsz,access,align=row
        contents=sorted(membership[index],key=lambda sec:sec.sh_offset)
        check(contents and 0<filesz==memsz<=len(elf.data)-off and address==physical and align==4096 and
              off%align==address%align and all(expected[s.name]==access for s in contents),"Bad LOAD composition or bounds")
        origin=contents[0].sh_addr&~4095 if index==0 else contents[0].sh_addr
        cursor=phoff+phsize*phnum if index==0 else off
        check(address==origin,"LOAD extends before any owned contents")
        for s in contents:
            check(s.sh_offset>=cursor and not any(elf.data[cursor:s.sh_offset]),"Foreign LOAD gap bytes")
            cursor=s.sh_offset+s.sh_size
        check(cursor==off+filesz,"Unowned LOAD tail")
        details.append({"program_header":list(row),"contents":[s.name for s in contents],
                        "sha256":digest(elf.data[off:off+filesz])})
    for offset,size in ((1,4),(2,5)):
        spans=sorted((row[offset],row[offset]+row[size]) for row in loads)
        check(all(a[1]<=b[0] for a,b in zip(spans,spans[1:])),"Overlapping LOAD ranges")
    dy,got,plt,rel,jump,syms,strings,hash_section=(elf.section(n) for n in
        (".dynamic",".got",".plt",".rel.dyn",".rel.plt",".dynsym",".dynstr",".hash"))
    check(headers[-2]==(2,dy.sh_offset,dy.sh_addr,dy.sh_addr,dy.sh_size,dy.sh_size,6,4)
          and (dy.sh_type,dy.sh_flags,dy.sh_addr,dy.sh_size,dy.sh_entsize,dy.sh_link)==(6,3,0x673aa0,208,8,strings.index)
          and rel.sh_link==jump.sh_link==syms.index and jump.sh_info==plt.index
          and syms.sh_link==strings.index and hash_section.sh_link==syms.index and rel.sh_addr+rel.sh_size==jump.sh_addr
          and (rel.sh_type,jump.sh_type,syms.sh_type,strings.sh_type,hash_section.sh_type)==(9,9,11,3,5)
          and (rel.sh_entsize,jump.sh_entsize,syms.sh_entsize)==(8,8,16) and (rel.sh_size,jump.sh_size)==(3227*8,303*8)
          and [s for s in elf.sections if s.sh_type in (4,9)]==[rel,jump],"Wrong loader section links, sizes or reloc inventory")
    dynstr=elf.read_at(strings.sh_addr,strings.sh_size)
    named=[]
    check(dynstr.startswith(b"\0") and dynstr.endswith(b"\0"),"Bad DT_STRTAB framing")
    for name in DSOS:
        token=b"\0"+name.encode("ascii")+b"\0"
        pos=dynstr.find(token)
        check(pos>=0 and dynstr.find(token,pos+1)==-1,"Nonunique complete DT_NEEDED name")
        named.append((1,pos+1))
    rels=list(struct.iter_unpack("<II",elf.read_at(rel.sh_addr,rel.sh_size)))
    jumps=list(struct.iter_unpack("<II",elf.read_at(jump.sh_addr,jump.sh_size)))
    symcount=syms.sh_size//16
    relative=3216
    check([value for _,value in rels[:relative]]==[23]*relative and
          Counter(value&255 for _,value in rels[relative:])=={21:7,2:4} and
          all(0<value>>8<symcount for _,value in rels[relative:]) and
          all(value&255==22 and 0<value>>8<symcount for _,value in jumps),"Invalid relocation order or dynsym indices")
    active=[*named,(16,0),(4,hash_section.sh_addr),(5,strings.sh_addr),(6,syms.sh_addr),(10,strings.sh_size),(11,16),
            (3,GOT),(2,jump.sh_size),(20,17),(23,jump.sh_addr),(17,rel.sh_addr),(18,rel.sh_size),(19,8),(0x6ffffffa,relative)]
    observed=list(struct.iter_unpack("<II",elf.read_at(dy.sh_addr,dy.sh_size)))
    check(tuple(t for t,_ in active)==DYNAMIC_TAGS and observed==active+[(0,0)]*DYNAMIC_NULL_ROWS,
          "Canonical DT tag, pointer, order, count or zero tail differs")
    sysv=verify_sysv(elf,hash_section,symcount)
    return {"elf_header":elf.data[:52].hex(),"phdrs":[list(h) for h in headers],"file_loads":details,
            "dynamic_active_tags":[list(r) for r in active],"dynamic_relative_prefix":relative,"sysv_hash":sysv}


def validate_linked(elf,record,context,seeds,raw_map,*,retail=None):
    check((elf.e_type,elf.e_machine,elf.e_flags,elf.e_entry)==(ET_DYN,EM_ARM,0x05000002,0xb094c0)
          and elf.needed_libraries()==list(DSOS),"HudElement linked ELF format or DSO order differs")
    mapped=placements(record)
    for p in mapped:
        row=record["owned"][p["name"]]
        p.update(kind=row["kind"],symbol_bytes=row["retail"][2],typed_retail=row["retail"])
    proof_record=record["observed_normal"]
    owned=validate_owned_payload(elf,record,linked=True,retail=retail)
    check(len({s.st_shndx for s in owned.values()})==12,"Twelve distinct original input owners required")
    got,data=got_context._section(elf,".got",context["got"])
    plt,_=got_context._section(elf,".plt",context["plt"])
    sites=list(relocations(elf))
    got_rows=got_context._got_relocations(elf,sites,got,data)
    tables=[p for p in mapped if p["kind"]=="data"]
    check(got_context._multiset(got_rows)==got_context._multiset(context["got"]["relocations"])
          and len(got_rows)==3497 and Counter(r.section for r in sites)=={".rel.dyn":3227,".rel.plt":303}
          and all(GOT<=r.location<GOT+14000 or any(p["start"]<=r.location<p["start"]+p["symbol_bytes"] for p in tables)
                  for r in sites),"Complete GOT or owned table runtime scope differs")
    if retail is not None:
        check(all(elf.read_at(s.sh_addr,s.sh_size)==retail.read_at(s.sh_addr,s.sh_size) for s in (got,plt)),
              "HudElement live GOT or PLT bytes differ")
    got_context._global_bindings(elf,context,got,data,got_rows,set(owned))
    imports=[retail_got.symbol_metadata(s) for s in elf.symbols if s.table==".dynsym" and s.is_undefined and s.name]
    check(len(imports)==310 and got_context._multiset(imports)==got_context._multiset(context["imports"]),
          "HudElement complete dynamic imports differ")
    syms=symbol_proof(elf,context,mapped)
    actual_unnamed=[[row["name"],row["st_shndx"],row["st_value"],row["st_size"],row["st_info"],row["st_other"]]
                    for row in syms["unnamed_dynamic"]]
    check(actual_unnamed==proof_record["unnamed_dynamic"] and syms["named_dynamic"]==26632,"Exact linked symbol scopes differ")
    for alias,owner in record["thunk_local_aliases"].items():
        selected=owned[owner]
        found=[s for s in elf.symbols if s.name==alias]
        check(len(found)==1 and (found[0].table,found[0].st_value,found[0].st_size,found[0].st_info,
              found[0].st_other,found[0].st_shndx)==(".symtab",selected.st_value,selected.st_size,2,0,selected.st_shndx),
              "Linked Thumb thunk alias differs")
    recorded_loader=proof_record["loader"]
    validate_load_fingerprints(elf,{"program_headers":recorded_loader["phdrs"],
        "load_file_sha256":[row["sha256"] for row in recorded_loader["file_loads"]]})
    check(loader_proof(elf,mapped)==recorded_loader,"Full observed ELF loader or exact LOAD bytes differ")
    map_record=validate_map(raw_map,record,seeds,elf)
    seed_proof=verify_linked_seeds(elf,seeds,context)
    check(seed_proof["import"]["complete_veneer_paths"]==303 and identity(elf.data)==proof_record["elf"],
          "HudElement seed path inventory or exact ordinary ELF differs")
    return {"elf":identity(elf.data),"map":map_record,"seeds":seed_proof,"code_bytes":154,
            "owned_main_vtable_bytes":124,"weak_context_bytes":168,"uncredited_table_and_code_padding_bytes":14,
            "credit":ZERO}



def render(context, record):
    sources = retail_got._render_sources(context)
    script = ["SECTIONS {", " .plt 0x27e3c8 : { *(.plt) }",
              *[f" {p['output']} {p['start']:#x} : {{ *original.o({p['input']}) }}" for p in placements(record)],
              " .dynamic 0x673aa0 : { *(.dynamic) }", " .got 0x673b88 : { *(.got.plt) *(.got) }",
              " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }",
              " .hash 0xc00000 : { *(.hash) }", " .dynsym : { *(.dynsym) }", " .dynstr : { *(.dynstr) }",
              " .rel.dyn : { *(.rel.dyn) *(.rel.got) *(.rel.data.rel.ro*) }",
              " .rel.plt : { *(.rel.plt) }", "}", ""]
    return {**sources,"script":("context.ld","\n".join(script))}


def build_context(obj, output, spec, *, tool, retail=None):
    record = validate_spec(spec)
    obj,output = Path(obj).absolute(),Path(output).absolute()
    check(obj.name == UNIT+".o" and output.name == UNIT+".elf" and obj.parent == output.parent
          and obj.resolve() == obj and output.resolve() == output, "HudElement destructor original/output path differs")
    original = ElfFile.load(str(obj))
    validate_object(original,record)
    if retail is not None:
        validate_retail(retail,spec,record)
    context = expand(record)
    binaries = {name:_binary(name) for name in ("gcc","as","ld")}
    dsos = _dsos(binaries["gcc"])
    check([{"name":path.name,**identity(path.read_bytes())} for path in dsos] == context["dsos"],
          "HudElement destructor DSO order or byte pins differ")
    for path in dsos:
        dso = ElfFile.load(str(path))
        check(dso.soname() == path.name and dso.e_type == ET_DYN and dso.e_machine == EM_ARM
              and dso.e_flags >> 24 in (4,5), "HudElement destructor DSO ABI differs")
    inputs = [obj, ROOT/SOURCE, ROOT/LICENSE, ROOT/CONTEXT, ROOT/BASE, *binaries.values(), *dsos]
    if retail is not None:
        path = Path(retail.path).resolve()
        check(retail_blob(path) == retail.data, "HudElement destructor live retail changed")
        inputs.append(path)
    check(not output.exists() or all(not output.samefile(path) for path in inputs),
          "HudElement destructor output aliases an input")
    hashes = _hashes(inputs)
    check(hashes[str(obj)] == digest(original.data) and hashes[str((ROOT/CONTEXT).resolve())] == CONTEXT_SHA
          and hashes[str((ROOT/BASE).resolve())] == BASE_SHA
          and all(hashes[str((ROOT/row["path"]).resolve())] == row["sha256"] for row in (record["source"],record["license"])),
          "HudElement destructor validated inputs changed")
    work = Path(mkdtemp(prefix=UNIT+".context-", dir=output.parent))
    with (work/"original.o").open("xb") as copy:
        copy.write(original.data)
    hashes[str(work/"original.o")] = digest(original.data)
    sources = {}
    for role,(filename,source) in render(context,record).items():
        raw = source.encode("ascii")
        if filename in record["artifacts"]:
            check(identity(raw) == record["artifacts"][filename], f"HudElement regenerated artifact differs: {filename}")
        path = sources[role] = work/filename
        with path.open("xb") as handle:
            handle.write(raw)
    hashes.update(_hashes(sources.values()))
    commands = []

    def invoke(name,*args):
        _unchanged(hashes)
        result = tool(name,*args,cwd=work)
        check(result.returncode == 0 and list(map(str,result.args[1:])) == list(map(str,args))
              and Path(shutil.which(result.args[0]) or result.args[0]).resolve() == binaries[name],
              "HudElement destructor observed command differs")
        commands.append(list(map(str,result.args)))
        _unchanged(hashes)

    seeds = {}
    for role in ("global_source","import_source"):
        target = sources[role].with_suffix(".o")
        invoke("gcc",*retail_got.HARNESS_FLAGS,"-c",sources[role],"-o",target.name)
        seed = ElfFile.load(str(target))
        check(identity(seed.data) == record["artifacts"][target.name], "HudElement seed bytes differ")
        hashes[str(target)] = digest(seed.data)
        seeds[target.name] = seed
    validate_seed_objects(*seeds.values())
    globals_used = {row["name"] for row in context["global_references"]}
    for role,late in (("early_metadata",False),("late_metadata",True)):
        source = sources[role]
        target = source.with_suffix(".o")
        invoke("as","-march=armv5te","-meabi=5","-o",target.name,source.name)
        _metadata_object(target,[row for row in context["context_symbols"] if (row[0] in globals_used) == late])
        metadata = ElfFile.load(str(target))
        check(not list(relocations(metadata)) and identity(metadata.data) == record["artifacts"][target.name],
              "HudElement metadata relocations or whole bytes differ")
        hashes[str(target)] = digest(metadata.data)
    fresh,link_map = work/"linked.elf",work/"context.map"
    invoke("ld","-shared","-Bsymbolic","-L",dsos[0].parent,"-rpath-link",dsos[0].parent,
           "-T",sources["script"].name,"-Map",link_map.name,"-o",fresh.name,"early-context.o",*dsos,
           "global-seed.o","import-seed.o","original.o","late-context.o")
    linked = ElfFile.load(str(fresh))
    proof = validate_linked(linked,record,context,seeds,link_map.read_bytes(),retail=retail)
    _unchanged(hashes)
    check(fresh.read_bytes() == linked.data and digest(link_map.read_bytes()) == proof["map"]["sha256"],
          "HudElement destructor outputs changed during proof")
    (work/"provenance.json").write_text(json.dumps({"commands":commands,"proof":proof,"input_sha256":hashes,
        "retail_mode":"recorded_replay" if retail is None else "live","credit":ZERO},indent=2)+"\n",encoding="utf-8")
    os.replace(fresh,output)
    published = ElfFile.load(str(output))
    check(published.data == linked.data, "HudElement destructor published image differs")
    return published

def diagnostic_reference(elf, record, asm_symbol):
    check(digest(elf.data) == RETAIL_SHA, "HudElement diagnostic reference requires pinned retail")
    sources = [".syntax unified\n"]
    for name,row in record["selected"].items():
        symbol = select(elf,name,int(row["address"],16),kind="code")
        check(identity(symbol_bytes(elf,symbol)) == {"size":row["size"],"sha256":row["sha256"]},
              f"HudElement diagnostic retail span differs: {name}")
        source = asm_symbol(elf,symbol)
        if not symbol.is_thumb:
            label = f"\n{name}:\n"
            check(source.count(label) == 1,"Missing ARM reference label")
            source = source.replace(label,f"\n.arm\n{name}:\n",1)
        if row["tail"]:
            source += ".byte " + ",".join(hex(byte) for byte in bytes.fromhex(row["tail"])) + "\n"
        sources.append(source)
    return "\n".join(sources).encode("ascii")


def diagnostic_mapping_batches(record):
    groups = {mark:[] for mark in ("$a","$t","$d")}
    for name,row in record["selected"].items():
        for mark,offset in row["map"]:
            groups[mark].append(f"--redefine-sym={mark}.{name}.{offset}={mark}")
    check(tuple(map(len,groups.values())) == (2,3,4), "Wrong HudElement mixed mapping batch inventory")
    return [tuple(values[index] for values in groups.values() if index < len(values)) for index in range(4)]


def diagnostic_view_args(image, source, output, record):
    check(image.e_type == ET_DYN and source != output, "HudElement diagnostic view requires a separate normal ELF")
    sections = sorted(record["owned"][name]["output"] for name in SELECTED)
    return [*[f"--only-section={name}" for name in sections],"--strip-all",
            *[f"--rename-section={sec}=.text.{name}" for name in SELECTED for sec in (record["owned"][name]["output"],)],
            *[f"--change-section-address={name}=0" for name in sections],
            *[f"--keep-symbol={name}" for name in SELECTED],
            "--keep-symbol=$t","--keep-symbol=$d","--keep-symbol=$a",source,output]


def validate_diagnostic_view(view, record, *, linked):
    kind = ET_DYN if linked else ET_REL
    flags = 0x05000002 if linked else 0x05000000
    check((view.e_type,view.e_machine,view.e_flags) == (kind,EM_ARM,flags) and not list(relocations(view)),
          "HudElement diagnostic view ABI or relocation scope differs")
    selected = selected_symbols(view,record,original=True)
    check(Counter(s.name for s in view.defined_symbols(".symtab") if s.st_bind and s.name) == Counter(SELECTED)
          and {s.st_shndx for s in selected.values()} == {s.index for s in view.sections if s.is_alloc and s.sh_size},
          "HudElement code-only diagnostic view has foreign definitions or allocations")
    for name,symbol in selected.items():
        section = view.sections[symbol.st_shndx]
        row = record["selected"][name]
        check((section.name,section.sh_addr,section.sh_size,section.sh_type,section.sh_flags,section.sh_addralign) ==
              (row["input"],0,row["section_size"],1,6,4)
              and digest(symbol_bytes(view,symbol)) == row["sha256"]
              and section_bytes(view,section)[row["size"]:].hex() == row["tail"], "HudElement diagnostic payload or tail differs")
        check(sorted(mapping(view,section,0,section.sh_size)) ==
              sorted((mark,offset,0,0,0) for mark,offset in row["map"]), "HudElement diagnostic mapping differs")
    return {"view":identity(view.data),"selected_code_bytes":154,"uncredited_tail_bytes":2,"credit":ZERO}


def prepare_diagnostic_target(retail, output, spec, *, tool, asm_symbol):
    record = validate_spec(spec)
    output = Path(output).absolute()
    check(output.name == UNIT+".o" and output.resolve() == output, "HudElement diagnostic reference path differs")
    work = Path(mkdtemp(prefix=UNIT+".target-",dir=output.parent))
    source,raw,stripped = (work / name for name in ("retail.s","retail.raw.o","retail.stripped.o"))
    source.write_bytes(diagnostic_reference(retail,record,asm_symbol))
    tool("as","-march=armv5te","-meabi=5","-o",raw,source)
    tool("objcopy","--strip-symbol=$a","--strip-symbol=$t","--strip-symbol=$d",raw,stripped)
    previous = stripped
    for number,batch in enumerate(diagnostic_mapping_batches(record),1):
        target = work / f"retail.maps-{number}.o"
        tool("objcopy",*batch,previous,target)
        previous = target
    proof = validate_diagnostic_view(ElfFile.load(str(previous)),record,linked=False)
    check(proof["view"] == record["observed_objdiff"]["retail_reference"], "Exact stock reference differs")
    os.replace(previous,output)
    check(identity(output.read_bytes()) == proof["view"], "Published HudElement reference differs")
    return proof


def prepare_diagnostic_view(linked, output, spec, *, tool):
    record = validate_spec(spec)
    source,output = Path(linked.path).resolve(strict=True),Path(output).absolute()
    proof_path = output.with_suffix(".json")
    check(output.name == UNIT+".objdiff.elf" and output.resolve() == output
          and all(source != path and (not path.exists() or not source.samefile(path)) for path in (output,proof_path))
          and (not output.exists() or not proof_path.exists() or not proof_path.samefile(output)),
          "HudElement normal ELF, view and provenance must be distinct")
    original = source.read_bytes()
    check(original == linked.data and identity(original) == record["observed_normal"]["elf"],
          "HudElement diagnostic source is not the canonical ordinary ELF")
    work = Path(mkdtemp(prefix=UNIT+".view-",dir=output.parent))
    candidate = work/output.name
    tool("objcopy",*diagnostic_view_args(linked,source,candidate,record))
    proof = validate_diagnostic_view(ElfFile.load(str(candidate)),record,linked=True)
    check(proof["view"] == record["observed_objdiff"]["linked_view"], "Exact stock linked diagnostic differs")
    check(source.read_bytes() == original, "HudElement diagnostic conversion changed the ordinary ELF")
    os.replace(candidate,output)
    provenance = {"purpose":"diagnostic_only_no_credit","source":source.name,"source_sha256":digest(original),
                  "view_sha256":proof["view"]["sha256"], "selected":record["selected"],"credit":ZERO}
    (work/"view.json").write_text(json.dumps(provenance,indent=2)+"\n",encoding="utf-8")
    os.replace(work/"view.json",proof_path)
    check(source.read_bytes() == original and identity(output.read_bytes()) == proof["view"],
          "Published HudElement linked view differs")
    return proof
