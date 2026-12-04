"""Semantic proof of both Objective context seed bodies and all import veneers."""
from collections import Counter
import re
import struct

from .objective_localization import require as check
from .objective_localization_pins import PROVEN_SEED_GLOBAL_SHA
from .project import digest, relocations, select, symbol_bytes

SEED_START = 0xb00000
IMPORT_START = 0xb07d0c
STUB_START = 0xb081d0
STUB_END = 0xb09004
SEED_END = 0xb094c0
GLOBAL_SIZE = IMPORT_START - SEED_START
GLOBAL_LINKED_SHA = PROVEN_SEED_GLOBAL_SHA
SECTION = (1, 6, SEED_START, SEED_END - SEED_START, 8, 0)

MAP_ROWS = (
    r"\.seeds\s+0x00b00000\s+0x94c0",
    r"\s+\*global-seed\.o\(\.text\)",
    r"\s+\.text\s+0x00b00000\s+0x7d0c\s+global-seed\.o",
    r"\s+0x00b00000\s+seed_globals",
    r"\s+\*import-seed\.o\(\.text\)",
    r"\s+\.text\s+0x00b07d0c\s+0x4c4\s+import-seed\.o",
    r"\s+0x00b07d0c\s+seed_imports",
    r"\s+\.text\.stub\s+0x00b081d0\s+0xe34\s+linker stubs",
)


def blx_target(raw, offset):
    """Decode old Thumb BLX immediate, using ARM word-aligned PC."""
    high, low = struct.unpack_from("<HH",raw,offset)
    check(high & 0xf800 == 0xf000 and low & 0xf801 == 0xe800,
          f"Unexpected seed call encoding at +{offset:#x}")
    relative = ((high & 0x7ff) << 12) | ((low & 0x7ff) << 1)
    return ((IMPORT_START + offset + 4) & ~3) + ((relative ^ 0x400000) - 0x400000)


def validate_import_seed(image, raw_object, import_rows):
    section = image.section(".seeds")
    check((section.sh_addr, section.sh_size) == (SEED_START,SEED_END-SEED_START), "Unexpected seed bounds")
    linked = select(image,"seed_imports",IMPORT_START | 1,kind="code")
    unlinked = select(raw_object,"seed_imports",1,kind="code")
    check((linked.st_size,linked.st_info,linked.st_other,linked.st_shndx) ==
          (1220,0x12,0,section.index), "Incorrect linked seed import definition")
    body = symbol_bytes(image,linked)
    original = symbol_bytes(raw_object,unlinked)
    check(len(body) == len(original) == STUB_START-IMPORT_START == 1220, "Import seed size/partition differs")
    raw_calls = list(relocations(raw_object))
    expected_offsets = list(range(4,1216,4))
    check([entry.location for entry in raw_calls] == expected_offsets and len(import_rows) == 303,
          "Original import seed call coverage differs")
    fixed = set(range(len(body))) - {offset+byte for offset in expected_offsets for byte in range(4)}
    check(all(body[off] == original[off] for off in fixed),"Import seed fixed Thumb bytes differ")
    imports = [s for s in raw_object.symbols if s.table == ".symtab"]
    stub_symbols = [s for s in image.symbols if s.table == ".symtab" and STUB_START <= s.st_value < STUB_END
                    and s.st_shndx == section.index]
    veneers = {s.name:s for s in stub_symbols if s.is_func}
    check(len(stub_symbols) == 303*3 and len(veneers) == 303,"Missing or unexpected veneer symbols")
    mappings = {(s.name,s.st_value) for s in stub_symbols if not s.is_func}
    calls = []
    for entry,row in zip(raw_calls,import_rows):
        offset = entry.location
        name = row["name"]
        callee = imports[entry.symbol_index]
        check(entry.addend is None and entry.symbol_table == ".symtab" and entry.type_id == 10
              and entry.target_section == unlinked.st_shndx
              and callee.name == name and callee.is_undefined and callee.st_bind == 1
              and original[offset:offset+4].hex() == "fff7feff","Incorrect canonical import seed REL call")
        target = blx_target(body,offset)
        veneer = veneers["__" + name + "_from_thumb"]
        check((veneer.st_value,veneer.st_size,veneer.st_info,veneer.st_other) == (target,12,2,0)
              and ("$a",target) in mappings and ("$d",target+8) in mappings,
              f"Wrong named ARM veneer for source import {name}")
        ldr,branch,word = struct.unpack("<IIi",image.read_at(target,12))
        plt_target = target + 12 + word
        check((ldr,branch,plt_target) == (0xe59fc000,0xe08ff00c,int(row["address"],16)),
              f"Wrong ARM veneer destination or encoding for {name}")
        check(digest(image.read_at(plt_target,row["size"])) == row["sha256"],
              f"Original PLT entry bytes differ for {name}")
        calls.append({"name":name,"seed_call_site":hex(IMPORT_START+offset),
                      "veneer":hex(target),"plt":hex(plt_target),"veneer_displacement":word,
                      "retail_got_slot":row["got_address"]})
    check({int(row["veneer"],16) for row in calls} == set(range(STUB_START,STUB_END,12)),
          "Veneers fail complete contiguous bijection")
    return calls


