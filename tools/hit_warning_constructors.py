"""Closed original-address GOT proof for the Miami HitWarning constructor pair."""
from collections import Counter
import json
import os
from pathlib import Path
import shutil
import struct
from tempfile import mkdtemp

from . import got_context, retail_got
from .achievement_update_rule import exact_file_load, validate_dynamic
from .branch_fingerprint import direct_branch
from .character_onspawn_context import validate_seed_objects
from .elf import ElfFile, EM_ARM, ET_DYN, ET_REL, SHN_ABS, STT_SECTION
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .load_spawn_points import BASE, BASE_SHA, COMMON, ZERO
from .nobits_globals import _same_typed
from .project import ROOT, assert_relocation_free, digest, relocations, retail_blob, select, symbol_bytes
from .side_mission_next_timer import validate_load_fingerprints
from .statistics_constructor_context import canonical_sha
from .statistics_constructor_link import map_proof, typed
from .statistics_constructor_seeds import verify_linked_seeds
from .thumb_calls import retail_bindings

MODE = "miami_hit_warning_ctors_v1"
PROFILE = "miami-hit-warning-constructors-v1"
UNIT = "hit-warning-constructors"
SOURCE = "src/game/hud/HitWarningConstructors.cpp"
CONTEXT = "config/android-arm-hit-warning-constructors-context.json"
LICENSE = "src/game/hud/WCH-LICENSE.txt"
OBJECT = "original.o"
FLAGS = ("-O2", "-fpic", "-fno-rtti", "-fno-exceptions", "-fno-unwind-tables",
         "-fno-asynchronous-unwind-tables", "-mthumb", "-march=armv5te", "-mtune=xscale",
         "-ffunction-sections", "-fdata-sections")
TARGETS = (
    ("_ZN10HitWarningC1EP7ASpritei", 0x2BA718, ".hit_warning_c1", "526e1e8175c291fb67b83ed5a401181769c17082af857ae8bb6cb1ab82249b8f"),
    ("_ZN10HitWarningC2EP7ASpritei", 0x2BA760, ".hit_warning_c2", "26484b9e98793ec21b84f6f2547372357a766ff1c75ceeed186345843205ec3f"),
)
SELECTED = tuple(row[0] for row in TARGETS)
HELPER = "_ZN10HudElementC2EP7ASpriteib"
VTABLE = "_ZTV10HitWarning"
SIZE, TABLE_SIZE, TABLE, TABLE_SHA = 72, 124, 0x643460, "dab2cf8a38848374935e8a32a99f0ab6f68b585b861c0cf9c1db155b86cb9d89"
GOT, SLOT = 0x673B88, 0x675E20
RETAIL_SHA = "ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21"
OBJECT_SHA = "44c62345356a3b126794fa778ea60484ce95ffa5fba582feb370d23467c51aac"
CONTEXT_SHA = "124ca8f4f888c04de7a483c310655253d4c73c0ba9446b78d3d95f9bf25b25e2"
SOURCE_SHA = "7d5f185c554c9c28129d37a65e2a476b6b81405882d3a2c9487b0a36b0940dc3"
DSOS = ("libc.so","libGLESv2.so","libGLESv1_CM.so","libstdc++.so","libm.so","libdl.so","liblog.so")
DYNAMIC_TAGS = (1,1,1,1,1,1,1,16,4,5,6,10,11,3,2,20,23,17,18,19,0x6FFFFFFA)
DYNAMIC_NULL_ROWS = 5
GROUPS = [((".plt",),5),(tuple(row[2] for row in TARGETS),5),((".dynamic",".got"),6),((".seeds",),5),
          ((".hash",".dynsym",".dynstr",".rel.dyn",".rel.plt"),4)]

def check(ok, message):
    if not ok:
        raise ValueError(message)


def unit_spec(record):
    return {"source": SOURCE, "flags": list(FLAGS),
            "symbols": {name: {"kind": "code", "address": hex(start | 1)} for name, start, _, _ in TARGETS},
            "external_functions": record["external_functions"], "external_globals": record["external_globals"],
            "verification_mode": MODE, "context": CONTEXT, "context_sha256": CONTEXT_SHA}


