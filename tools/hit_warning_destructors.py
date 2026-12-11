"""Verify the closed Miami HitWarning destructor family and compiler-owned vtable."""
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

MODE = "miami_hit_warning_dtors_v1"
PROFILE = "miami-hit-warning-destructors-v1"
UNIT = "hit-warning-destructors"
SOURCE = "src/game/hud/HitWarningDestructors.cpp"
LICENSE = "src/game/hud/WCH-LICENSE.txt"
CONTEXT = "config/android-arm-hit-warning-destructors-context.json"
CONTEXT_SHA = "6286eb3222eb9d9f21b9b1bb401d17dff00ef04158603de1664a2c1c7d7c4552"
RETAIL_SHA = "ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21"
D0, D1, D2 = (f"_ZN10HitWarningD{i}Ev" for i in range(3))
T0, T1 = (f"_ZThn4_N10HitWarningD{i}Ev" for i in range(2))
SELECTED = (T1, D1, T0, D0, D2)
OUTPUTS = dict(zip(SELECTED, (".hit_thunk1", ".hit_d1", ".hit_thunk0", ".hit_d0", ".hit_d2"), strict=True))
VTABLE = "_ZTV10HitWarning"
TABLE_INPUT, TABLE_OUTPUT = ".data.rel.ro." + VTABLE, ".data.rel.ro"
TABLE, SLOT, GOT = 0x643460, 0x675E20, 0x673B88
BASE_DTOR, DELETE = "_ZN10HudElementD2Ev", "_ZdlPv"
ALTS = ((12197, ["_ZN10AnimObjectC2Ev", "0x36306d", 44, 1, 2, 0, False]),
        (17046, ["_ZN10AnimObjectC1Ev", "0x363041", 44, 1, 2, 0, False]))
GROUPS = ((".plt",), tuple(OUTPUTS.values()), (TABLE_OUTPUT,), (".dynamic", ".got"), (".seeds",),
          (".hash", ".dynsym", ".dynstr", ".rel.dyn", ".rel.plt"))
GROUP_FLAGS = (5, 5, 6, 6, 5, 4)
CALLS = {D0: ((4, 0x2BA698), (10, 0x281424)), D1: ((26, 0x2BA844),), D2: ((26, 0x2BA844),)}
THUNKS = {T1: (".LTHUNK0", D1), T0: (".LTHUNK1", D0)}


def check(ok, message):
    if not ok:
        raise ValueError(message)


def identity(data):
    return {"size": len(data), "sha256": digest(data)}


def context_record(root=ROOT):
    raw = (root / CONTEXT).read_bytes()
    check(digest(raw) == CONTEXT_SHA, "HitWarning destructor context differs")
    return json.loads(raw)


def unit_spec(record):
    return {"source": SOURCE, "flags": list(FLAGS), "symbols": {
                name: {"kind": "code", "address": row["address"]} for name, row in record["selected"].items()},
            "verification_mode": MODE, "context": CONTEXT, "context_sha256": CONTEXT_SHA,
            "external_functions": record["runtime_direct_helpers"], "external_globals": {}}


def validate_spec(spec, root=ROOT):
    record = context_record(root)
    check(_same_typed(spec, unit_spec(record)) and tuple(record["selected"]) == SELECTED
          and set(record["runtime_direct_helpers"]) == {BASE_DTOR, DELETE}
          and record["profile"] == PROFILE and record["schema_version"] == 1 and record["credit"] == ZERO
          and record["flags"] == list(FLAGS), "HitWarning destructor unit ownership or ordered flags differ")
    for path, key in ((SOURCE, "source"), (LICENSE, "license")):
        check(record[key] == {"path": path, **identity((root / path).read_bytes())},
              f"HitWarning destructor {key} differs")
    return record


def validate_unit_record(spec, runtime, record):
    check(_same_typed(spec, unit_spec(record)), "HitWarning destructor unit specification differs")
    selected = [row for row in record["selected"].values() if row["sha256"] == runtime.get("sha256")]
    check(selected and _same_typed(runtime, {"origin":"game", "section":".text", "size":selected[0]["size"],
          "sha256":selected[0]["sha256"], "verification":"got_linked_code",
          "external_functions":record["runtime_direct_helpers"], "external_globals":{},
          "context_profile":PROFILE, "context_sha256":CONTEXT_SHA}), "HitWarning destructor recorded proof differs")
    return record["runtime_direct_helpers"]


