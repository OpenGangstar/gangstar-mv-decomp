"""Closed original-address validation for Objective code, paths and normal context."""
from dataclasses import asdict
import re
import struct

from . import got_context
from .elf import EM_ARM, ET_DYN, SHN_ABS, ElfFile
from .objective_localization import (CREDIT as ZERO, INPUT, START as SELECTED_ADDRESS,
                                     require as check, section_data as section_bytes)
from .objective_localization_pins import CALLS, EXTERNAL, NAME, POOLS, PROFILE, RET_SHA, UNIT
from .objective_localization_seed import verify_seed_extent
from .project import digest, relocations, select, symbol_bytes

INPUT_OBJECT = UNIT + ".o"
OUTPUTS = ((".objective_localization", INPUT, SELECTED_ADDRESS, 100, 6),
           *( (pool["output"], pool["input"], int(pool["address"],16), pool["size"],2) for pool in POOLS ))
LITERAL_LOADS = [{'instruction_offset': 16, 'register': 4, 'pc': '0x35e878', 'pool_offset': 80},
 {'instruction_offset': 18, 'register': 3, 'pc': '0x35e878', 'pool_offset': 84},
 {'instruction_offset': 38, 'register': 1, 'pc': '0x35e88c', 'pool_offset': 88},
 {'instruction_offset': 54, 'register': 1, 'pc': '0x35e89c', 'pool_offset': 92},
 {'instruction_offset': 62, 'register': 1, 'pc': '0x35e8a4', 'pool_offset': 96}]
FIXED_CONSUMERS = {20: [26985, 'Objective textId +20'],
 22: [17532, 'r4 adds architectural PC +0x1a'],
 24: [22726, 'r6 gets StringManager at Application+0x179e0'],
 26: [7243, 'textId + 1 comparison'],
 28: [53258, 'skip optional text update'],
 32: [26799, 'first RenderFX pointer at Objective+8'],
 44: [6241, 'r1 gets text path from r4 + r1'],
 56: [26797, 'second RenderFX pointer at Objective+8'],
 70: [6241, 'r1 gets button path from r4 + r1']}


def thumb_bl_displacement(data, offset):
    high, low = struct.unpack_from("<HH", data, offset)
    check(high & 0xf800 == 0xf000 and low & 0xf800 == 0xf800,"Objective expected Thumb BL")
    bits = ((high & 0x7ff) << 12) | ((low & 0x7ff) << 1)
    return (bits ^ 0x400000) - 0x400000


def prove_file_loads(elf, roles):
    """Require each selected range to be wholly file-backed by a single valid LOAD."""
    raw = elf.data
    offset, = struct.unpack_from("<I",raw,28)
    stride,count = struct.unpack_from("<HH",raw,42)
    check(offset >= 52 and stride == 32 and count and offset + stride * count <= len(raw),
          "Invalid linked program header table")
    loads = {}
    for index in range(count):
        row = struct.unpack_from("<8I",raw,offset + index * stride)
        kind,start,address,_,file_size,memory_size,_,align = row
        if kind != 1:
            continue
        check(file_size <= memory_size and start + file_size <= len(raw)
              and address + memory_size <= 0x100000000
              and (align <= 1 or (align & (align - 1) == 0 and start % align == address % align)),
              "Invalid PT_LOAD size, file span or congruence")
        loads[index] = row
    check(bool(loads),"No normal file-backed LOAD headers")
    proof = {}
    for name,(required,forbidden) in roles.items():
        section = elf.section(name)
        check(section is not None and section.sh_size > 0,f"Missing selected section {name}")
        address = section.sh_addr
        end = address + section.sh_size
        hits = [(index,row) for index,row in loads.items() if address < row[2] + row[5] and row[2] < end]
        check(len(hits) == 1,f"{name}: ambiguous or missing linked PT_LOAD owner")
        index,row = hits[0]
        _,file_offset,virtual_start,_,file_size,_,flags,_ = row
        check(virtual_start <= address < end <= virtual_start + file_size
              and section.sh_offset == file_offset + address - virtual_start
              and flags & required == required and not flags & forbidden,
              f"{name}: incorrect linked file/virtual backing or permissions")
        physical_aliases = [other for other,record in loads.items() if other != index
                            and section.sh_offset < record[1] + record[4]
                            and record[1] < section.sh_offset + section.sh_size]
        check(not physical_aliases,f"{name}: selected file payload is also mapped by another LOAD")
        proof[name] = {"program_header_index":index,"program_header":list(row),
                       "file_section_offset":section.sh_offset,"virtual_address":address,
                       "size":section.sh_size}
    return proof