def validate_spec(spec, root=ROOT):
    raw = (root / CONTEXT).read_bytes()
    check(digest(raw) == CONTEXT_SHA and b"\r" not in raw, "HitWarning context manifest differs")
    record = json.loads(raw)
    source = (root / SOURCE).read_bytes()
    license_notice = (root / LICENSE).read_bytes()
    check(_same_typed(spec, unit_spec(record)) and _same_typed(record["schema_version"], 1)
          and record["profile"] == PROFILE and tuple(record["selected"]) == SELECTED
          and set(record["external_functions"]) == {HELPER} and set(record["external_globals"]) == {VTABLE}
          and record["external_globals"] == {VTABLE: {"address": hex(TABLE), "size": TABLE_SIZE,
                 "got_slot": hex(SLOT), "address_points": [hex(TABLE+i) for i in (8,84,112)],
                 "allocated_in_carrier": False}} and record["vtable"]["allocated_in_carrier"] is False
          and record["retail"]["sha256"] == RETAIL_SHA and _same_typed(record["credit"], ZERO),
          "HitWarning constructor pair ownership or verification specification differs")
    check(digest(source) == SOURCE_SHA and record["source"] ==
          {"path": SOURCE, "size": len(source), "sha256": SOURCE_SHA},
          "HitWarning canonical source differs")
    check(record["source_license"] == {"path": LICENSE, "size": len(license_notice), "sha256": digest(license_notice)},
          "HitWarning WCH license differs")
    return record


def validate_unit_record(spec, runtime, record):
    expected = {"origin": "game", "section": ".text", "size": SIZE, "sha256": runtime.get("sha256"),
                "verification": "got_linked_code", "external_functions": record["external_functions"],
                "external_globals": record["external_globals"], "context_profile": PROFILE, "context_sha256": CONTEXT_SHA}
    check(_same_typed(spec, unit_spec(record)) and _same_typed(runtime, expected)
          and runtime.get("sha256") in {sha for _, _, _, sha in TARGETS}, "HitWarning recorded proof differs")
    return record["external_functions"]


def expand(record, root=ROOT):
    raw = (root / BASE).read_bytes()
    check(digest(raw) == BASE_SHA, "HitWarning shared GOT anchor differs")
    base = json.loads(raw)
    check(base["retail"] == record["retail"] and base["dsos"] == record["dsos"]
          and base["context_symbol_fields"] == retail_got.SYMBOL_FIELDS, "HitWarning shared GOT identity differs")
    declarations = list(base["context_symbols"])
    for index, row in record["counterparts"]:
        declarations.insert(index, row)
    retained = [row for row in declarations if row[0] not in SELECTED]
    check(len(declarations)-len(retained) == len(SELECTED)
          and {"count": len(retained), "sha256": canonical_sha(retained)} == record["declarations"],
          "HitWarning declaration identity or order differs")
    return {**{key: base[key] for key in COMMON}, "context_symbols": retained, "schema_version":1,
            "context_symbol_fields": retail_got.SYMBOL_FIELDS, "profile": PROFILE,
            "credit": ZERO, "retail": record["retail"]}


def validate_retail(elf, spec, record):
    context = expand(record)
    check(digest(elf.data) == record["retail"]["sha256"]
          and tuple(elf.needed_libraries()) == DSOS and retail_bindings(elf, spec) == record["external_functions"]
          and retail_got._inventory_tables(elf) == tuple(context[key] for key in COMMON),
          "HitWarning pinned retail, base call or loader context differs")
    for name, start, _, sha in TARGETS:
        symbol = select(elf, name, start | 1, kind="code")
        section = elf.sections[symbol.st_shndx]
        body = symbol_bytes(elf, symbol)
        check((section.name, section.sh_type, section.sh_flags, symbol.st_size, symbol.st_info, symbol.st_other)
              == (".text", 1, 6, SIZE, 18, 0) and digest(body) == sha,
              "HitWarning live constructor extent or bytes differ")
        assert_relocation_free(elf, symbol)
        validate_mapping(elf, section, start)
        validate_consumers(body, start)
        exact_file_load(elf, section, 5)
    anchor = record["vtable"]
    table = select(elf, VTABLE, TABLE, kind="data")
    section = elf.sections[table.st_shndx]
    body = symbol_bytes(elf, table)
    check((section.name,section.sh_type,section.sh_flags) == (".data.rel.ro",1,3)
          and retail_got.symbol_metadata(table) == anchor["symbol"] and len(body) == TABLE_SIZE
          and digest(body) == TABLE_SHA == anchor["retail_sha256"]
          and body[:8] == bytes(8) and struct.unpack_from("<ii",body,76) == (-4,0)
          and struct.unpack_from("<ii",body,104) == (-8,0)
          and anchor["address_points"] == [hex(TABLE+i) for i in (8,84,112)]
          and retail_got.normalize_relocations(elf,TABLE,TABLE_SIZE) == anchor["retail_relocations"]
          and retail_got.normalize_relocations(elf,SLOT,4) == anchor["got_role"]["relocation"]
          and elf.read_at(SLOT,4) == struct.pack("<I",TABLE),
          "HitWarning original vtable extent, address points or runtime relocation roles differ")
    exact_file_load(elf, section, 6)
    return record