def expand(record, root=ROOT):
    raw = (root / BASE).read_bytes()
    check(record["got_base_context"] == {"path":BASE, "sha256":BASE_SHA}
          and digest(raw) == BASE_SHA, "HitWarning destructor shared GOT context differs")
    base = json.loads(raw)
    check(base["retail"]["sha256"] == record["retail_sha256"] == RETAIL_SHA
          and [x["name"] for x in base["dsos"]] == list(DSOS), "HitWarning destructor retail or DSO pins differ")
    rows = base["context_symbols"].copy()
    for index, row in ALTS:
        rows.insert(index, row)
    omitted = {*SELECTED, VTABLE}
    declarations = [row for row in rows if row[0] not in omitted]
    check(len(rows) - len(declarations) == len(omitted)
          and len({row[0] for row in declarations}) == len(declarations)
          and record["got_context_declarations"] == {"count":len(declarations), "sha256":canonical_sha(declarations)},
          "HitWarning destructor typed declaration order or scope differs")
    return {**{name:base[name] for name in COMMON}, "context_symbols":declarations, "dsos":base["dsos"],
            "schema_version":1, "profile":PROFILE, "retail":base["retail"], "credit":ZERO,
            "context_symbol_fields":retail_got.SYMBOL_FIELDS}


def section_bytes(elf, section):
    raw = elf.data[section.sh_offset:section.sh_offset + section.sh_size]
    check(len(raw) == section.sh_size and not section.is_nobits, "Truncated HitWarning section")
    return raw


def mapping(elf, section, start, size):
    return [(s.name, s.st_value - start, s.st_info, s.st_other, s.st_size) for s in elf.symbols
            if s.table == ".symtab" and s.st_shndx == section.index and s.name.split(".",1)[0] in ("$a","$t","$d")
            and start <= s.st_value < start + size]


def check_mappings(elf, section, start, size, expected):
    check(mapping(elf, section, start, size) == [(name, offset, 0, 0, 0) for name, offset in expected],
          f"HitWarning ARM/Thumb/data mapping differs in {section.name}")


def selected_symbols(elf, record, *, original=False):
    symbols = {}
    for name, row in record["selected"].items():
        address = int(row["address"], 16)
        symbol = select(elf,name,address & 1 if original else address,kind="code")
        check((symbol.st_size, symbol.st_info, symbol.st_other) == (row["size"],18,0)
              and symbol.is_thumb == (row["mode"] == "Thumb"), f"HitWarning selected symbol differs: {name}")
        symbols[name] = symbol
    check(len({s.st_shndx for s in symbols.values()}) == len(SELECTED),
          "HitWarning selected functions must have distinct section owners")
    return symbols


