"""Closed ordinary-link proof for the three Miami Weapon destructors."""
from collections import Counter
import json
import os
from pathlib import Path
import re
import shutil
import struct
from tempfile import mkdtemp

from . import got_context, retail_got
from .achievement_update_rule import exact_file_load
from .character_onspawn_context import validate_seed_objects
from .elf import ElfFile, EM_ARM, ET_DYN, ET_REL, SHN_ABS
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .hit_warning_constructors import BASE, BASE_SHA, COMMON, DSOS, FLAGS, ZERO
from .hit_warning_destructors import check, identity, section_bytes, mapping
from .mission_condition_be_quick_destructors import render as render_destructors
from .nobits_globals import _same_typed
from .project import ROOT, assert_relocation_free, digest, relocations, retail_blob, select, symbol_bytes
from .side_mission_next_timer import validate_load_fingerprints
from .statistics_constructor_context import canonical_sha
from .statistics_constructor_link import HEX, map_block, map_proof, typed
from .statistics_constructor_seeds import verify_linked_seeds
from .thumb_calls import retail_bindings

MODE = "miami_weapon_dtors_v1"
PROFILE = "miami-weapon-destructors-v1"
UNIT = "weapon-destructors"
SOURCE = "src/game/combat/WeaponDestructors.cpp"
LICENSE = "src/game/world/WCH-LICENSE.txt"
CONTEXT = "config/android-arm-weapon-destructors-context.json"
CONTEXT_SHA = "077c2d37d1e8676e705b1fde56fa1a3418733616ea057c7731316ee039247616"
RETAIL_SHA = "ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21"
D0, D1, D2 = (f"_ZN6WeaponD{i}Ev" for i in range(3))
SELECTED = (D1,D2,D0)
VTABLE = "_ZTV6Weapon"
ALLOCATIONS = (*SELECTED,VTABLE)
GOT = 0x673B88
GROUP_FLAGS = (5,5,6,6,5,4)
HELPERS = ("_Z12dropAllInOnePN6glitch5scene10ISceneNodeE","_ZN11LevelObjectD2Ev","_ZdlPv")


def context_record(root=ROOT):
    raw = (root/CONTEXT).read_bytes()
    check(digest(raw)==CONTEXT_SHA,"Weapon destructor context differs")
    return json.loads(raw)


def unit_spec(record):
    return {"source":SOURCE,"flags":list(FLAGS),"symbols":{
                name:{"kind":"code","address":row["address"]} for name,row in record["selected"].items()},
            "verification_mode":MODE,"context":CONTEXT,"context_sha256":CONTEXT_SHA,
            "external_functions":record["runtime_direct_helpers"],"external_globals":{}}