def validate_consumers(body, start):
    got_delta, tab_offset = struct.unpack_from("<II", body, 64)
    check(start+20+got_delta==GOT and GOT+tab_offset==SLOT and tab_offset==0x2298,
          "Constructor GOTPC or GOT_BREL consumer differs")
    check(direct_branch(body,10,start+10,"thumb")==(4,0xf000d000,0x2BA7AC),
          "Constructor does not call the proven HudElement base C2")
    return {"helper":hex(0x2BA7AD), "got":hex(GOT), "slot":hex(SLOT), "address_points":[hex(TABLE+i) for i in (8,84,112)]}


def validate_object(elf, record):
    check((elf.e_type,elf.e_machine,elf.e_flags)==(1,EM_ARM,0x05000000) and len(elf.data)==1512,
          "Original compiler object format or size differs")
    definitions=[s for s in elf.defined_symbols(".symtab") if s.st_bind]
    check(Counter(s.name for s in definitions)==Counter(SELECTED),"Unexpected object definitions")
    imports=[s for s in elf.symbols if s.table==".symtab" and s.is_undefined and s.st_bind]
    expected_imports={HELPER,"_GLOBAL_OFFSET_TABLE_",VTABLE}
    check(Counter(s.name for s in imports)==Counter(expected_imports)
          and all((s.st_info,s.st_value,s.st_size,s.st_other,s.st_shndx)==(16,0,0,0,0) for s in imports),
          "Object has unexpected undefined reference metadata")
    sides={}
    all_rels=list(relocations(elf))
    expected_roles=[(10,10,HELPER,"fff7feff"),(64,25,"_GLOBAL_OFFSET_TABLE_","2c000000"),(68,26,VTABLE,"00000000")]
    check(len(all_rels)==6,"Object lacks exactly six REL records")
    for name, _, _, _ in TARGETS:
        sym=select(elf,name,kind="code")
        sec=elf.sections[sym.st_shndx]
        check((sym.st_value,sym.st_size,sym.st_info,sym.st_other)==(1,SIZE,18,0)
              and (sec.name,sec.sh_addr,sec.sh_size,sec.sh_flags,sec.sh_type,sec.sh_addralign)==(".text."+name,0,SIZE,6,1,4),
              "Wrong original section or symbol metadata")
        validate_mapping(elf,sec,0)
        body=symbol_bytes(elf,sym)
        sites=[site for site in all_rels if site.target_section==sec.index]
        check(all(site.section==".rel.text."+name and site.symbol_table==".symtab" and site.addend is None
                  and site.overlap_width==4 for site in sites),"Wrong REL table provenance")
        syms=[s for s in elf.symbols if s.table==".symtab"]
        roles=[(site.location,site.type_id,syms[site.symbol_index].name,body[site.location:site.location+4].hex())
               for site in sites]
        check(roles==expected_roles,"Unexpected original relocation roles or implicit addends")
        fixed=tuple(i for i in range(SIZE) if not any(offset<=i<offset+4 for offset,_,_,_ in expected_roles))
        check(len(fixed)==60 and digest(bytes(body[i] for i in fixed))==record["fixed_bytes_sha256"],
              "Original fixed code differs")
        sides[name]={"input":sec.name,"object_body_sha256":digest(body),"roles":roles}
    check(Counter(sec.name for sec in elf.sections if sec.is_alloc and sec.sh_size)==
          Counter(row["input"] for row in sides.values()),"Original object has unrelated allocation")
    check({"size":len(elf.data),"sha256":digest(elf.data)}==record["original"] and digest(elf.data)==OBJECT_SHA,
          "Original object whole-file pin differs")
    return sides