def validate_object(elf, record):
    check((elf.e_type,elf.e_machine,elf.e_flags,elf.e_entry) == (ET_REL,EM_ARM,0x05000000,0),
          "HitWarning destructor original must be ARM EABI5 ET_REL")
    symbols = selected_symbols(elf, record, original=True)
    table = select(elf,VTABLE,0,kind="data")
    table_spec = record["compiler_owned_vtable"]
    check((table.st_size,table.st_info,table.st_other) == (124,17,0), "HitWarning original vtable symbol differs")
    all_symbols = [s for s in elf.symbols if s.table == ".symtab"]
    check(len(all_symbols) == len(elf.symbols)
          and Counter(s.name for s in all_symbols if s.st_bind and not s.is_undefined) == Counter((*SELECTED,VTABLE)),
          "HitWarning original public definitions differ")
    declared_imports = {row["name"] for row in record["external_vtable_code_bindings"]} | {DELETE, "_GLOBAL_OFFSET_TABLE_"}
    imports = [s for s in all_symbols if s.name and s.is_undefined]
    check(Counter(s.name for s in imports) == Counter(declared_imports) and
          all((s.st_info,s.st_value,s.st_size,s.st_other,s.st_shndx) == (16,0,0,0,0) for s in imports),
          "HitWarning original undefined roles differ")
    roles = {name: row["input_rel"] for name, row in record["selected"].items()}
    roles[VTABLE] = [[row["offset"],2,row["name"],"00000000"] for row in table_spec["pointer_roles"]]
    sections = {name:elf.sections[sym.st_shndx] for name,sym in (symbols | {VTABLE:table}).items()}
    check({s.index for s in sections.values()} == {s.index for s in elf.sections if s.is_alloc and s.sh_size}
          and sum(s.sh_size for s in sections.values()) == 276, "HitWarning original allocated scope differs")
    rel_tables = [s for s in elf.sections if s.sh_type in (4,9) or s.name.startswith((".rel.",".rela."))]
    sites = list(relocations(elf))
    check(len(rel_tables) == 6 and len(sites) == 35, "HitWarning explicit REL table/count scope differs")
    for name, section in sections.items():
        descriptor = record["selected"].get(name)
        shape = (TABLE_INPUT,3,128,8) if name == VTABLE else (descriptor["input"],6,descriptor["section_size"],4)
        check((section.name,section.sh_flags,section.sh_size,section.sh_addralign) == shape
              and (section.sh_addr,section.sh_type,section.sh_entsize) == (0,1,0), f"Wrong original section: {name}")
        raw = section_bytes(elf, section)
        extent = 124 if name == VTABLE else descriptor["size"]
        marks = [("$d",0)] if name == VTABLE else descriptor["map"]
        check_mappings(elf, section, 0, section.sh_size, marks)
        rel, = [s for s in rel_tables if s.sh_info == section.index]
        check((rel.name,rel.sh_type,rel.sh_flags,rel.sh_addr,rel.sh_size,rel.sh_link,rel.sh_entsize,rel.sh_addralign) ==
              (".rel" + section.name,9,0,0,8*len(roles[name]),elf.section(".symtab").index,8,4), "Wrong original REL metadata")
        active = [r for r in sites if r.target_section == section.index]
        values = [[r.location,r.type_id,all_symbols[r.symbol_index].name,raw[r.location:r.location+4].hex()] for r in active]
        check(values == roles[name] and all(r.section == rel.name and r.symbol_table == ".symtab"
              and r.addend is None and r.overlap_width == 4 for r in active), f"HitWarning original REL roles differ: {name}")
        for r in active:
            target = all_symbols[r.symbol_index]
            if target.name in symbols or target.name == VTABLE:
                check(target == (symbols | {VTABLE:table})[target.name], "REL points to foreign definition")
            elif target.name.startswith(".LTHUNK"):
                alias, consumer = THUNKS[name]
                thumb = symbols[consumer]
                check((target.name,target.st_value,target.st_size,target.st_info,target.st_other,target.st_shndx) ==
                      (alias,1,thumb.st_size,2,0,thumb.st_shndx), "ARM REL32 does not name the corresponding local Thumb alias")
            else:
                check(target in imports, "REL import is not the exact undefined symbol")
        if name == VTABLE:
            check(digest(raw[:extent]) == record["original_table_sha256"]
                  and raw[extent:] == bytes(4), "Original table header or uncredited table tail differs")
        else:
            check(digest(raw[:extent]) == record["original_body_sha256"][name]
                  and raw[extent:].hex() == descriptor["tail"], f"Original fixed code or uncredited tail differs: {name}")
    check(identity(elf.data) == record["observed_original_with_dumps"], "Full HitWarning original compiler identity differs")
    return symbols


def check_consumers(name, body, start):
    for offset,target in CALLS.get(name, ()):
        check(direct_branch(body,offset,start + offset,"thumb") == (4,0xf000d000,target),
              f"Wrong HitWarning Thumb BL consumer: {name}")
    if name in (D1,D2):
        got_delta, table_offset = struct.unpack_from("<II",body,36)
        check(start + 12 + got_delta == GOT and GOT + table_offset == SLOT,
              "HitWarning destructor GOTPC / table GOT_BREL differs")
    if name in THUNKS:
        target = 0x2BA699 if name == T1 else 0x2BA6D9
        check(struct.unpack("<5I",body) == (0xe59fc008,0xe08fc00c,0xe2400004,0xe12fff1c,9)
              and start + 12 + 9 == target, "HitWarning ARM thunk transfer / adjustment differs")


def check_table(elf, record, *, linked):
    expected = record["compiler_owned_vtable"]
    table = select(elf,VTABLE,TABLE,kind="data")
    section = elf.sections[table.st_shndx]
    body = symbol_bytes(elf,table)
    check((table.st_info,table.st_other,table.st_size) == (17,0,124)
          and (section.name,section.sh_flags,section.sh_type) == (TABLE_OUTPUT,3,1)
          and digest(body) == expected["sha256"] and elf.read_at(TABLE+124,4) == bytes(4),
          "HitWarning vtable structure, bytes or uncredited tail differs")
    if linked:
        check((section.sh_addr,section.sh_size,section.sh_addralign,section.sh_entsize) == (TABLE,128,8,0),
              "HitWarning vtable lacks its sole allocated linked owner")
        check_mappings(elf,section,TABLE,128,[("$d",0)])
    exact_file_load(elf,section,6)
    check(expected["address_points"] == [8,84,112] and all(
          struct.unpack_from("<i",body,int(off))[0] == word for off,word in expected["header_words"].items()),
          "HitWarning vtable group headers differ")
    expected_rel = [row["runtime_relative_role"] for row in expected["pointer_roles"]]
    check(len(expected_rel) == 25 and retail_got.normalize_relocations(elf,TABLE,128) == expected_rel,
          "HitWarning complete vtable RELATIVE roles differ")
    check(all(struct.unpack_from("<I",body,row["offset"])[0] == int(row["retail_address"],16)
              and bool(int(row["retail_address"],16)&1) == (row["mode"] == "Thumb")
              for row in expected["pointer_roles"]), "HitWarning vtable pointer identity or mode differs")
    return table