def validate_ownership(record):
    """Separate selected code, table storage and unclaimed file alignment."""
    allocations = record["allocations"]
    check(tuple(record["selected"]) == SELECTED and tuple(p["name"] for p in allocations) == ALLOCATIONS,
          "Weapon ownership or order differs")
    for p, address, size, tail in zip(allocations, (0x2c76f0,0x2c7790,0x2c777c,0x6440b8),
                                      (140,140,18,220), ("","","c046","00000000"), strict=True):
        check((p["address"],p["symbol_bytes"],p["file_tail"],p["allocated_bytes"]) ==
              (address,size,tail,size+len(tail)//2), "Weapon allocation or tail differs")
        if p["name"] != VTABLE:
            check(_same_typed(record["selected"][p["name"]],
                              {"address":hex(address|1),"size":size,"sha256":p["sha256"]}),
                  "Weapon selected scope differs")
    first, second, deleting, table = allocations
    cleanup = [[60,10,HELPERS[0]],[122,10,HELPERS[1]],[132,25,"_GLOBAL_OFFSET_TABLE_"],[136,26,VTABLE]]
    check(first["input_relocations"] == second["input_relocations"] == cleanup
          and deleting["input_relocations"] == [[4,10,D1],[10,10,HELPERS[2]]],
          "Weapon code relocation identity differs")
    entries = table["input_relocations"]
    check([(off,kind) for off,kind,_ in entries] == [(i,2) for i in range(8,220,4)]
          and entries[3][2] == D1 and entries[4][2] == D0, "Weapon table ownership differs")
    deps = {name for _,_,name in entries} - set(SELECTED)
    bindings = record["auxiliary_absolute_bindings"]
    check(len(deps) == 51 and len(bindings) == 54 and {row[0] for row in bindings} == deps | set(HELPERS),
          "Weapon external binding inventory differs")
    values = {row[0]:row[1] for row in bindings}
    values.update({name:record["selected"][name]["address"] for name in SELECTED})
    check([(row["offset"],row["type"],row["raw_value"]) for row in record["vt_runtime_relocations"]]
          == [(off,23,values[name]) for off,_,name in entries], "Weapon runtime table bindings differ")


def validate_spec(spec, root=ROOT):
    record = context_record(root)
    validate_ownership(record)
    check(_same_typed(spec,unit_spec(record)) and set(record["runtime_direct_helpers"])==set(HELPERS)
          and record["profile"]==PROFILE and record["schema_version"]==1
          and _same_typed(record["credit"],ZERO) and record["flags"]==list(FLAGS),
          "Weapon destructor family, ownership or flags differ")
    for path,key in ((SOURCE,"source"),(LICENSE,"license")):
        check(record[key]=={"path":path,**identity((root/path).read_bytes())},
              f"Weapon destructor {key} differs")
    return record


def validate_unit_record(spec, runtime, record):
    validate_ownership(record)
    check(_same_typed(spec,unit_spec(record)),"Weapon destructor unit specification differs")
    selected=[r for r in record["selected"].values() if r["sha256"]==runtime.get("sha256")]
    check(len(selected)==1 and _same_typed(runtime,{"origin":"game","section":".text","size":selected[0]["size"],
          "sha256":selected[0]["sha256"],"verification":"got_linked_code",
          "external_functions":record["runtime_direct_helpers"],"external_globals":{},
          "context_profile":PROFILE,"context_sha256":CONTEXT_SHA}),"Weapon recorded selected proof differs")
    return record["runtime_direct_helpers"]


def expand(record, root=ROOT):
    raw=(root/BASE).read_bytes()
    check(record["got_base"]=={"path":BASE,**identity(raw)} and digest(raw)==BASE_SHA,
          "Shared Weapon GOT base differs")
    base=json.loads(raw)
    check(base["retail"]["sha256"]==record["retail_sha256"]==RETAIL_SHA
          and [d["name"] for d in base["dsos"]]==list(DSOS),"Weapon retail carrier or SDK differs")
    # Undo the baseline AnimObject exclusions before removing this object's definitions.
    rows=base["context_symbols"].copy()
    for index,row in ((12197,["_ZN10AnimObjectC2Ev","0x36306d",44,1,2,0,False]),
                      (17046,["_ZN10AnimObjectC1Ev","0x363041",44,1,2,0,False])):
        rows.insert(index,row)
    declarations=[r for r in rows if r[0] not in ALLOCATIONS]
    check(len(rows)-len(declarations)==4 and len({r[0] for r in declarations})==len(declarations)
          and record["got_declarations"]=={"count":len(declarations),"sha256":canonical_sha(declarations)},
          "Weapon complete ABS context order differs")
    return {**{key:base[key] for key in COMMON},"context_symbols":declarations,"dsos":base["dsos"],
            "schema_version":1,"profile":PROFILE,"retail":base["retail"],"credit":ZERO,
            "context_symbol_fields":retail_got.SYMBOL_FIELDS}


def validate_markers(elf, section, start, size, expected, *, retail=False):
    found=mapping(elf,section,start,size)
    if retail:
        found=[(row[0].split(".",1)[0],*row[1:]) for row in found]
    check(found==[tuple(row) for row in expected],f"Weapon exact mapping differs: {section.name}")



def validate_object(elf, record):
    check((elf.e_type,elf.e_machine,elf.e_flags,elf.e_entry)==(ET_REL,EM_ARM,0x05000000,0),
          "Weapon compiler object ABI differs")
    sections={s.name:s for s in elf.sections if s.is_alloc and s.sh_size}
    check(len(sections)==4 and set(sections)=={p["input"] for p in record["allocations"]},
          "Weapon original has extra or missing allocated ownership")
    static=[s for s in elf.symbols if s.table==".symtab"]
    check(Counter(s.name for s in static if s.st_bind and not s.is_undefined)==Counter(ALLOCATIONS),
          "Weapon original exports an unrelated definition or alias")
    sites=list(relocations(elf))
    check(len(sites)==63 and all(r.symbol_table==".symtab" and r.addend is None and r.overlap_width==4 for r in sites),
          "Weapon original complete relocation inventory differs")
    for p in record["allocations"]:
        name=p["name"]
        table=name==VTABLE
        symbol=select(elf,name,int(not table),kind="data" if table else "code")
        sec=sections[p["input"]]
        check(symbol.st_shndx==sec.index and (symbol.st_size,symbol.st_info,symbol.st_other)==
              (p["symbol_bytes"],17 if table else 18,0)
              and (sec.sh_addr,sec.sh_type,sec.sh_flags,sec.sh_size,sec.sh_addralign,sec.sh_entsize)==
                  (0,1,3 if table else 6,p["allocated_bytes"],p["align"],0),
              f"Weapon original owned section metadata differs: {name}")
        roles=[[r.location,r.type_id,static[r.symbol_index].name] for r in sites if r.target_section==sec.index]
        check(roles==p["input_relocations"],f"Weapon original relocation roles differ: {name}")
        validate_markers(elf,sec,0,sec.sh_size,p["markers"])
        check(digest(section_bytes(elf,sec))==p["raw_allocation_sha256"],f"Weapon original allocation bytes differ: {name}")
    check(identity(elf.data)==record["observed_original"],"Whole Weapon compiler object differs")


def validate_retail(elf, spec, record):
    check(_same_typed(spec,unit_spec(record)) and digest(elf.data)==RETAIL_SHA and elf.needed_libraries()==list(DSOS)
          and retail_bindings(elf,spec)==record["runtime_direct_helpers"],"Weapon retail or cleanup helper identities differ")
    for p in record["allocations"]:
        table=p["name"]==VTABLE
        symbol=select(elf,p["name"],int(p["public_symbol"][1],16),kind="data" if table else "code")
        check(list(typed(symbol))==p["public_symbol"]
              and digest(elf.read_at(p["address"],p["allocated_bytes"]))==p["allocated_sha256"],
              f"Weapon retail extent or adjacent original-owner tail differs: {p['name']}")
        section=elf.sections[symbol.st_shndx]
        exact_file_load(elf,section,6 if table else 5)
        if table:
            check(retail_got.normalize_relocations(elf,p["address"],p["allocated_bytes"])==record["vt_runtime_relocations"],
                  "Weapon retail vtable runtime roles differ")
        else:
            assert_relocation_free(elf,symbol)
            validate_markers(elf,section,p["address"],p["symbol_bytes"],p["markers"])
    return record


def validate_loader(elf, record):
    expected=record["loader"]
    check((elf.e_type,elf.e_machine,elf.e_flags,elf.e_entry)==(ET_DYN,EM_ARM,0x05000002,0xB094C0)
          and elf.data[:52].hex()==expected["elf_header"] and elf.needed_libraries()==list(DSOS),
          "Weapon ordinary ELF header differs")
    check([list(row) for row in elf.dynamic_entries()]==expected["dynamic_entries"],
          "Weapon dynamic tags differ")
    headers=validate_load_fingerprints(elf,expected)
    groups=expected["load_sections"]
    allocated=[s for s in elf.sections if s.is_alloc and s.sh_size]
    check(Counter(s.name for s in allocated)==Counter(n for group in groups for n in group)
          and len(headers)==8 and [r[0] for r in headers]==[1]*6+[2,0x6474e551],
          "Weapon ordinary allocation or program headers differ")
    for index,(group,flags) in enumerate(zip(groups,GROUP_FLAGS,strict=True)):
        check(all(exact_file_load(elf,elf.section(n),flags)["index"]==index for n in group),
              "Weapon ordinary allocation has an unexpected LOAD owner")
    shoff,=struct.unpack_from("<I",elf.data,32)
    trailer=expected["section_trailer"]
    end=shoff+len(elf.sections)*40
    check((shoff,end)==(trailer["section_headers_offset"],trailer["section_headers_end"])
          and digest(elf.data[shoff:end])==trailer["section_headers_sha256"],
          "Weapon GNU section headers differ")
    for name,entry in trailer["ancillary"].items():
        section=elf.section(name)
        check((section.sh_offset,section.sh_size,digest(section_bytes(elf,section)))==
              (entry["offset"],entry["size"],entry["sha256"]),f"Weapon ancillary ELF bytes differ: {name}")
    check(identity(elf.data)==record["observed_linked"],"Whole Weapon ordinary ELF differs")


def validate_map(raw, record, seeds, elf):
    lines=raw.decode("utf-8").splitlines()
    check(raw.count(b"Linker script and memory map")==1 and b"\0" not in raw,"Malformed Weapon link map")
    ordered=[line[5:] for line in lines if line.startswith("LOAD ")]
    outputs=[line for line in lines if line.startswith("OUTPUT(")]
    check(ordered[:1]==["early-context.o"] and [Path(path).name for path in ordered[1:8]]==list(DSOS)
          and ordered[8:]==["global-seed.o","import-seed.o","original.o","late-context.o"]
          and len(outputs)==1 and re.fullmatch(r"OUTPUT\(linked\.elf elf32-littlearm\)",outputs[0]),
          "Weapon ordered map input owners or output differ")
    for p in record["allocations"]:
        output,source=p["output"],p["input"]
        selector=f"*original.o({source})"
        block=map_block(lines,output)
        check(len(block)>=3 and block[1]==selector,"Weapon sole input selector differs")
        if block[2]==source:
            check(len(block)>=4, "Truncated Weapon map entry")
            block[2:4]=[" ".join(block[2:4])]
        head=re.fullmatch(re.escape(output)+rf"\s+({HEX})\s+({HEX})",block[0])
        contribution=re.fullmatch(re.escape(source)+rf"\s+({HEX})\s+({HEX})\s+original\.o",block[2])
        symbol=re.fullmatch(rf"({HEX})\s+"+re.escape(p["map_display"]),block[3]) if len(block)==4 else None
        extent=(p["address"],p["allocated_bytes"])
        check(head and contribution and symbol and int(symbol[1],16)==p["address"]
              and all(tuple(int(v,16) for v in row.groups())==extent for row in (head,contribution))
              and sum(line.strip()==selector for line in lines)==1
              and sum(re.match(re.escape(source)+r"(?:\s|$)",line.strip()) is not None for line in lines)==1,
              f"Weapon wrong sole original.o map contribution: {source}")
    return {"sha256":digest(raw),"owners":list(ALLOCATIONS),"seeds":map_proof(raw,[],seeds,elf)}


def validate_linked(elf, record, context, seeds, raw_map, *, retail=None):
    sites=list(relocations(elf))
    check(Counter(r.section for r in sites)=={".rel.dyn":3247,".rel.plt":303}
          and all(GOT<=r.location<GOT+14000 or 0x6440c0<=r.location<0x644194 for r in sites),
          "Weapon ordinary relocation scope differs")
    got,data=got_context._section(elf,".got",context["got"])
    plt,_=got_context._section(elf,".plt",context["plt"])
    got_rows=got_context._got_relocations(elf,sites,got,data)
    check(len(got_rows)==3497 and got_context._multiset(got_rows)==got_context._multiset(context["got"]["relocations"]),
          "Weapon complete ordinary GOT relocation identities differ")
    got_context._global_bindings(elf,context,got,data,got_rows,set(ALLOCATIONS))
    check(struct.unpack_from("<I",data,0x3218)[0]==0x6440b8
          and [r.type_id for r in sites if r.location==GOT+0x3218]==[23],
          "Weapon GOT cell or RELATIVE role differs")
    if retail is not None:
        check(all(elf.read_at(s.sh_addr,s.sh_size)==retail.read_at(s.sh_addr,s.sh_size) for s in (got,plt)),
              "Weapon whole GOT or PLT differs from retail")
    for p in record["allocations"]:
        name=p["name"]
        table=name==VTABLE
        address=p["address"]
        symbol=select(elf,name,int(p["public_symbol"][1],16),kind="data" if table else "code")
        sec=elf.sections[symbol.st_shndx]
        check(list(typed(symbol))==p["public_symbol"]
              and (sec.name,sec.sh_addr,sec.sh_type,sec.sh_flags,sec.sh_addralign,sec.sh_size)==
                  (p["output"],address,1,3 if table else 6,p["align"],p["allocated_bytes"])
              and digest(symbol_bytes(elf,symbol))==p["sha256"]
              and digest(section_bytes(elf,sec))==p["allocated_sha256"],f"Weapon ordinary owned payload differs: {name}")
        validate_markers(elf,sec,address,sec.sh_size,p["markers"])
        if retail is not None:
            check(section_bytes(elf,sec)==retail.read_at(address,sec.sh_size),"Weapon retail versus linked span differs")
        if table:
            check(retail_got.normalize_relocations(elf,address,sec.sh_size)==record["vt_runtime_relocations"],
                  "Weapon ordinary vtable dynamic relocations differ")
        else:
            assert_relocation_free(elf,symbol)
    for row in record["auxiliary_absolute_bindings"]:
        matches=[s for s in elf.symbols if s.name==row[0]]
        check(len(matches)==2 and {s.table for s in matches}=={".symtab",".dynsym"}
              and all(s.st_shndx==SHN_ABS and list(typed(s))==row for s in matches),
              f"Weapon typed ABS binding differs: {row[0]}")
    validate_loader(elf,record)
    proof=validate_map(raw_map,record,seeds,elf)
    seed_report=verify_linked_seeds(elf,seeds,context)
    check(seed_report["import"]["complete_veneer_paths"]==303,"Weapon seed veneer scope differs")
    return {"elf":identity(elf.data),"map":proof,"seeds":seed_report,"selected_bytes":298,
            "original_allocation_bytes":524,"uncredited_allocations":[VTABLE],"uncredited_padding_bytes":6,"credit":ZERO}


def render(context, record):
    # D0 sits between D1 and D2 in the image. Keep the target symbol order separate.
    placements = sorted(record["allocations"], key=lambda row: row["address"])
    return render_destructors(context, {"allocations": placements})


def build_context(obj, output, spec, *, tool, retail=None, root=ROOT):
    record = validate_spec(spec,root)
    obj,output = Path(obj).absolute(),Path(output).absolute()
    check(obj.name == UNIT+".o" and output.name == UNIT+".elf" and obj.parent == output.parent
          and obj.resolve() == obj and output.resolve() == output, "Weapon destructor original/output path differs")
    original = ElfFile.load(str(obj))
    validate_object(original,record)
    if retail is not None:
        validate_retail(retail,spec,record)
    context = expand(record,root)
    binaries = {name:_binary(name) for name in ("gcc","as","ld")}
    dsos = _dsos(binaries["gcc"])
    check([{"name":path.name,**identity(path.read_bytes())} for path in dsos] == context["dsos"],
          "Weapon destructor DSO order or byte pins differ")
    for path in dsos:
        dso = ElfFile.load(str(path))
        check(dso.soname() == path.name and dso.e_type == ET_DYN and dso.e_machine == EM_ARM
              and dso.e_flags >> 24 in (4,5), "Weapon destructor DSO ABI differs")
    inputs = [obj, root/SOURCE, root/LICENSE, root/CONTEXT, root/BASE, *binaries.values(), *dsos]
    if retail is not None:
        path = Path(retail.path).resolve()
        check(retail_blob(path) == retail.data, "Weapon destructor live retail changed")
        inputs.append(path)
    check(not output.exists() or all(not output.samefile(path) for path in inputs),
          "Weapon destructor output aliases an input")
    hashes = _hashes(inputs)
    check(hashes[str(obj)] == digest(original.data) and hashes[str((root/CONTEXT).resolve())] == CONTEXT_SHA
          and hashes[str((root/BASE).resolve())] == BASE_SHA
          and all(hashes[str((root/row["path"]).resolve())] == row["sha256"] for row in (record["source"],record["license"])),
          "Weapon destructor validated inputs changed")
    work = Path(mkdtemp(prefix=UNIT+".context-", dir=output.parent))
    with (work/"original.o").open("xb") as copy:
        copy.write(original.data)
    hashes[str(work/"original.o")] = digest(original.data)
    sources = {}
    for role,(filename,source) in render(context,record).items():
        raw = source.encode("ascii")
        check(identity(raw) == record["artifacts"][filename], f"Weapon regenerated artifact differs: {filename}")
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
              "Weapon destructor observed command differs")
        commands.append(list(map(str,result.args)))
        _unchanged(hashes)

    seeds = {}
    for role in ("global_source","import_source"):
        target = sources[role].with_suffix(".o")
        invoke("gcc",*retail_got.HARNESS_FLAGS,"-c",sources[role],"-o",target.name)
        seed = ElfFile.load(str(target))
        check(identity(seed.data) == record["artifacts"][target.name], "Weapon seed bytes differ")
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
              "Weapon metadata relocations or whole bytes differ")
        hashes[str(target)] = digest(metadata.data)
    fresh,link_map = work/"linked.elf",work/"context.map"
    invoke("ld","-shared","-Bsymbolic","-L",dsos[0].parent,"-rpath-link",dsos[0].parent,
           "-T",sources["script"].name,"-Map",link_map.name,"-o",fresh.name,"early-context.o",*dsos,
           "global-seed.o","import-seed.o","original.o","late-context.o")
    linked = ElfFile.load(str(fresh))
    proof = validate_linked(linked,record,context,seeds,link_map.read_bytes(),retail=retail)
    _unchanged(hashes)
    check(fresh.read_bytes() == linked.data and digest(link_map.read_bytes()) == proof["map"]["sha256"],
          "Weapon destructor outputs changed during proof")
    (work/"provenance.json").write_text(json.dumps({"commands":commands,"proof":proof,"input_sha256":hashes,
        "retail_mode":"recorded_replay" if retail is None else "live","credit":ZERO},indent=2)+"\n",encoding="utf-8")
    os.replace(fresh,output)
    published = ElfFile.load(str(output))
    check(published.data == linked.data, "Weapon destructor published image differs")
    return published