def parse_map(raw):
    """Require exactly one canonical extent/selector/input in each of the three map blocks."""
    text = raw.decode("utf-8")
    marker = "Linker script and memory map"
    check("\0" not in text and text.count(marker) == 1, "Ambiguous linker map marker")
    before, memory_map = text.split(marker)
    check(not any(section in before for _,section,*_ in OUTPUTS), "Selected input occurs in map preamble")
    lines = memory_map.splitlines()
    check(sum(line.strip() == "LOAD " + INPUT_OBJECT for line in lines) == 1,
          "Canonical selected object LOAD missing or duplicated")
    hex_number = r"0x[0-9a-fA-F]+"
    result = []
    accepted_labels = (("Widgets::Objective::UpdateLocalization()",),
                       ("_ZL17objectiveTextPath",".LANCHOR0"),
                       ("_ZL19objectiveButtonPath",".LANCHOR1"))
    for index,(output,section,address,size,_) in enumerate(OUTPUTS):
        name_re = re.escape(output)
        headers = [i for i,line in enumerate(lines) if re.match(name_re + r"(?:\s|$)",line)]
        check(len(headers) == 1, f"Missing or duplicate {output}")
        start, = headers
        stop = next(i for i,line in enumerate(lines[start+1:], start+1) if line.startswith("."))
        after = OUTPUTS[index+1][0] if index < 2 else ".dynamic"
        check(re.match(re.escape(after) + r"(?:\s|$)",lines[stop]) is not None,
              f"Unexpected output after {output}")
        header = re.fullmatch(name_re + rf"(?:\s+({hex_number})\s+({hex_number}))?\s*",lines[start])
        check(header is not None, f"Unknown output header for {output}")
        rows = [line.strip() for line in lines[start+1:stop] if line.strip()]
        if header.group(1) is None:
            header = re.fullmatch(rf"({hex_number})\s+({hex_number})",rows.pop(0))
        check(header is not None and tuple(int(value,16) for value in header.groups()) == (address,size),
              f"Output extent changed for {output}")
        selector = INPUT_OBJECT + "(" + section + ")"
        check(rows and rows.pop(0) == selector and sum(line.strip() == selector for line in lines) == 1,
              f"Wrong selector for {output}")
        check(sum(bool(re.match(re.escape(section) + r"(?:\s|$)",line.lstrip())) for line in lines) == 1,
              f"Input section {section} contributes outside its unique output")
        check(rows and rows[0].startswith(section),f"Missing original input for {output}")
        contribution = rows.pop(0)
        if contribution == section:
            check(bool(rows), f"Missing continued input for {output}")
            contribution += " " + rows.pop(0)
        expected = re.fullmatch(re.escape(section) + rf"\s+({hex_number})\s+({hex_number})\s+"
                                + re.escape(INPUT_OBJECT),contribution)
        check(expected is not None and tuple(int(value,16) for value in expected.groups()) == (address,size),
              f"Wrong extent/file on input for {output}")
        seen = set()
        for row in rows:
            label = re.fullmatch(rf"({hex_number})\s+(\S+)",row)
            check(label is not None and label.group(2) in accepted_labels[index] and label.group(2) not in seen
                  and int(label.group(1),16) == address, f"Unknown extra map row, fill or veneer for {output}")
            seen.add(label.group(2))
        check(index != 0 or seen == set(accepted_labels[0]),"Missing selected public code map symbol")
        result.append({"output":output,"input":section,"file":INPUT_OBJECT,"address":hex(address),"size":size})
    return {"sha256":digest(raw),"contributions":result,"credit":ZERO}