def validate_retail(elf, spec, record):
    check(_same_typed(spec,unit_spec(record)) and digest(elf.data) == RETAIL_SHA
          and elf.needed_libraries() == list(DSOS)
          and retail_bindings(elf,spec) == record["runtime_direct_helpers"],
          "HitWarning destructor retail identity, DSOs or direct helpers differ")
    context = expand(record)
    check(retail_got._inventory_tables(elf) == tuple(context[k] for k in COMMON), "Live retail GOT/PLT inventory differs")
    for name, row in record["selected"].items():
        address = int(row["address"],16)
        symbol = select(elf,name,address,kind="code")
        body = symbol_bytes(elf,symbol)
        section = elf.sections[symbol.st_shndx]
        check((symbol.st_size,symbol.st_info,symbol.st_other,section.name) == (row["size"],18,0,".text")
              and digest(body) == row["sha256"], f"Retail HitWarning extent differs: {name}")
        assert_relocation_free(elf,symbol)
        exact_file_load(elf,section,5)
        check_mappings(elf,section,address&~1,symbol.st_size,row["map"])
        if row["tail"]:
            check(elf.read_at((address&~1)+symbol.st_size,len(bytes.fromhex(row["tail"]))).hex() == row["tail"],
                  "Retail D0 padding differs")
        check_consumers(name,body,address&~1)
    check_table(elf,record,linked=False)
    declarations = {row[0]:tuple(row) for row in context["context_symbols"]}
    for row in record["external_vtable_code_bindings"]:
        symbol = select(elf,row["name"],int(row["address"],16),kind="code")
        check(typed(symbol) == declarations[row["name"]] and symbol.st_size == row["size"]
              and symbol.is_thumb == (row["mode"] == "Thumb"), f"Retail typed virtual binding differs: {row['name']}")
    return record