def validate_diagnostic_view(elf, record, *, linked):
    check((elf.e_type,elf.e_machine,elf.e_flags)==
          ((ET_DYN,EM_ARM,0x05000002) if linked else (ET_REL,EM_ARM,0x05000000))
          and not any(s.sh_type in (4,9) for s in elf.sections),"Weapon diagnostic view ABI or relocations differ")
    check(Counter(s.name for s in elf.symbols if s.table==".symtab" and s.st_bind and s.name)==Counter(SELECTED),
          "Weapon diagnostic view exports unselected symbols")
    owners=[]
    for p in record["allocations"]:
        name=p["name"]
        if name not in SELECTED:
            continue
        symbol=select(elf,name,1,kind="code")
        sec=elf.sections[symbol.st_shndx]
        check((symbol.st_size,symbol.st_info,symbol.st_other)==(p["symbol_bytes"],18,0)
              and (sec.name,sec.sh_addr,sec.sh_type,sec.sh_flags,sec.sh_addralign,sec.sh_size)==
                  (".text."+name,0,1,6,p["align"],p["allocated_bytes"])
              and digest(symbol_bytes(elf,symbol))==p["sha256"]
              and digest(section_bytes(elf,sec))==p["allocated_sha256"]
              and section_bytes(elf,sec)[p["symbol_bytes"]:].hex()==p["file_tail"],
              f"Weapon diagnostic code or uncredited tail differs: {name}")
        validate_markers(elf,sec,0,sec.sh_size,p["markers"])
        owners.append(sec.index)
    check(len(set(owners))==3 and {s.index for s in elf.sections if s.is_alloc and s.sh_size}==set(owners),
          "Weapon diagnostic view retains unselected allocations")
    key="linked_view" if linked else "retail_reference"
    actual=identity(elf.data)
    check(actual==record["observed_objdiff"][key],"Whole Weapon stock diagnostic view differs")
    return {"view":actual,"selected":list(SELECTED),"selected_bytes":298,
            "diagnostic_alloc_bytes":300,"uncredited_d0_tail":"c046","credit":ZERO}