def validate_linked(manifest, linked_path, map_path, global_seed, import_seed):
    """Verify the linked bytes, complete context, sole contributions and native destinations."""
    linked_raw = linked_path.read_bytes()
    map_raw = map_path.read_bytes()
    elf = ElfFile.parse(linked_path.as_posix(),linked_raw)
    check((elf.e_type, elf.e_machine, elf.e_flags) == (ET_DYN,EM_ARM,0x05000002),
          "Linked image requires ARM EABI5 ET_DYN")
    check(elf.needed_libraries() == [row["name"] for row in manifest["dsos"]],
          "Linked DSO list and order differ from actual pinned inputs")
    check(elf.soname() is None and dict(elf.dynamic_entries()).get(16) == 0,
          "Shared context is missing its expected dynamic symbolic binding")
    context_info = {".dynamic":(6,3,0x673aa0),".got":(1,3,0x673b88),".plt":(1,6,0x27e3c8),
                    ".seeds":(1,6,0xb00000),".hash":(5,2,0xc00000),".dynsym":(11,2,None),
                    ".dynstr":(3,2,None),".rel.dyn":(9,2,None),".rel.plt":(9,2,None)}
    allocated = [s for s in elf.sections if s.is_alloc and s.sh_size]
    wanted = set(context_info) | {name for name, *_ in OUTPUTS}
    check(len(allocated) == len(wanted) and {s.name for s in allocated} == wanted,
          "Unexpected allocated linked section or missing selected/pool section")
    for field in ("sh_addr", "sh_offset"):
        spans = sorted((getattr(s,field),getattr(s,field)+s.sh_size) for s in allocated)
        check(all(left[1] <= right[0] for left,right in zip(spans,spans[1:])),
              f"Overlapping linked section ranges for {field}")
    sections = {}
    for section in allocated:
        payload = section_bytes(elf,section)
        check(len(payload) == section.sh_size and 0 <= section.sh_offset
              and section.sh_type != 8 and section.sh_addr % section.sh_addralign == 0, "Invalid allocated file extent")
        sections[section.name] = {**asdict(section),"sha256":digest(payload)}
        if section.name in context_info:
            typ,flags,addr = context_info[section.name]
            check((section.sh_type,section.sh_flags) == (typ,flags) and (addr is None or section.sh_addr == addr),
                  f"Wrong context section metadata for {section.name}")
    seed_proof = verify_seed_extent(elf, sections[".seeds"], manifest, map_raw,
                                   global_seed, import_seed)

    got, got_bytes = got_context._section(elf,".got",manifest["got"])
    plt, plt_bytes = got_context._section(elf,".plt",manifest["plt"])
    for sec,body in ((got,got_bytes),(plt,plt_bytes)):
        check(sec.sh_addralign == sec.sh_entsize == 4,
              "Complete linked GOT/PLT contents differ")
    origins = [s for s in elf.symbols if s.name == "_GLOBAL_OFFSET_TABLE_"]
    check(len(origins) == 1 and (origins[0].table,origins[0].st_value,origins[0].st_size,
          origins[0].st_info,origins[0].st_other,origins[0].st_shndx) == (".symtab",0x673b88,0,1,2,SHN_ABS),
          "GOT base must be exact linker output symbol")
    sites = list(relocations(elf))
    check(len(sites) == 3497 and all(got.sh_addr + 12 <= site.location
          and site.location + site.overlap_width <= got.sh_addr + got.sh_size for site in sites),
          "Linked relocation is outside the authenticated complete GOT")
    check({s.name for s in elf.sections if s.sh_type in (4,9)} == {".rel.dyn",".rel.plt"},
          "New or unexpected relocation table")
    table_policy = {"got":{"global_offset":1224},"relocations":3497,
                    "roles":{21:7,22:303,23:3187},"global_references":3194}
    rows = got_context._got_relocations(elf,sites,got,got_bytes,profile=table_policy)
    check(got_context._multiset(rows) == got_context._multiset(manifest["got"]["relocations"]),
          "Complete normalized GOT/import relocation identities differ")
    got_context._global_bindings(elf,manifest,got,got_bytes,rows,{NAME},profile=table_policy)
    dynamic_imports = [got_context._metadata(s) for s in elf.symbols if s.table == ".dynsym" and s.is_undefined and s.name]
    check(len(dynamic_imports) == 310 and got_context._multiset(dynamic_imports) == got_context._multiset(manifest["imports"]),
          "Complete normalized dynamic imports differ")

    for index,(name,_,address,size,flags) in enumerate(OUTPUTS):
        section = elf.section(name)
        check((section.sh_type,section.sh_flags,section.sh_addr,section.sh_size,section.sh_addralign,section.sh_entsize) ==
              (1,flags,address,size,4,0), f"Selected section {name} identity changed")
        check(digest(section_bytes(elf,section)) == (POOLS[index-1]["sha256"] if index else RET_SHA),
              f"Whole selected section {name} differs")
        if index:
            pool = POOLS[index-1]
            for key in ("anchor","owner"):
                survivors = [s for s in elf.symbols if s.name == pool[key]]
                size_and_type = (0,0) if key == "anchor" else (pool["string_size"],1)
                check(len(survivors) <= 1 and all(
                      (s.table,s.st_value,s.st_size,s.st_info,s.st_other,s.st_shndx) ==
                      (".symtab",address,*size_and_type,0,section.index) for s in survivors),
                      f"Retained {key} in {name} differs")

    selected = select(elf,NAME,0x35e865,kind="code")
    resolved = [s for s in elf.symbols if s.name == NAME]
    check({s.table for s in resolved} == {".symtab",".dynsym"} and len(resolved) == 2 and all(
          (s.st_value,s.st_size,s.st_info,s.st_other,s.st_shndx) ==
          (0x35e865,100,0x12,0,elf.section(OUTPUTS[0][0]).index) for s in resolved), "Linked Objective identity differs")
    check([(s.name,s.st_value) for s in elf.symbols if s.table == ".symtab" and s.st_shndx == selected.st_shndx
          and s.name.startswith("$")] == [("$t",SELECTED_ADDRESS),("$d",SELECTED_ADDRESS+80)],
          "Linked selected code/data mapping differs")
    raw = symbol_bytes(elf,selected)
    check(digest(raw) == RET_SHA, "Full original-address selected comparison failed")
    calls = []
    for offset,cname in CALLS:
        target = SELECTED_ADDRESS + offset + 4 + thumb_bl_displacement(raw,offset)
        expected = EXTERNAL[cname]
        retail_entry = int(expected["address"],16)
        helpers = [s for s in elf.symbols if s.name == cname]
        check(target | 1 == retail_entry and len(helpers) == 2
              and {s.table for s in helpers} == {".symtab",".dynsym"}
              and all((s.st_value,s.st_size,s.st_info,s.st_other,s.st_shndx) ==
                      (retail_entry,expected["size"],0x12,0,SHN_ABS) for s in helpers),
              f"Linked Thumb call/binding differs at +{offset:#x}")
        check(not any(sec.sh_addr <= target < sec.sh_addr + sec.sh_size for sec in allocated),
              "One of the original external helpers gained substitute storage")
        calls.append({"offset":offset,"name":cname,"thumb_target":hex(retail_entry)})
    for entry in LITERAL_LOADS:
        off = entry["instruction_offset"]
        op = struct.unpack_from("<H",raw,off)[0]
        check(op & 0xf800 == 0x4800 and (op >> 8) & 7 == entry["register"] and
              ((SELECTED_ADDRESS + off + 4) & ~3) + (op & 255) * 4 == SELECTED_ADDRESS + entry["pool_offset"],
              "Linked literal LDR consumer differs")
    for offset,(opcode,label) in FIXED_CONSUMERS.items():
        check(struct.unpack_from("<H",raw,int(offset))[0] == opcode,f"Linked {label} differs")
    gotpc, app, text, button_id, button = struct.unpack_from("<IIiIi",raw,80)
    check(SELECTED_ADDRESS + 0x1a + gotpc == got.sh_addr == 0x673b88 and
          (app,button_id,got.sh_addr+text,got.sh_addr+button) == (0x179e0,0x103d,0x5c3e00,0x5c3e18),
          "Linked GOT base, Application field, localization ID or readonly path differs")
    proof = parse_map(map_raw)
    check(linked_path.read_bytes() == linked_raw and map_path.read_bytes() == map_raw,"Linked inspection input changed")
    owners = prove_file_loads(elf, {OUTPUTS[0][0]:(5,2), OUTPUTS[1][0]:(4,2), OUTPUTS[2][0]:(4,2),
                                  ".plt":(5,2), ".got":(6,0), ".seeds":(5,2)})
    return {"profile":PROFILE,"normal_elf_sha256":digest(linked_raw),"map":proof,"allocations":sections,
            "file_backing":owners,
            "linked_selected_sha256":digest(raw),"linked_selected_bytes":len(raw),"linked_direct_calls":calls,
            "seed_semantics":seed_proof,"complete_got_plt_imports":True,"original_addresses_verified":True,"credit":ZERO}