def validate_loader(elf, expected):
    check((elf.e_type,elf.e_machine,elf.e_flags,elf.e_entry) == (ET_DYN,EM_ARM,0x05000002,0xB094C0)
          and elf.data[:52].hex() == expected["elf_header"] and elf.needed_libraries() == list(DSOS),
          "HitWarning destructor canonical ELF header or DSO order differs")
    loads = expected["loads"]
    fingerprints = {"program_headers":expected["program_headers"],
                    "load_file_sha256":[row["file_backed_sha256"] for row in loads]}
    headers = validate_load_fingerprints(elf, fingerprints)
    allocated = [s for s in elf.sections if s.is_alloc and s.sh_size]
    check(Counter(s.name for s in allocated) == Counter(name for group in GROUPS for name in group),
          "HitWarning linked allocated section scope differs")
    check(len(headers) == 8 and list(row[0] for row in headers) == [1]*6 + [2,0x6474e551]
          and headers[0][1] == 0, "HitWarning complete LOAD/DYNAMIC/STACK inventory differs")
    owners = {s.name:s for s in allocated}
    for index,(group,flags) in enumerate(zip(GROUPS,GROUP_FLAGS,strict=True)):
        load = loads[index]
        check(load["index"] == index and tuple(load["sections"]) == group
              and tuple(load["program_header"]) == headers[index], "HitWarning LOAD fingerprint scope differs")
        check(all(exact_file_load(elf,owners[name],flags)["index"] == index for name in group),
              "HitWarning section not solely owned by its expected LOAD")
    dynamic,rel,jump,sym,strings,hash_table,plt = (owners[n] for n in
        (".dynamic",".rel.dyn",".rel.plt",".dynsym",".dynstr",".hash",".plt"))
    check(headers[-2] == (2,dynamic.sh_offset,dynamic.sh_addr,dynamic.sh_addr,208,208,6,4) and
          headers[-1] == (0x6474e551,0,0,0,0,0,7,4), "HitWarning PT_DYNAMIC or GNU_STACK differs")
    check((dynamic.sh_type,dynamic.sh_addr,dynamic.sh_size,dynamic.sh_flags,dynamic.sh_entsize,dynamic.sh_link) ==
          (6,0x673AA0,208,3,8,strings.index) and rel.sh_link == jump.sh_link == hash_table.sh_link == sym.index
          and jump.sh_info == plt.index and sym.sh_link == strings.index
          and (rel.sh_type,jump.sh_type,sym.sh_type,strings.sh_type,hash_table.sh_type) == (9,9,11,3,5)
          and (rel.sh_entsize,jump.sh_entsize,sym.sh_entsize) == (8,8,16)
          and (rel.sh_size,jump.sh_size) == (3219*8,303*8) and rel.sh_addr + rel.sh_size == jump.sh_addr
          and [s for s in elf.sections if s.sh_type in (4,9)] == [rel,jump], "HitWarning runtime table relationships differ")
    live_dynamic = list(struct.iter_unpack("<II",section_bytes(elf,dynamic)))
    ordered = expected["dynamic"]
    check(live_dynamic == [tuple(row) for row in ordered["active"]] + [(0,0)]*5
          and len(ordered["active"]) == 21 and ordered["zero_rows"] == 5
          and ordered["relative_prefix"] == 3212, "HitWarning exact ordered dynamic rows or zero tail differs")
    raw_strings = section_bytes(elf,strings)
    for row in ordered["needed"]:
        name = row["name"].encode("ascii")
        offset = row["dynstr_offset"]
        token = b"\0" + name + b"\0"
        check(raw_strings.find(token) == offset - 1 and raw_strings.find(token,offset) == -1,
              "HitWarning DT_NEEDED does not identify a unique complete string")
    records = [info for _,info in struct.iter_unpack("<II",section_bytes(elf,rel))]
    jmps = [info for _,info in struct.iter_unpack("<II",section_bytes(elf,jump))]
    count = sym.sh_size // 16
    check(records[:3212] == [23]*3212
          and all((info&255) == 21 and 0 < info>>8 < count for info in records[3212:])
          and all((info&255) == 22 and 0 < info>>8 < count for info in jmps), "HitWarning loader relocation prefix differs")
    raw_hash = section_bytes(elf,hash_table)
    buckets,chains = struct.unpack_from("<II",raw_hash)
    check(buckets > 0 and chains == count and len(raw_hash) == 4*(2+buckets+chains)
          and all(index < chains for index, in struct.iter_unpack("<I",raw_hash[8:])), "HitWarning SysV dynamic hash scope differs")
    return headers


def placements(record):
    return [{"name":name,"output":OUTPUTS[name],"input":row["input"],"start":int(row["address"],16)&~1,
             "size":row["section_size"]} for name,row in record["selected"].items()] + [
            {"name":VTABLE,"output":TABLE_OUTPUT,"input":TABLE_INPUT,"start":TABLE,"size":128}]


def validate_map(raw, record, seeds, elf):
    lines = raw.decode("utf-8").splitlines()
    check(raw.count(b"Linker script and memory map") == 1 and b"\0" not in raw, "Malformed HitWarning linker map")
    owners = []
    for placement,row in zip(placements(record),record["observed_normal"]["map_scope"],strict=True):
        name,section = placement["output"],placement["input"]
        selector = f"*original.o({section})"
        block = map_block(lines,name)
        check(len(block) >= 3 and block[1] == selector,"Wrong HitWarning map input selector")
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
              f"HitWarning original.o must solely own the full map extent: {name}")
        owners.append(row)
    return {"sha256":digest(raw),"original_owners":owners,"seeds":map_proof(raw,[],seeds,elf)}