def prepare_diagnostic_target(retail, output, spec, *, tool, asm_symbol, root=ROOT):
    record=validate_spec(spec,root)
    validate_retail(retail,spec,record)
    output=Path(output).absolute()
    check(output.name==UNIT+".o" and output.resolve()==output,"Weapon reference output path differs")
    work=Path(mkdtemp(prefix=UNIT+".target-",dir=output.parent))
    asm,raw,stripped=(work/name for name in ("reference.s","retail.raw.o","retail.stripped.o"))
    symbols=[select(retail,name,int(record["selected"][name]["address"],16),kind="code") for name in SELECTED]
    lines=[asm_symbol(retail,s) for s in symbols]
    tail=next(p["file_tail"] for p in record["allocations"] if p["name"]==D0)
    check(tail=="c046","Unexpected uncredited Weapon D0 padding")
    lines.append(".byte 0xc0,0x46\n")
    asm.write_bytes((".syntax unified\n\n"+"\n".join(lines)).encode("ascii"))
    tool("as","-march=armv5te","-meabi=5","-o",raw,asm)
    tool("objcopy","--strip-symbol=$a","--strip-symbol=$t","--strip-symbol=$d",raw,stripped)
    previous=stripped
    for index,name in enumerate(SELECTED,1):
        current=work/("retail.o" if name==D0 else f"retail.maps-{index}.o")
        marks=[f"--redefine-sym=$t.{name}.0=$t"]
        if name!=D0:
            marks.append(f"--redefine-sym=$d.{name}.132=$d")
        tool("objcopy",*marks,previous,current)
        previous=current
    proof=validate_diagnostic_view(ElfFile.load(str(previous)),record,linked=False)
    os.replace(previous,output)
    check(identity(output.read_bytes())==proof["view"],"Published Weapon reference differs")
    return proof