def validate_mapping(elf, sec, start):
    markers=[s for s in elf.symbols if s.table==".symtab" and s.st_shndx==sec.index and
             s.name.split(".",1)[0] in ("$t","$a","$d") and (elf.e_type==ET_REL or start<=s.st_value<start+SIZE)]
    check([(s.name,s.st_value-start) for s in markers]==[("$t",0),("$d",64)]
          and all(s.st_info==s.st_other==s.st_size==0 for s in markers),"Thumb and literal mapping differs")


def validate_ordered_dynamic(elf):
    """Check every raw dynamic word, including the first DT_NULL and full tail."""
    validate_dynamic(elf)
    dyn = elf.section(".dynamic")
    dynstr = elf.section(".dynstr")
    string_region = elf.data[dynstr.sh_offset:dynstr.sh_offset+dynstr.sh_size]
    raw = elf.data[dyn.sh_offset:dyn.sh_offset+dyn.sh_size]
    check(dyn.sh_addralign == 4 and dyn.sh_info == 0 and
          dyn.sh_size == len(raw) == 8*(len(DYNAMIC_TAGS)+DYNAMIC_NULL_ROWS) and
          dynstr.sh_type == 3 and dynstr.sh_flags == 2 and len(string_region) == dynstr.sh_size and
          string_region.startswith(b"\0") and string_region.endswith(b"\0"),
          "Ordered dynamic table or linked .dynstr framing differs")
    names = []
    for name in DSOS:
        token = b"\0"+name.encode("ascii")+b"\0"
        found = string_region.find(token)
        check(found >= 0 and string_region.find(token,found+1) == -1,
              f"Missing or duplicate full DT_NEEDED string {name}")
        names.append((1,found+1))
    got = elf.section(".got")
    hash_table = elf.section(".hash")
    dynsym = elf.section(".dynsym")
    jump = elf.section(".rel.plt")
    rel = elf.section(".rel.dyn")
    expected = [*names,(16,0),(4,hash_table.sh_addr),(5,dynstr.sh_addr),(6,dynsym.sh_addr),
                (10,dynstr.sh_size),(11,dynsym.sh_entsize),(3,got.sh_addr),(2,jump.sh_size),(20,17),
                (23,jump.sh_addr),(17,rel.sh_addr),(18,rel.sh_size),(19,rel.sh_entsize),(0x6FFFFFFA,3187)]
    check(tuple(tag for tag,_ in expected) == DYNAMIC_TAGS,"Stock ordered dynamic tag specification differs")
    observed = list(struct.iter_unpack("<II",raw))
    check(observed == expected+[(0,0)]*DYNAMIC_NULL_ROWS,
          "Unexpected ordered dynamic tag, value, terminator or tail")
    return {"active_rows":[list(row) for row in expected],"zero_rows":DYNAMIC_NULL_ROWS,
            "sha256":digest(raw),"needed":[{"name":name,"dynstr_offset":offset}
                                          for name,(_,offset) in zip(DSOS,names,strict=True)]}


def validate_header(elf, expected):
    raw = elf.data
    check(len(raw) >= 52, "HitWarning incomplete ELF32 file header")
    ident, kind, machine, version, entry, phoff, shoff, flags, ehsize, phsize, phnum, shsize, shnum, shstrndx = (
        struct.unpack_from("<16sHHIIIIIHHHHHH", raw))
    observed = {"ident_hex": ident.hex(), "file_type": kind, "machine": machine, "version": version,
                "entry": entry, "flags": flags, "file_header_size": ehsize, "program_header_offset": phoff,
                "program_header_entry_size": phsize, "program_header_count": phnum, "section_header_offset": shoff,
                "section_header_entry_size": shsize, "section_header_count": shnum, "section_names_index": shstrndx}
    check(_same_typed(observed, expected), "HitWarning complete canonical ELF header differs")