def validate_linked(elf, record, context, seeds, raw_map, *, retail=None):
    proof_record = record["observed_normal"]
    selected = selected_symbols(elf,record)
    check(len({s.st_shndx for s in selected.values()}) == len(SELECTED), "Linked code sections have shared ownership")
    for name,symbol in selected.items():
        row = record["selected"][name]
        start = int(row["address"],16)&~1
        section = elf.sections[symbol.st_shndx]
        check((section.name,section.sh_addr,section.sh_type,section.sh_flags,section.sh_size,
               section.sh_addralign,section.sh_entsize) == (OUTPUTS[name],start,1,6,row["section_size"],4,0),
              f"HitWarning linked allocated code section differs: {name}")
        body = symbol_bytes(elf,symbol)
        check(digest(body) == row["sha256"] and (retail is None or body == retail.read_at(start,len(body)))
              and section_bytes(elf,section)[len(body):].hex() == row["tail"], f"HitWarning linked body or tail differs: {name}")
        check_mappings(elf,section,start,section.sh_size,row["map"])
        assert_relocation_free(elf,symbol)
        check_consumers(name,body,start)
    table = check_table(elf,record,linked=True)
    if retail is not None:
        check(symbol_bytes(elf,table) == retail.read_at(TABLE,124), "Owned linked table differs from retail")
    got,data = got_context._section(elf,".got",context["got"])
    plt,_ = got_context._section(elf,".plt",context["plt"])
    sites = list(relocations(elf))
    got_rows = got_context._got_relocations(elf,sites,got,data)
    check(Counter(rel.section for rel in sites) == {".rel.dyn":3219,".rel.plt":303}
          and all(GOT <= rel.location < GOT + 14000 or TABLE <= rel.location < TABLE + 124 for rel in sites)
          and len(got_rows) == 3497 and got_context._multiset(got_rows) == got_context._multiset(context["got"]["relocations"])
          and elf.read_at(SLOT,4) == struct.pack("<I",TABLE), "HitWarning complete GOT / table runtime scope differs")
    if retail is not None:
        check(all(elf.read_at(s.sh_addr,s.sh_size) == retail.read_at(s.sh_addr,s.sh_size) for s in (got,plt)),
              "HitWarning GOT or PLT bytes differ from retail")
    got_context._global_bindings(elf,context,got,data,got_rows,{*SELECTED,VTABLE})
    dynamic = [s for s in elf.symbols if s.table == ".dynsym"]
    imports = [retail_got.symbol_metadata(s) for s in dynamic if s.name and s.is_undefined]
    check(len(imports) == 310 and got_context._multiset(imports) == got_context._multiset(context["imports"]),
          "HitWarning complete dynamic imports differ")
    definitions = [*selected.values(),table,select(elf,"seed_globals",kind="code"),select(elf,"seed_imports",kind="code")]
    expected = Counter(tuple(row) for row in context["context_symbols"])
    expected.update(typed(s) for s in definitions)
    check(sum(expected.values()) == 26632 and Counter(typed(s) for s in dynamic if s.name) == expected
          and Counter(typed(s) for s in elf.defined_symbols(".symtab") if s.st_bind) ==
              Counter(row for row in expected.elements() if not row[-1]), "HitWarning whole typed symbol inventories differ")
    unnamed = [(s.st_shndx,s.st_value,s.st_info,s.st_other,s.st_size) for s in dynamic if not s.name]
    check(unnamed == [(0,0,0,0,0),(selected[T1].st_shndx,0x2BA684,3,0,0),(table.st_shndx,TABLE,3,0,0)],
          "HitWarning anonymous dynsym roles differ")
    for symbol in (*selected.values(),table):
        check([s for s in dynamic if s.name == symbol.name] ==
              [type(symbol)(symbol.name,symbol.st_value,symbol.st_size,symbol.st_info,symbol.st_other,symbol.st_shndx,".dynsym")],
              "HitWarning selected or table export owner differs")
    bindings = {r["name"]:(r["address"],r["size"]) for r in record["external_vtable_code_bindings"]}
    bindings[DELETE] = (record["runtime_direct_helpers"][DELETE]["address"],record["runtime_direct_helpers"][DELETE]["size"])
    declarations = {row[0]:tuple(row) for row in context["context_symbols"]}
    for name,(address,size) in bindings.items():
        matches = [s for s in elf.symbols if s.name == name]
        declaration = declarations[name]
        check(declaration[:3] == (name,address,size) and declaration[4] == 2 and declaration[-1] is False
              and len(matches) == 2 and {s.table for s in matches} == {".symtab",".dynsym"}
              and all(s.st_shndx == SHN_ABS and typed(s) == declaration for s in matches),
              f"HitWarning typed ABS code binding differs: {name}")
    origins = [s for s in elf.symbols if s.name == "_GLOBAL_OFFSET_TABLE_"]
    check(len(origins) == 1 and origins[0].table == ".symtab" and origins[0].st_shndx == SHN_ABS
          and typed(origins[0]) == ("_GLOBAL_OFFSET_TABLE_",hex(GOT),0,0,1,2,False), "HitWarning GOT origin differs")
    validate_loader(elf,proof_record["loader"])
    owned = validate_map(raw_map,record,seeds,elf)
    seed_proof = verify_linked_seeds(elf,seeds,context)
    check(seed_proof["import"]["complete_veneer_paths"] == 303, "HitWarning seed veneer inventory differs")
    check(identity(elf.data) == proof_record["elf"], "Whole HitWarning destructor ordinary ELF differs")
    return {"elf":identity(elf.data),"map":owned,"seeds":seed_proof,
            "code_bytes":sum(s.st_size for s in selected.values()),"owned_context_vtable_bytes":table.st_size,
            "uncredited_tail_bytes":6,"credit":ZERO}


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
          and obj.resolve() == obj and output.resolve() == output, "HitWarning destructor original/output path differs")
    original = ElfFile.load(str(obj))
    validate_object(original,record)
    if retail is not None:
        validate_retail(retail,spec,record)
    context = expand(record)
    binaries = {name:_binary(name) for name in ("gcc","as","ld")}
    dsos = _dsos(binaries["gcc"])
    check([{"name":path.name,**identity(path.read_bytes())} for path in dsos] == context["dsos"],
          "HitWarning destructor DSO order or byte pins differ")
    for path in dsos:
        dso = ElfFile.load(str(path))
        check(dso.soname() == path.name and dso.e_type == ET_DYN and dso.e_machine == EM_ARM
              and dso.e_flags >> 24 in (4,5), "HitWarning destructor DSO ABI differs")
    inputs = [obj, ROOT/SOURCE, ROOT/LICENSE, ROOT/CONTEXT, ROOT/BASE, *binaries.values(), *dsos]
    if retail is not None:
        path = Path(retail.path).resolve()
        check(retail_blob(path) == retail.data, "HitWarning destructor live retail changed")
        inputs.append(path)
    check(not output.exists() or all(not output.samefile(path) for path in inputs),
          "HitWarning destructor output aliases an input")
    hashes = _hashes(inputs)
    check(hashes[str(obj)] == digest(original.data) and hashes[str((ROOT/CONTEXT).resolve())] == CONTEXT_SHA
          and hashes[str((ROOT/BASE).resolve())] == BASE_SHA
          and all(hashes[str((ROOT/row["path"]).resolve())] == row["sha256"] for row in (record["source"],record["license"])),
          "HitWarning destructor validated inputs changed")
    work = Path(mkdtemp(prefix=UNIT+".context-", dir=output.parent))
    with (work/"original.o").open("xb") as copy:
        copy.write(original.data)
    hashes[str(work/"original.o")] = digest(original.data)
    sources = {}
    for role,(filename,source) in render(context,record).items():
        raw = source.encode("ascii")
        if filename in record["artifacts"]:
            check(identity(raw) == record["artifacts"][filename], f"HitWarning regenerated artifact differs: {filename}")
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
              "HitWarning destructor observed command differs")
        commands.append(list(map(str,result.args)))
        _unchanged(hashes)

    seeds = {}
    for role in ("global_source","import_source"):
        target = sources[role].with_suffix(".o")
        invoke("gcc",*retail_got.HARNESS_FLAGS,"-c",sources[role],"-o",target.name)
        seed = ElfFile.load(str(target))
        check(identity(seed.data) == record["artifacts"][target.name], "HitWarning seed bytes differ")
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
              "HitWarning metadata relocations or whole bytes differ")
        hashes[str(target)] = digest(metadata.data)
    fresh,link_map = work/"linked.elf",work/"context.map"
    invoke("ld","-shared","-Bsymbolic","-L",dsos[0].parent,"-rpath-link",dsos[0].parent,
           "-T",sources["script"].name,"-Map",link_map.name,"-o",fresh.name,"early-context.o",*dsos,
           "global-seed.o","import-seed.o","original.o","late-context.o")
    linked = ElfFile.load(str(fresh))
    proof = validate_linked(linked,record,context,seeds,link_map.read_bytes(),retail=retail)
    _unchanged(hashes)
    check(fresh.read_bytes() == linked.data and digest(link_map.read_bytes()) == proof["map"]["sha256"],
          "HitWarning destructor outputs changed during proof")
    (work/"provenance.json").write_text(json.dumps({"commands":commands,"proof":proof,"input_sha256":hashes,
        "retail_mode":"recorded_replay" if retail is None else "live","credit":ZERO},indent=2)+"\n",encoding="utf-8")
    os.replace(fresh,output)
    published = ElfFile.load(str(output))
    check(published.data == linked.data, "HitWarning destructor published image differs")
    return published