def diagnostic_view_args(source, output, record):
    owners=[p for p in record["allocations"] if p["name"] in SELECTED]
    sections=sorted(p["output"] for p in owners)
    return [*[f"--only-section={name}" for name in sections],"--strip-all",
            *[f"--rename-section={p['output']}=.text.{p['name']}" for p in owners],
            *[f"--change-section-address={name}=0" for name in sections],
            *[f"--keep-symbol={name}" for name in SELECTED],"--keep-symbol=$t","--keep-symbol=$d",
            source,output]


def prepare_diagnostic_view(linked, output, spec, *, tool, root=ROOT):
    record=validate_spec(spec,root)
    source=Path(linked.path).resolve(strict=True)
    output=Path(output).absolute()
    provenance=output.with_suffix(".json")
    paths=(source,output,provenance)
    check(output.name==UNIT+".objdiff.elf" and output.resolve()==output and provenance.resolve()==provenance
          and all(a!=b and (not a.exists() or not b.exists() or not a.samefile(b))
                  for i,a in enumerate(paths) for b in paths[i+1:]),"Weapon ordinary ELF and diagnostic paths overlap")
    original=source.read_bytes()
    check(original==linked.data and identity(original)==record["observed_linked"],
          "Weapon diagnostic input is not the canonical ordinary ELF")
    work=Path(mkdtemp(prefix=UNIT+".view-",dir=output.parent))
    candidate=work/output.name
    tool("objcopy",*diagnostic_view_args(source,candidate,record))
    proof=validate_diagnostic_view(ElfFile.load(str(candidate)),record,linked=True)
    check(source.read_bytes()==original,"Weapon diagnostic conversion changed the ordinary ELF")
    doc={"purpose":"diagnostic_only_no_credit","source":source.name,"source_sha256":digest(original),
         "section_addresses":"zero_based_for_objdiff_only","view_sha256":proof["view"]["sha256"],
         "symbols":[{"name":name,**row} for name,row in record["selected"].items()],
         "uncredited_d0_tail":"c046","credit":ZERO}
    (work/"provenance.json").write_text(json.dumps(doc,indent=2)+"\n",encoding="utf-8")
    os.replace(candidate,output)
    os.replace(work/"provenance.json",provenance)
    check(source.read_bytes()==original and identity(output.read_bytes())==proof["view"],
          "Published Weapon diagnostic view differs")
    return proof