def validate_linked(elf, record, context, seeds, raw_map, *, retail=None):
    profile={**got_context.PROFILE,"name":PROFILE,"selected":{
        name:{"address":start|1,"size":SIZE,"sha256":sha} for name,start,_,sha in TARGETS}}
    selected=[select(elf,name,start|1,kind="code") for name,start,_,_ in TARGETS]
    got_context._validate_linked_context(elf,context,selected,profile=profile)
    check(tuple(elf.needed_libraries())==DSOS,"Original DSO order differs")
    sites=list(relocations(elf))
    rel=[s for s in elf.sections if s.sh_type in (4,9)]
    check(len(rel)==2 and {s.name for s in rel}=={".rel.dyn",".rel.plt"}
          and all(s.sh_type==9 and s.is_alloc for s in rel)
          and Counter(r.section for r in sites)=={".rel.dyn":3194,".rel.plt":303}
          and all(GOT<=r.location<GOT+14000 for r in sites),"Unproven effective relocation scope")
    dynamic=validate_ordered_dynamic(elf)
    check(_same_typed(dynamic,record["linked"]["dynamic"]),"Linked dynamic bytes or dependencies differ")
    validate_header(elf,record["linked"]["elf_header"])
    headers=validate_load_fingerprints(elf,record["linked"]["loader"])
    sections=[s for s in elf.sections if s.is_alloc and s.sh_size]
    expected={name for group,_ in GROUPS for name in group}
    check(Counter(s.name for s in sections)==Counter(expected),"Wrong allocated output inventory")
    by_name={s.name:s for s in sections}
    exports=Counter(tuple(r) for r in context["context_symbols"])
    exports.update(typed(s) for s in [*selected,select(elf,"seed_globals",kind="code"),select(elf,"seed_imports",kind="code")])
    check(Counter(typed(s) for s in elf.symbols if s.table==".dynsym" and s.name)==exports,
          "Unexpected named dynamic symbol inventory")
    unnamed=[s for s in elf.symbols if s.table==".dynsym" and not s.name]
    selected_ids={s.st_shndx for s in selected}
    check(sum(s.st_shndx==0 and s.st_value==s.st_info==s.st_other==s.st_size==0 for s in unnamed)==1
          and all(s.st_shndx in {0,*selected_ids} and
                  (s.st_shndx==0 or (s.st_info==STT_SECTION and s.st_size==s.st_other==0
                                     and s.st_value==elf.sections[s.st_shndx].sh_addr)) for s in unnamed)
          and len({s.st_shndx for s in unnamed})==len(unnamed),"Unrecognized anonymous dynamic symbol identity")
    for symbol,value,size,info in ((HELPER,0x2BA7AD,76,18),(VTABLE,TABLE,TABLE_SIZE,17)):
        anchors=[s for s in elf.symbols if s.name==symbol]
        check(len(anchors)==2 and {s.table for s in anchors}=={".symtab",".dynsym"}
              and all((s.st_value,s.st_size,s.st_info,s.st_other,s.st_shndx)==(value,size,info,0,SHN_ABS) for s in anchors),
              f"Wrong original ABS binding for {symbol}")
    for name in (".got",".plt"):
        sec=by_name[name]
        check(retail is None or elf.read_at(sec.sh_addr,sec.sh_size)==retail.read_at(sec.sh_addr,sec.sh_size),
              "Context GOT or PLT bytes differ")
    table=record["vtable"]
    check(elf.read_at(SLOT,4)==struct.pack("<I",TABLE) and
          retail_got.normalize_relocations(elf,SLOT,4)==table["got_role"]["relocation"],
          "Vtable GOT runtime relocation or value differs")
    check(not any(sec.sh_addr<TABLE+TABLE_SIZE and TABLE<sec.sh_addr+sec.sh_size for sec in sections),
          "Vtable address anchor owns carrier data")
    owned=[]
    proofs={}
    for (name,start,output,sha),symbol in zip(TARGETS,selected,strict=True):
        sec=by_name[output]
        check(symbol.st_shndx==sec.index and
              (sec.sh_addr,sec.sh_size,sec.sh_flags,sec.sh_type,sec.sh_addralign,sec.sh_entsize)==(start,SIZE,6,1,4,0),
              "Linked constructor section shape differs")
        export=[s for s in elf.symbols if s.table==".dynsym" and s.name==name]
        check(len(export)==1 and export[0].st_shndx==sec.index and typed(export[0])==typed(symbol),
              "Linked constructor dynamic export differs")
        validate_mapping(elf,sec,start)
        assert_relocation_free(elf,symbol)
        body=symbol_bytes(elf,symbol)
        check(digest(body)==sha and (retail is None or body==retail.read_at(start,SIZE)),"Complete linked constructor differs from retail")
        proofs[name]={"address":hex(start|1),"size":SIZE,"sha256":sha,"consumers":validate_consumers(body,start)}
        owned.append({"output":output,"input":".text."+name,"owner":"original.o","address":start,"size":SIZE,
                      "display":"HitWarning::HitWarning(ASprite*, int)","kind":"code"})
    regions={name:exact_file_load(elf,by_name[name],flags) for group, flags in GROUPS for name in group}
    check(all(len({regions[name]["index"] for name in group})==1 for group,_ in GROUPS)
          and not any(p[0]==1 and p[2]<TABLE+TABLE_SIZE and TABLE<p[2]+p[5] for p in headers),
          "Wrong LOAD group or allocated vtable anchor")
    check(digest(elf.data)==record["linked"]["sha256"],"Exact linked ELF pin differs")
    return {"elf_sha256":digest(elf.data),"constructors":proofs,"vtable":table,
            "map":map_proof(raw_map,owned,seeds,elf),"loader":record["linked"]["loader"],"load_regions":regions,
            "dynamic":dynamic,"seeds":verify_linked_seeds(elf,seeds,context),"credit":ZERO}