def diagnostic_reference(elf, record, asm_symbol):
    check(digest(elf.data) == RETAIL_SHA, "HitWarning diagnostic reference requires pinned retail")
    sources = [".syntax unified\n"]
    for name,row in record["selected"].items():
        symbol = select(elf,name,int(row["address"],16),kind="code")
        check(identity(symbol_bytes(elf,symbol)) == {"size":row["size"],"sha256":row["sha256"]},
              f"HitWarning diagnostic retail span differs: {name}")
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
    check(tuple(map(len,groups.values())) == (2,3,4), "Wrong HitWarning mixed mapping batch inventory")
    return [tuple(values[index] for values in groups.values() if index < len(values)) for index in range(4)]


def diagnostic_view_args(image, source, output):
    check(image.e_type == ET_DYN and source != output, "HitWarning diagnostic view requires a separate normal ELF")
    sections = sorted(OUTPUTS.values())
    return [*[f"--only-section={name}" for name in sections],"--strip-all",
            *[f"--rename-section={sec}=.text.{name}" for name,sec in OUTPUTS.items()],
            *[f"--change-section-address={name}=0" for name in sections],
            *[f"--keep-symbol={name}" for name in SELECTED],
            "--keep-symbol=$t","--keep-symbol=$d","--keep-symbol=$a",source,output]