def validate_seed_map(raw):
    """Require just both canonical seed inputs followed by generated stubs."""
    text = raw.decode("utf-8")
    marker = "Linker script and memory map"
    check("\0" not in text and text.count(marker) == 1, "Missing or ambiguous seed link map")
    lines = text.split(marker)[1].splitlines()
    starts = [i for i,row in enumerate(lines) if re.match(r"\.seeds(?:\s|$)",row)]
    check(len(starts) == 1,"Missing or duplicated .seeds output")
    start, = starts
    end = next((i for i in range(start + 1,len(lines)) if lines[i].startswith(".")),len(lines))
    block = [row.rstrip() for row in lines[start:end] if row.strip()]
    check(len(block) == len(MAP_ROWS) and all(re.fullmatch(pattern,row) for pattern,row in zip(MAP_ROWS,block)),
          "Missing, duplicate or changed seed map input")
    for name in ("global-seed.o","import-seed.o"):
        check(sum(row.strip() == f"LOAD {name}" for row in lines) == 1,f"Duplicate or missing LOAD of {name}")
        check(sum(bool(re.fullmatch(r"\s+\.text\s+0x[0-9a-f]+\s+0x[0-9a-f]+\s+" + re.escape(name),
                                    row.rstrip())) for row in lines) == 1,
              f"Duplicate or missing code input from {name}")
    return block


def prove_seed_mappings(image, global_object, import_object):
    """Require original translated mappings plus exactly one ARM/data pair per veneer."""
    section = image.section(".seeds")
    mappings = []
    for raw, base in ((global_object,SEED_START),(import_object,IMPORT_START)):
        idx = raw.section(".text").index
        mappings.extend((sym.name,sym.st_value + base,0,0,0) for sym in raw.symbols
                        if sym.table == ".symtab" and sym.st_shndx == idx and sym.name.startswith("$"))
    for addr in range(STUB_START,STUB_END,12):
        mappings.extend((("$a",addr,0,0,0),("$d",addr+8,0,0,0)))
    actual = [(sym.name,sym.st_value,sym.st_size,sym.st_info,sym.st_other) for sym in image.symbols
              if sym.table == ".symtab" and sym.st_shndx == section.index and sym.name.startswith("$")]
    check(Counter(actual) == Counter(mappings),"Missing, duplicate or out-of-range linked seed mapping")
    return len(actual)


def prove_seed_definitions(image):
    actual = image.section(".seeds")
    original_symbols = [sym for sym in image.symbols if sym.table == ".symtab" and sym.is_func
                        and sym.st_shndx == actual.index and SEED_START <= sym.st_value < STUB_START]
    check(len(original_symbols) == 2 and
          {sym.name for sym in original_symbols} == {"seed_globals","seed_imports"},
          "Missing or duplicate linked source seed symbol")


def prove_seed_tail(image):
    check(image.read_at(STUB_END,SEED_END-STUB_END) == bytes(SEED_END-STUB_END),
          "Nonzero bytes inside the post-veneer linked seed tail")


def verify_seed_extent(image, section_record, manifest, map_raw, global_object, import_object):
    """Prove fixed allocation, the original global bytes and all 303 import paths."""
    fields = ("sh_type","sh_flags","sh_addr","sh_size","sh_addralign","sh_entsize")
    check(tuple(section_record[name] for name in fields) == SECTION,"Linked seed allocation differs")
    actual = image.section(".seeds")
    check(tuple(getattr(actual,name) for name in fields) == SECTION,"Linked seed ELF section differs")
    global_seed = select(image,"seed_globals",SEED_START|1,kind="code")
    check((global_seed.st_size,global_seed.st_info,global_seed.st_other,global_seed.st_shndx) ==
          (GLOBAL_SIZE,0x12,0,actual.index),"Wrong linked global seed definition")
    global_code = symbol_bytes(image,global_seed)
    check(len(global_code) == GLOBAL_SIZE and digest(global_code) == GLOBAL_LINKED_SHA,
          "Independently pinned linked global seed bytes differ")
    prove_seed_definitions(image)
    seed_map = validate_seed_map(map_raw)
    mapping_count = prove_seed_mappings(image,global_object,import_object)
    ordered = manifest["plt_imports"]
    check(len(ordered) == 303 and len({row["name"] for row in ordered}) ==
          len({row["address"] for row in ordered}) == 303,"Ambiguous pinned retail import identities")
    calls = validate_import_seed(image,import_object,ordered)
    prove_seed_tail(image)
    return {"metadata":{key:section_record[key] for key in fields},"seed_map":seed_map,
            "linked_global_sha256":GLOBAL_LINKED_SHA,"original_seed_objects":[digest(global_object.data),digest(import_object.data)],
            "seed_mapping_count":mapping_count,"linked_imports":calls,"post_veneer_zero_bytes":SEED_END-STUB_END}