def render(context):
    source=retail_got._render_sources(context)
    script=[
        "SECTIONS {", " .plt 0x27e3c8 : { *(.plt) }",
        *[f' {output} {start:#x} : {{ "original.o"(.text.{name}) }}' for name,start,output,_ in TARGETS],
        " .dynamic 0x673aa0 : { *(.dynamic) }", " .got 0x673b88 : { *(.got.plt) *(.got) }",
        " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }",
        " .hash 0xc00000 : { *(.hash) }", " .dynsym : { *(.dynsym) }", " .dynstr : { *(.dynstr) }",
        " .rel.dyn : { *(.rel.dyn) *(.rel.got) }", " .rel.plt : { *(.rel.plt) }", "}", ""]
    return {**source,"script":("context.ld","\n".join(script))}


def build_context(obj, output, spec, *, tool, retail=None):
    record = validate_spec(spec)
    obj, output = Path(obj).absolute(), Path(output).absolute()
    check(obj.name == UNIT + ".o" and output.name == UNIT + ".elf" and obj.parent == output.parent
            and obj.resolve() == obj and output.resolve() == output, "HitWarning compiler/linker path differs")
    original = ElfFile.load(str(obj))
    validate_object(original, record)
    if retail is not None:
        validate_retail(retail, spec, record)
    context = expand(record)
    binaries = {name: _binary(name) for name in ("gcc", "as", "ld")}
    dsos = _dsos(binaries["gcc"])
    check([{"name": path.name, "size": path.stat().st_size, "sha256": digest(path.read_bytes())} for path in dsos]
            == record["dsos"], "HitWarning pinned DSO bytes or order differs")
    for path in dsos:
        dso = ElfFile.load(str(path))
        check(dso.soname() == path.name and dso.e_type == ET_DYN and dso.e_machine == EM_ARM
                and dso.e_flags >> 24 in (4, 5), "HitWarning DSO SONAME or ABI differs")
    directory = Path(mkdtemp(prefix=UNIT + ".context-", dir=output.parent))
    check(directory.resolve() == directory, "HitWarning scratch directory is not canonical")
    inputs = [obj, ROOT / SOURCE, ROOT / CONTEXT, ROOT / BASE, ROOT / LICENSE, *binaries.values(), *dsos]
    if retail is not None and Path(retail.path).is_file():
        retail_path = Path(retail.path).resolve()
        check(retail_blob(retail_path) == retail.data, "HitWarning live retail input changed")
        inputs.append(retail_path)
    check(not output.exists() or all(not output.samefile(path) for path in inputs),
            "HitWarning output aliases an input")
    hashes = _hashes(inputs)
    check(hashes[str(obj)] == digest(original.data) and hashes[str((ROOT / SOURCE).resolve())] == SOURCE_SHA
            and hashes[str((ROOT / CONTEXT).resolve())] == CONTEXT_SHA and hashes[str((ROOT / BASE).resolve())] == BASE_SHA
            and hashes[str((ROOT / LICENSE).resolve())] == record["source_license"]["sha256"],
            "HitWarning validated inputs changed")
    staged = directory / OBJECT
    with staged.open("xb") as handle:
        handle.write(original.data)
    hashes[str(staged)] = digest(original.data)
    sources = {}
    for role, (name, text) in render(context).items():
        raw = text.encode("ascii")
        check(record["artifacts"][role] == {"name": name, "size": len(raw), "sha256": digest(raw)},
                "HitWarning regenerated context artifact differs")
        sources[role] = path = directory / name
        with path.open("xb") as handle:
            handle.write(raw)
    hashes.update(_hashes(sources.values()))
    commands = []

    def invoke(name, *args, **kwargs):
        _unchanged(hashes)
        result = tool(name, *args, cwd=directory, **kwargs)
        check(result.returncode == 0 and list(map(str, result.args[1:])) == list(map(str, args))
                and Path(shutil.which(result.args[0]) or result.args[0]).resolve() == binaries[name],
                "HitWarning effective tool command differs")
        commands.append(list(map(str, result.args)))
        _unchanged(hashes)
        return result

    seeds = {}
    for role in ("global_source", "import_source"):
        path = sources[role].with_suffix(".o")
        invoke("gcc", *retail_got.HARNESS_FLAGS, "-c", sources[role], "-o", path.name)
        hashes.update(_hashes([path]))
        seeds[path.name] = ElfFile.load(str(path))
    validate_seed_objects(*seeds.values())
    check(all({"name": name, "size": len(elf.data), "sha256": digest(elf.data)} == record["metadata_objects"][name]
                for name, elf in seeds.items()), "HitWarning rebuilt seed objects differ")
    got_names = {row["name"] for row in context["global_references"]}
    for role, late in (("early_metadata", False), ("late_metadata", True)):
        path = sources[role].with_suffix(".o")
        invoke("as", "-march=armv5te", "-meabi=5", "-o", path.name, sources[role].name)
        hashes.update(_hashes([path]))
        _metadata_object(path, [row for row in context["context_symbols"] if (row[0] in got_names) == late])
        metadata = ElfFile.load(str(path))
        check(not list(relocations(metadata)), "HitWarning context metadata must remain relocation-free")
        check({"name": path.name, "size": len(metadata.data), "sha256": digest(metadata.data)} ==
                record["metadata_objects"][path.name], "HitWarning rebuilt metadata object bytes differ")
    fresh, map_path = directory / "linked.elf", directory / "context.map"
    invoke("ld", "-shared", "-Bsymbolic", "-L", dsos[0].parent, "-rpath-link", dsos[0].parent,
           "-T", sources["script"].name, "-Map", map_path.name, "-o", fresh.name, "early-context.o", *dsos,
           "global-seed.o", "import-seed.o", OBJECT, "late-context.o")
    linked = ElfFile.load(str(fresh))
    proof = validate_linked(linked, record, context, seeds, map_path.read_bytes(), retail=retail)
    _unchanged(hashes)
    check(digest(fresh.read_bytes()) == proof["elf_sha256"] and digest(map_path.read_bytes()) == proof["map"]["sha256"],
            "HitWarning normal link evidence changed")
    (directory / "provenance.json").write_text(json.dumps({"commands": commands, "proof": proof, "input_sha256": hashes,
        "retail_mode": "live" if retail is not None else "recorded_replay", "credit": ZERO}, indent=2) + "\n", encoding="utf-8")
    os.replace(fresh, output)
    published = ElfFile.load(str(output))
    check(published.data == linked.data, "HitWarning published link differs")
    return published