def validate_diagnostic_view(view, record, *, linked):
    kind = ET_DYN if linked else ET_REL
    flags = 0x05000002 if linked else 0x05000000
    check((view.e_type,view.e_machine,view.e_flags) == (kind,EM_ARM,flags) and not list(relocations(view)),
          "HitWarning diagnostic view ABI or relocation scope differs")
    selected = selected_symbols(view,record,original=True)
    check(Counter(s.name for s in view.defined_symbols(".symtab") if s.st_bind and s.name) == Counter(SELECTED)
          and {s.st_shndx for s in selected.values()} == {s.index for s in view.sections if s.is_alloc and s.sh_size},
          "HitWarning code-only diagnostic view has foreign definitions or allocations")
    for name,symbol in selected.items():
        section = view.sections[symbol.st_shndx]
        row = record["selected"][name]
        check((section.name,section.sh_addr,section.sh_size,section.sh_type,section.sh_flags,section.sh_addralign) ==
              (row["input"],0,row["section_size"],1,6,4)
              and digest(symbol_bytes(view,symbol)) == row["sha256"]
              and section_bytes(view,section)[row["size"]:].hex() == row["tail"], "HitWarning diagnostic payload or tail differs")
        check(sorted(mapping(view,section,0,section.sh_size)) ==
              sorted((mark,offset,0,0,0) for mark,offset in row["map"]), "HitWarning diagnostic mapping differs")
    return {"view":identity(view.data),"selected_code_bytes":146,"uncredited_tail_bytes":2,"credit":ZERO}


def prepare_diagnostic_target(retail, output, spec, *, tool, asm_symbol):
    record = validate_spec(spec)
    output = Path(output).absolute()
    check(output.name == UNIT+".o" and output.resolve() == output, "HitWarning diagnostic reference path differs")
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
    os.replace(previous,output)
    check(identity(output.read_bytes()) == proof["view"], "Published HitWarning reference differs")
    return proof


def prepare_diagnostic_view(linked, output, spec, *, tool):
    record = validate_spec(spec)
    source,output = Path(linked.path).resolve(strict=True),Path(output).absolute()
    proof_path = output.with_suffix(".json")
    check(output.name == UNIT+".objdiff.elf" and output.resolve() == output
          and all(source != path and (not path.exists() or not source.samefile(path)) for path in (output,proof_path))
          and (not output.exists() or not proof_path.exists() or not proof_path.samefile(output)),
          "HitWarning normal ELF, view and provenance must be distinct")
    original = source.read_bytes()
    check(original == linked.data and identity(original) == record["observed_normal"]["elf"],
          "HitWarning diagnostic source is not the canonical ordinary ELF")
    work = Path(mkdtemp(prefix=UNIT+".view-",dir=output.parent))
    candidate = work/output.name
    tool("objcopy",*diagnostic_view_args(linked,source,candidate))
    proof = validate_diagnostic_view(ElfFile.load(str(candidate)),record,linked=True)
    check(source.read_bytes() == original, "HitWarning diagnostic conversion changed the ordinary ELF")
    os.replace(candidate,output)
    provenance = {"purpose":"diagnostic_only_no_credit","source":source.name,"source_sha256":digest(original),
                  "view_sha256":proof["view"]["sha256"], "selected":record["selected"],"credit":ZERO}
    (work/"view.json").write_text(json.dumps(provenance,indent=2)+"\n",encoding="utf-8")
    os.replace(work/"view.json",proof_path)
    check(source.read_bytes() == original and identity(output.read_bytes()) == proof["view"],
          "Published HitWarning linked view differs")
    return proof
