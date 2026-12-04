"""Closed verification for the two Miami MenuManager constructor extents."""
from collections import defaultdict
from dataclasses import asdict
import json
from pathlib import Path
import re
import struct
from tempfile import TemporaryDirectory

from .elf import ElfFile, ET_DYN, ET_REL
from .project import ROOT, digest, relocations
from .thumb_calls import retail_bindings

MODE = "miami_menu_manager_ctor_v1"
PROFILE = "miami-menu-manager-ctor-v1"
CONTEXT_PATH = "config/android-arm-menu-manager-ctor-context.json"
CONTEXT_RECORD_SHA = "5af9f0e36da57f7cb017841ff8c8bf72928ab326f75a80adfa6e062ca44843dc"
OBJECT = "menu-manager-constructors.o"
TARGETS = {
    "_ZN11MenuManagerC1Ev": (0x355dc5, ".menu_ctor1", "1b685031c7e1596ddc1a5a528989c4c53904b7d571ae49fdb69340a99a974d48"),
    "_ZN11MenuManagerC2Ev": (0x355fc1, ".menu_ctor2", "02a8974bbc94ad580f128518b295dc83a837a6c40cf75ae374a7f11a97ae2f0d"),
}
RETAIL = "ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21"
OBJECT_SHA = "6f2ae83f42a6e453281587c6b00a31a1bc0e63b922a5761e6c9ca3cef68c2145"
BASE_CONTEXT_SHA = "baab7b462d46aa05c8fc2a81a9ea1c1a290045db199c8d177d6d806ac5672a80"
VTABLE = "_ZTV11MenuManager"
VTABLE_RAW = bytes.fromhex("00000000000000007d693500d9693500")
CALLS = (0xd6, 0xe4, 0xf2, 0xfe)
ROLES = {off: (10, "memset", bytes.fromhex("fff7feff")) for off in CALLS}
ROLES.update({
    0x108: (25, "_GLOBAL_OFFSET_TABLE_", struct.pack("<I", 252)),
    0x10c: (26, VTABLE, bytes(4)),
})
OTHER_SECTIONS = {
    ".dynamic": (6, 3, 0x673aa0), ".seeds": (1, 6, 0xb00000),
    ".hash": (5, 2, 0xc00000), ".dynsym": (11, 2, None),
    ".dynstr": (3, 2, None), ".rel.dyn": (9, 2, None), ".rel.plt": (9, 2, None),
}
KNOWN_SECTIONS = {".got": (1, 3, 0x673b88, 14000), ".plt": (1, 6, 0x27e3c8, 3656)}

def need(check, message):
    if not check:
        raise ValueError(message)


def read_elf(path):
    return ElfFile.parse(path.as_posix(), path.read_bytes())


def section(elf, name):
    matches = [s for s in elf.sections if s.name == name]
    need(len(matches) == 1, f"Expected one section: {name}")
    return matches[0]


def bytes_of(elf, sec):
    need(not sec.is_nobits and 0 <= sec.sh_offset <= sec.sh_offset + sec.sh_size <= len(elf.data),
         f"Invalid file bounds: {sec.name}")
    return elf.data[sec.sh_offset:sec.sh_offset + sec.sh_size]


def tables(elf):
    out = defaultdict(list)
    for sym in elf.symbols:
        out[sym.table].append(sym)
    return out


def symbol(elf, name, table=".symtab", undefined=False):
    matches = [s for s in elf.symbols if s.table == table and s.name == name
               and s.is_undefined == undefined]
    need(len(matches) == 1, f"Nonunique symbol {table}:{name}")
    return matches[0]


def metadata(sym):
    return {"name": sym.name, "address": hex(sym.st_value), "size": sym.st_size,
            "binding": sym.st_bind, "type": sym.st_type, "visibility": sym.st_other,
            "undefined": sym.is_undefined}


def contains(rel, start, size):
    return rel.location < start + size and start < rel.location + rel.overlap_width


def u32(data, off=0):
    return struct.unpack_from("<I", data, off)[0]


def code_span(elf, sym):
    need(sym.st_info == 0x12 and sym.st_size == 280 and sym.st_other == 0 and sym.is_thumb
         and 0 < sym.st_shndx < len(elf.sections), f"{sym.name}: invalid code symbol")
    sec = elf.sections[sym.st_shndx]
    off = (sym.st_value & ~1) - sec.sh_addr
    need(sec.is_alloc and sec.is_exec and 0 <= off and off + sym.st_size <= sec.sh_size,
         f"{sym.name}: symbol not inside executable storage")
    mapping = sorted((x.st_value - off - sec.sh_addr, x.name.split(".")[0])
                     for x in elf.symbols if x.table == ".symtab" and x.st_shndx == sec.index
                     and off + sec.sh_addr <= x.st_value < off + sec.sh_addr + 280
                     and re.fullmatch(r"\$[adt](?:\..*)?", x.name))
    need(mapping == [(0, "$t"), (264, "$d")], f"{sym.name}: Thumb/literal mapping differs")
    return sec, bytes_of(elf, sec)[off:off + 280]


def code_reference(retail):
    need((retail.e_type, retail.e_machine, retail.e_flags) == (ET_DYN, 40, 0x05000002)
         and digest(retail.data) == RETAIL, "Retail image pin differs")
    rels = list(relocations(retail))
    output = {}
    for name, (address, _, expected) in TARGETS.items():
        native = symbol(retail, name)
        _, body = code_span(retail, native)
        need(native.st_value == address and digest(body) == expected
             and not any(contains(r, address & ~1, 280) for r in rels), "Retail constructor differs")
        output[name] = body
    vt = symbol(retail, VTABLE)
    need(metadata(vt) == {"name": VTABLE, "address": "0x650290", "size": 16, "binding": 1,
                         "type": 1, "visibility": 0, "undefined": False}
         and retail.sections[vt.st_shndx].name == ".data.rel.ro"
         and retail.read_at(vt.st_value, vt.st_size) == VTABLE_RAW,
         "Original complete vtable differs")
    vrel = [r for r in rels if contains(r, vt.st_value, 16)]
    need([(r.location, r.type_id, r.symbol_index, r.section, r.addend, r.overlap_width) for r in vrel]
         == [(0x650298, 23, 0, ".rel.dyn", None, 4), (0x65029c, 23, 0, ".rel.dyn", None, 4)],
         "Original vtable relocation roles differ")
    for index, dtor in enumerate(("_ZN11MenuManagerD1Ev", "_ZN11MenuManagerD0Ev")):
        destructor = symbol(retail, dtor)
        need(destructor.is_func and destructor.is_thumb
             and destructor.st_value == u32(VTABLE_RAW, 8 + index * 4), "Vtable destructor identity differs")
    return output


def validate_original_roles(section_name, body, sites, static):
    need(sorted(r.location for r in sites) == sorted(ROLES), "Compiler relocation offsets differ")
    masked = set()
    for r in sites:
        at = r.location
        ext = static[r.symbol_index]
        need((r.type_id, ext.name, body[at:at + 4]) == ROLES[at]
             and (r.section, r.symbol_table, r.addend, r.overlap_width) == (".rel" + section_name, ".symtab", None, 4)
             and (ext.st_value, ext.st_size, ext.st_info, ext.st_other, ext.st_shndx) == (0, 0, 0x10, 0, 0),
             "Compiler relocation identity or addend differs")
        masked.update(range(at, at + 4))
    return masked


def validate_object(obj, reference=None):
    need((obj.e_type, obj.e_machine, obj.e_flags) == (ET_REL, 40, 0x05000000)
         and digest(obj.data) == OBJECT_SHA, "Original compiler object differs")
    all_rels = list(relocations(obj))
    static = tables(obj)[".symtab"]
    need({s.name for s in static if s.st_bind > 0 and not s.is_undefined} == set(TARGETS)
         and sum(s.st_bind > 0 and not s.is_undefined for s in static) == 2,
         "Compiler public definitions differ")
    selected = set()
    for name in TARGETS:
        sym = symbol(obj, name)
        sec, body = code_span(obj, sym)
        need(sym.st_value == 1 and sec.name == ".text." + name and sec.sh_size == 280
             and sec.sh_addr == 0 and sec.sh_addralign == 4, "Compiler section extent differs")
        selected.add(sec.index)
        sites = [r for r in all_rels if r.target_section == sec.index]
        masked = validate_original_roles(sec.name, body, sites, static)
        if reference is not None:
            need(all(x == y or i in masked for i, (x, y) in enumerate(zip(body, reference[name]))),
                 "Original compiler object differs outside relocation sites")
    need(len(all_rels) == 12 and len(selected) == 2
         and {s.index for s in obj.sections if s.is_alloc and s.sh_size} == selected,
         "Compiler object adds context payload")


def plt_slot(entry, raw):
    a, b, c = struct.unpack("<III", raw)
    need((a & 0xfffff000, b & 0xfffff000, c & 0xfffff000)
         == (0xe28fc000, 0xe28cc000, 0xe5bcf000), "Unsupported ARM PLT entry")
    def immediate(word):
        value, rotation = word & 255, ((word >> 8) & 15) * 2
        return ((value >> rotation) | (value << (32 - rotation))) & 0xffffffff
    return entry + 8 + immediate(a) + immediate(b) + (c & 4095)


def normalized_got(elf, got):
    data = bytes_of(elf, got)
    index = tables(elf)[".dynsym"]
    rows, original = [], []
    is_retail = digest(elf.data) == RETAIL
    for r in relocations(elf):
        inside = contains(r, got.sh_addr, got.sh_size)
        need(inside or is_retail,
             "Linked dynamic relocation outside the closed GOT")
        if not inside:
            continue
        off = r.location - got.sh_addr
        need(12 <= off <= len(data) - 4 and off % 4 == 0 and r.addend is None
             and r.overlap_width == 4 and r.symbol_table == ".dynsym" and r.type_id in (21, 22, 23),
             "GOT relocation framing differs")
        s = index[r.symbol_index]
        if r.type_id == 23:
            need(r.symbol_index == 0 and r.section == ".rel.dyn" and not s.name and not s.st_info
                 and not s.st_value and not s.st_other and not s.st_size and s.is_undefined,
                 "GOT RELATIVE does not name undefined symbol zero")
        else:
            need(s.is_undefined and not s.st_value and not s.st_other and not s.st_size
                 and s.st_bind == 1 and s.name and s.st_type == (2 if r.type_id == 22 else 1)
                 and r.section == (".rel.plt" if r.type_id == 22 else ".rel.dyn"),
                 "Named GOT import relocation malformed")
        need((off < 1224) == (r.type_id == 22), "GOT relocation role out of sequence")
        original.append((r.section, off, s.name))
        rows.append({"offset": off, "type": r.type_id, "width": r.overlap_width, "addend": r.addend,
                     "section": r.section, "symbol_table": r.symbol_table, "symbol": s.name,
                     "symbol_value": hex(s.st_value), "symbol_size": s.st_size, "symbol_binding": s.st_bind,
                     "symbol_type": s.st_type, "symbol_visibility": s.st_other,
                     "symbol_undefined": s.is_undefined, "raw_value": hex(u32(data, off))})
    rows.sort(key=lambda r: r["offset"])
    need([r["offset"] for r in rows] == list(range(12, 14000, 4)), "Full GOT relocation coverage differs")
    return rows, original


def validate_context(elf, context, *, retail):
    expected_dso_order = [r["name"] for r in context["dsos"]]
    need(elf.needed_libraries() == expected_dso_order, "Dynamic DSO identities or order differ")
    got, plt = section(elf, ".got"), section(elf, ".plt")
    for sec in (got, plt):
        need((sec.sh_type, sec.sh_flags, sec.sh_addr, sec.sh_size) == KNOWN_SECTIONS[sec.name]
             and sec.sh_addralign == 4 and sec.sh_entsize == 4
             and digest(bytes_of(elf, sec)) == context[sec.name[1:]]["sha256"], f"Complete {sec.name} differs")
    gd, pd = bytes_of(elf, got), bytes_of(elf, plt)
    need(struct.unpack_from("<III", gd) == (0x673aa0, 0, 0), "GOT header differs")
    rows, order = normalized_got(elf, got)
    need(rows == context["got"]["relocations"], "Canonical complete GOT relocation ordering differs")
    by_offset = {r["offset"]: r for r in rows}
    dynamic = tables(elf)[".dynsym"]
    imports = {s.name: metadata(s) for s in dynamic if s.name and s.is_undefined}
    expected_imports = {r["name"]: r for r in context["imports"]}
    need(len(expected_imports) == 310
         and len(imports) == sum(bool(s.name and s.is_undefined) for s in dynamic),
         "Dynamic import multiplicity differs")
    if retail:
        # The retail image also imports two unwind personalities outside the GOT.
        for name in ("__aeabi_unwind_cpp_pr0", "__aeabi_unwind_cpp_pr1"):
            need(imports.pop(name, None) == {"name": name, "address": "0x0", "size": 0,
                 "binding": 1, "type": 2, "visibility": 0, "undefined": True},
                 f"Unexpected retail-only unwind identity: {name}")
    need(imports == expected_imports, "Complete GOT/PLT dynamic import metadata differs")
    plt_order, import_order = [], []
    for i in range(303):
        position = 20 + 12 * i
        off = 12 + 4 * i
        raw = pd[position:position + 12]
        address = plt.sh_addr + position
        slot = plt_slot(address, raw)
        row = by_offset[off]
        need(slot == got.sh_addr + off and row["type"] == 22 and int(row["raw_value"], 16) == plt.sh_addr,
             "PLT resolver, framing, or corresponding GOT role differs")
        plt_order.append({"name": row["symbol"], "address": hex(address), "size": 12,
                          "sha256": digest(raw), "got_address": hex(slot)})
        import_order.append(imports[row["symbol"]])
    need(plt_order == context["plt_imports"]
         and [(off, name) for label, off, name in order if label == ".rel.plt"]
         == [(item["offset"], item["symbol"]) for item in rows if item["type"] == 22],
         "Physical PLT entry and relocation ordering differs")
    static = defaultdict(list)
    for s in tables(elf)[".symtab"]:
        if s.st_bind and not s.is_undefined:
            static[s.name].append(s)
    globals_ = context["global_references"]
    need(len(globals_) == 3194 and [r["offset"] for r in globals_] == list(range(1224, 14000, 4)),
         "Complete named global slot order differs")
    for item in globals_:
        offset, name = item["offset"], item["name"]
        role = by_offset[offset]
        need(item["slot"] == hex(got.sh_addr + offset)
             and item["value"] == role["raw_value"] and item["relocation_type"] == role["type"],
             f"GOT global slot differs: {name}")
        if role["type"] == 21:
            need(item["symbol"] == imports[name] and role["symbol"] == name and item["value"] == "0x0",
                 f"GOT global import differs: {name}")
            import_order.append(imports[name])
        else:
            defs = static[name]
            need(len(defs) == 1 and metadata(defs[0]) == item["symbol"] and role["type"] == 23
                 and defs[0].st_value == int(item["value"], 16)
                 and (retail or defs[0].st_shndx == 0xfff1), f"GOT global definition differs: {name}")
    need(import_order == context["imports"], "Ordered import inventory differs")
    return {"got_sha256": digest(gd), "plt_sha256": digest(pd), "got_relocations": len(rows),
            "plt_imports": len(plt_order), "named_globals": len(globals_), "dynamic_imports": len(imports),
            "actual_dynamic_relocation_order_sha256": digest(json.dumps(order, separators=(",", ":")).encode()),
            "actual_dynsym_import_order_sha256": digest(json.dumps(list(imports), separators=(",", ":")).encode())}


def validate_map(data, dsos):
    text = data.decode("utf-8")
    marker = "Linker script and memory map"
    need("\0" not in text and text.count(marker) == 1, "Ambiguous linker-map marker")
    lines = text.splitlines()
    loads = [line[5:].strip().replace("\\", "/") for line in lines if line.startswith("LOAD ")]
    expected_loads = ["early-context.o", *(p.as_posix() for p in dsos),
                      "global-seed.o", "import-seed.o", OBJECT, "late-context.o"]
    need(loads == expected_loads, "Map LOAD sequence differs from the sealed input order")
    expected = list(TARGETS.items())
    reports = {}
    hexa = r"0x[0-9a-fA-F]+"
    for ix, (name, (thumb, output, _)) in enumerate(expected):
        input_ = ".text." + name
        following = expected[ix + 1][1][1] if ix + 1 < len(expected) else ".dynamic"
        selector = f"{OBJECT}({input_})"
        out = [i for i, line in enumerate(lines) if re.match(re.escape(output) + r"(?:\s|$)", line)]
        need(len(out) == 1 and sum(line.strip() == selector for line in lines) == 1,
             "Output and original input selector must be unique")
        first = out[0]
        end = next((i for i in range(first + 1, len(lines)) if lines[i] and not lines[i][0].isspace()), None)
        need(end is not None and re.match(re.escape(following) + r"(?:\s|$)", lines[end]),
             "Unrecognized selected map transition")
        block = "\n".join(lines[first:end]).strip()
        pattern = (re.escape(output) + rf"\s+({hexa})\s+({hexa})\s+" + re.escape(selector)
                   + r"\s+" + re.escape(input_) + rf"\s+({hexa})\s+({hexa})\s+" + re.escape(OBJECT)
                   + rf"\s+({hexa})\s+" + re.escape("MenuManager::MenuManager()"))
        match = re.fullmatch(pattern, block)
        need(match is not None and tuple(int(x, 16) for x in match.groups())
             == (thumb & ~1, 280, thumb & ~1, 280, thumb & ~1),
             f"{name}: unexplained contributor, fill, gap, size, or address")
        need(sum(bool(re.match(re.escape(input_) + r"(?:\s|$)", line.lstrip()))
                 for line in lines) == 1, "Selected source section contributes elsewhere")
        reports[name] = {"output": output, "address": hex(thumb & ~1), "size": 280,
                         "input_object": OBJECT, "input_section": input_}
    return {"sha256": digest(data), "contributions": reports}


def verify_consumers(elf, body, thumb):
    base = thumb & ~1
    call_records = []
    got = section(elf, ".got")
    plt = section(elf, ".plt")
    rels = list(relocations(elf))
    memset_plt = 0x27e958
    for at in CALLS:
        a, b = struct.unpack_from("<HH", body, at)
        need(a & 0xf800 == 0xf000 and b & 0xf801 == 0xe800, "Expected direct Thumb BLX encoding")
        offset = ((a & 0x7ff) << 12) | ((b & 0x7ff) << 1)
        if offset & 0x400000:
            offset -= 0x800000
        target = ((base + at + 4) & ~3) + offset
        need(target == memset_plt, "BLX missed the canonical real ARM PLT entry")
        call_records.append({"call_site": hex(base + at), "is_arm_blx": True,
                             "plt_target": hex(target)})
    entry = bytes_of(elf, plt)[memset_plt - plt.sh_addr:memset_plt - plt.sh_addr + 12]
    slot = plt_slot(memset_plt, entry)
    sites = [r for r in rels if contains(r, slot, 4)]
    need(slot == 0x673d68 and len(sites) == 1 and sites[0].location == slot
         and sites[0].type_id == 22 and sites[0].section == ".rel.plt"
         and tables(elf)[".dynsym"][sites[0].symbol_index].name == "memset",
         "The verified ARM PLT entry lacks its actual memset jump slot")
    # The four instruction encodings prove both literal loads, ADD-PC and ADR-independent GOT load.
    need(body[2:6] == bytes.fromhex("414b414a") and body[8:12] == bytes.fromhex("7b449a58")
         and body[16:20] == bytes.fromhex("08320260") and body[262:264] == bytes.fromhex("c046"),
         "GOT load, vptr address-point store, or alignment changed")
    pc = base + 12
    gotpc, gotrel = u32(body, 264), u32(body, 268)
    vtable_slot = got.sh_addr + gotrel
    vr = [r for r in rels if contains(r, vtable_slot, 4)]
    vtable = symbol(elf, VTABLE)
    need(pc + gotpc == got.sh_addr == 0x673b88 and gotrel == 0x2a20
         and vtable_slot == 0x6765a8 and len(vr) == 1 and vr[0].location == vtable_slot
         and vr[0].type_id == 23 and vr[0].section == ".rel.dyn"
         and (vtable.st_value, vtable.st_size, vtable.st_info, vtable.st_other, vtable.st_shndx)
         == (0x650290, 16, 0x11, 0, 0xfff1)
         and u32(bytes_of(elf, got), gotrel) == vtable.st_value,
         "Real vtable GOT slot or unallocated table identity differs")
    return {"calls": call_records, "memset_slot": hex(slot), "gotpc_word": hex(gotpc),
            "gotbrel_word": hex(gotrel), "vtable_slot": hex(vtable_slot),
            "vtable_address_point": hex(vtable.st_value + 8)}


def validate_load_segments(elf, allocations):
    off = u32(elf.data, 28)
    width, count = struct.unpack_from("<HH", elf.data, 42)
    need(width == 32 and 0 < count and 0 <= off <= off + width * count <= len(elf.data),
         "Malformed linked program headers")
    loads = []
    program_headers = []
    for i in range(count):
        kind, file_at, va, pa, stored, memory, flags, align = struct.unpack_from(
            "<8I", elf.data, off + i * width)
        program_headers.append([kind, file_at, va, pa, stored, memory, flags, align])
        if kind != 1:
            continue
        need(0 <= file_at <= file_at + stored <= len(elf.data) and stored <= memory
             and (align in (0, 1) or (align & (align - 1) == 0 and va % align == file_at % align)),
             "Malformed PT_LOAD bounds or congruence")
        need(not (va < 0x6502a0 and 0x650290 < va + memory),
             "PT_LOAD memory overlaps the external vtable")
        loads.append({"index": i, "file_offset": file_at, "address": va, "stored": stored,
                      "memory": memory, "flags": flags, "alignment": align})
    for sec in allocations:
        matching = [r for r in loads if r["address"] <= sec.sh_addr
                    and sec.sh_addr + sec.sh_size <= r["address"] + r["stored"]
                    and sec.sh_addr - r["address"] == sec.sh_offset - r["file_offset"]
                    and r["flags"] & 4
                    and (not sec.is_exec or r["flags"] & 1)
                    and (not (sec.sh_flags & 1) or r["flags"] & 2)]
        need(len(matching) == 1, f"Missing exact file-backed PT_LOAD: {sec.name}")
    dynamic = section(elf, ".dynamic")
    dynamic_headers = [r for r in program_headers if r[0] == 2]
    need(dynamic_headers == [[2, dynamic.sh_offset, dynamic.sh_addr, dynamic.sh_addr,
                              dynamic.sh_size, dynamic.sh_size, 6, dynamic.sh_addralign]],
         "PT_DYNAMIC is not congruent with .dynamic")
    return program_headers


def validate_linked(elf, record, context, map_data, dsos, *, retail=None, reference=None):
    need((elf.e_type, elf.e_machine, elf.e_flags) == (ET_DYN, 40, 0x05000002),
         "Normal output is not ARM EABI5 ET_DYN")
    checked_context = validate_context(elf, context, retail=False)
    required = set(OTHER_SECTIONS) | set(KNOWN_SECTIONS) | {v[1] for v in TARGETS.values()}
    alloc = [s for s in elf.sections if s.is_alloc and s.sh_size]
    need(len(alloc) == len(required) and {s.name for s in alloc} == required,
         "Unexpected linked allocated payload")
    measurements = {}
    for i, sec in enumerate(alloc):
        if sec.name in OTHER_SECTIONS:
            kind, flags, at = OTHER_SECTIONS[sec.name]
            need((sec.sh_type, sec.sh_flags) == (kind, flags) and (at is None or sec.sh_addr == at),
                 f"Linked allocation metadata differs: {sec.name}")
        for other in alloc[i + 1:]:
            need(not (sec.sh_addr < other.sh_addr + other.sh_size
                      and other.sh_addr < sec.sh_addr + sec.sh_size), "Linked allocations overlap")
        measurements[sec.name] = {**asdict(sec), "sha256": digest(bytes_of(elf, sec))}
    need(measurements == record["linked_allocations"], "Measured linked allocations differ")
    need(checked_context["actual_dynamic_relocation_order_sha256"] == record["relocation_order"]
         and checked_context["actual_dynsym_import_order_sha256"] == record["import_order"],
         "Physical linked relocation or import order differs")
    program_headers = validate_load_segments(elf, alloc)
    need(program_headers == record["program_headers"], "Measured program header framing differs")
    need(not any(s.is_alloc and s.sh_size and s.sh_addr < 0x6502a0
                 and 0x650290 < s.sh_addr + s.sh_size for s in elf.sections),
         "Synthetic link carries vtable payload")
    got = symbol(elf, "_GLOBAL_OFFSET_TABLE_")
    need((got.st_value, got.st_shndx, got.st_bind, got.st_type, got.st_size, got.st_other)
         == (0x673b88, 0xfff1, 0, 1, 0, 2), "Linked GOT origin symbol differs")
    rels = list(relocations(elf))
    output = {}
    for name, (thumb, out, expected) in TARGETS.items():
        s = symbol(elf, name)
        dynamic = symbol(elf, name, ".dynsym")
        sec, body = code_span(elf, s)
        need(s.st_value == thumb and metadata(dynamic) == metadata(s) and dynamic.st_shndx == sec.index
             and sec.name == out and sec.sh_addr == thumb & ~1
             and (sec.sh_type, sec.sh_flags, sec.sh_size, sec.sh_addralign) == (1, 6, 280, 4)
             and (reference is None or body == reference[name]) and digest(body) == expected
             and not any(contains(r, thumb & ~1, 280) for r in rels), "Complete constructor linked proof failed")
        output[name] = {"thumb": hex(thumb), "size": 280, "sha256": expected,
                        "consumers": verify_consumers(elf, body, thumb)}
    need(retail is None or digest(retail.data) == RETAIL, "Retail source changed during validation")
    return {"linked_sha256": digest(elf.data), "selected": output, "complete_context": checked_context,
            "map": validate_map(map_data, dsos), "linked_allocations": measurements,
            "program_headers": program_headers,
            "verified_original_bytes": 560, "credit": 0}


LINKER_SCRIPT = "SECTIONS {\n .plt 0x27e3c8 : { *(.plt) }\n .menu_ctor1 0x355dc4 : { menu-manager-constructors.o(.text._ZN11MenuManagerC1Ev) }\n .menu_ctor2 0x355fc0 : { menu-manager-constructors.o(.text._ZN11MenuManagerC2Ev) }\n .dynamic 0x673aa0 : { *(.dynamic) }\n .got 0x673b88 : { *(.got.plt) *(.got) }\n .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }\n .hash 0xc00000 : { *(.hash) }\n .dynsym : { *(.dynsym) }\n .dynstr : { *(.dynstr) }\n .rel.dyn : { *(.rel.dyn) }\n .rel.plt : { *(.rel.plt) }\n}\n"


def typed_equal(left, right):
    return json.dumps(left, sort_keys=True) == json.dumps(right, sort_keys=True)


def read_context(spec, root=ROOT):
    raw = (root / CONTEXT_PATH).read_bytes()
    need(digest(raw) == CONTEXT_RECORD_SHA, "MenuManager context record bytes changed")
    record = json.loads(raw)
    need(record["schema_version"] == 1 and record["profile"] == PROFILE
         and record["retail_sha256"] == RETAIL
         and record["base_context"] == {"path": "config/android-arm-got-context.json",
                                         "sha256": BASE_CONTEXT_SHA}
         and typed_equal(record["credit"], {"code_bytes": 0, "data_bytes": 0, "complete_units": 0}),
         "MenuManager profile identity differs")
    expected_symbols = {name: {"kind": "code", "address": hex(thumb)}
                        for name, (thumb, _, _) in TARGETS.items()}
    expected = {"verification_mode": MODE, "context": CONTEXT_PATH, "context_sha256": CONTEXT_RECORD_SHA,
                "source": record["source"]["path"], "flags": record["flags"], "symbols": expected_symbols,
                "external_functions": record["external_functions"], "external_globals": record["external_globals"]}
    need(typed_equal(spec, expected), "MenuManager config differs from the closed profile")
    need(digest((root / record["source"]["path"]).read_bytes()) == record["source"]["sha256"],
         "MenuManager source bytes differ from the reviewed profile")
    return record


def validate_unit_record(spec, evidence):
    record = read_context(spec)
    selected_hashes = {want for _, _, want in TARGETS.values()}
    expected = {"origin": "game", "section": ".text", "size": 280, "sha256": evidence.get("sha256"),
                "verification": "got_linked_code", "context_profile": PROFILE,
                "context_sha256": CONTEXT_RECORD_SHA, "external_functions": record["external_functions"],
                "external_globals": record["external_globals"]}
    need(expected["sha256"] in selected_hashes and typed_equal(evidence, expected),
         "MenuManager unit evidence differs from the closed profile")


def base_context(record, root=ROOT):
    base = root / record["base_context"]["path"]
    raw = base.read_bytes()
    need(digest(raw) == BASE_CONTEXT_SHA, "Base retail context record changed")
    return json.loads(raw)


def verify_live(retail, spec, record, context):
    from .retail_got import normalize_relocations
    reference = code_reference(retail)
    validate_context(retail, context, retail=True)
    need(retail_bindings(retail, spec) == record["external_functions"], "Retail memset binding differs")
    descriptor = record["external_globals"][VTABLE]
    native = symbol(retail, VTABLE)
    need(digest(retail.read_at(native.st_value, native.st_size)) == descriptor["sha256"]
         and normalize_relocations(retail, native.st_value, native.st_size) == descriptor["relocations"],
         "Retail vtable descriptor or effective relocation extent differs")
    return reference


def render_context(record, context, retail=None):
    from .retail_got import _render_sources
    rows = [r for r in context["context_symbols"] if r[0] not in TARGETS]
    need(len(rows) + 2 == len(context["context_symbols"]), "MenuManager selected-definition replacement differs")
    restored = record["restore_animobject_rows"]
    need([r["row"][0] for r in restored] == list(reversed(context["selected_objects"][0]["definitions"])),
         "Restored AnimObject constructor identities differ")
    for item in restored:
        rows.insert(item["index"], item["row"])
    need(len(rows) == 26628 and all(sum(r[0] == item["row"][0] for r in rows) == 1 for item in restored),
         "MenuManager context declarations have duplicate restored definitions")
    if retail is not None:
        static = tables(retail)[".symtab"]
        defined = [list(metadata(s).values()) for s in reversed(static)
                   if s.st_bind and not s.is_undefined
                   and s.name not in TARGETS and s.name != "_GLOBAL_OFFSET_TABLE_"]
        imports = [list(metadata(symbol(retail, row["name"], undefined=True)).values())
                   for row in sorted(context["imports"], key=lambda r: (r["type"], r["name"]))]
        need(rows == defined + imports, "Live retail does not reproduce recorded declaration order")
    configured = {**context, "context_symbols": rows}
    rendered = _render_sources(configured)
    output = {name: text.encode("ascii") for name, text in rendered.values()}
    output["context.ld"] = LINKER_SCRIPT.encode("ascii")
    for name, contents in output.items():
        measure_bytes(contents, record["generated"][name])
    got_names = {x["name"] for x in context["global_references"]}
    return output, {
        "early-context.o": [r for r in rows if r[0] not in got_names],
        "late-context.o": [r for r in rows if r[0] in got_names],
    }


def measure_bytes(data, expected):
    need(len(data) == expected["size"] and digest(data) == expected["sha256"],
         "Generated bytes differ from fixed MenuManager evidence")


def validate_dsos(dsos, context):
    images = [read_elf(path) for path in dsos]
    observed = [{"name": elf.soname(), "sha256": digest(elf.data), "size": len(elf.data)}
                for elf in images]
    need(observed == context["dsos"]
         and all(e.e_type == ET_DYN and e.e_machine == 40 and e.e_flags >> 24 in (4, 5) for e in images),
         "MenuManager dependency order or ELF identity differs")
    providers = [e.soname() for e in images if any(s.table == ".dynsym" and s.name == "memset"
                 and not s.is_undefined and s.is_func and s.st_bind == 1 for s in e.symbols)]
    need(providers == ["libc.so"], "Pinned DSO set does not supply the genuine memset definition")


def build_link(obj, output, placements, spec, *, tool, retail=None):
    """Normal assembler/linker replay for this mode only."""
    from .character_onspawn_context import measure_seed_objects
    from .got_build import _binary, _dsos, _metadata_object
    from .retail_got import HARNESS_FLAGS

    record = read_context(spec)
    context = base_context(record)
    need(obj.name == OBJECT and placements == {".text." + name: thumb & ~1
         for name, (thumb, _, _) in TARGETS.items()}, "Closed MenuManager object name or placement differs")
    reference = verify_live(retail, spec, record, context) if retail is not None else None
    original = read_elf(obj)
    validate_object(original, reference)
    generated, metadata_rows = render_context(record, context, retail)
    binaries = {name: _binary(name) for name in ("gcc", "as", "ld")}
    dsos = _dsos(binaries["gcc"])
    validate_dsos(dsos, context)
    fixed = [obj, ROOT / CONTEXT_PATH, ROOT / record["source"]["path"],
             ROOT / record["base_context"]["path"], *binaries.values(), *dsos]
    hashes = {path: digest(path.read_bytes()) for path in fixed}
    need(hashes[obj] == digest(original.data) and hashes[ROOT / CONTEXT_PATH] == CONTEXT_RECORD_SHA
         and hashes[ROOT / record["source"]["path"]] == record["source"]["sha256"]
         and hashes[ROOT / record["base_context"]["path"]] == BASE_CONTEXT_SHA
         and [hashes[path] for path in dsos] == [row["sha256"] for row in context["dsos"]],
         "Prelink snapshot does not own the parsed source, object, context, and DSOs")

    output.parent.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(prefix="menu-manager-ctors-", dir=output.parent) as workdir:
        work = Path(workdir).resolve()
        commands = []

        def unchanged():
            for path, expected in hashes.items():
                need(digest(path.read_bytes()) == expected, f"MenuManager input changed: {path.name}")

        def run(name, *args):
            unchanged()
            need(_binary(name) == binaries[name], f"Resolved tool changed: {name}")
            argv = [binaries[name].as_posix(), *(str(arg) for arg in args)]
            tool(name, *args, cwd=work)
            commands.append({"argv": argv, "cwd": work.as_posix()})
            unchanged()

        selected = work / OBJECT
        selected.write_bytes(original.data)
        hashes[selected] = digest(original.data)
        for name, data in generated.items():
            (work / name).write_bytes(data)
            hashes[work / name] = digest(data)

        for stem in ("global-seed", "import-seed"):
            run("gcc", *HARNESS_FLAGS, "-c", stem + ".cpp", "-o", stem + ".o")
            path = work / (stem + ".o")
            measure_bytes(path.read_bytes(), record["generated"][path.name])
            hashes[path] = record["generated"][path.name]["sha256"]
        seeds = measure_seed_objects(work / "global-seed.o", work / "import-seed.o")
        need(seeds == record["seed_measurements"], "Complete seed relocation roles differ")
        for stem in ("early-context", "late-context"):
            run("as", "-march=armv5te", "-meabi=5", "-o", stem + ".o", stem + ".s")
            path = work / (stem + ".o")
            measure_bytes(path.read_bytes(), record["generated"][path.name])
            hashes[path] = record["generated"][path.name]["sha256"]
            _metadata_object(path, metadata_rows[path.name])
            need(not list(relocations(read_elf(path))), "MenuManager metadata is relocatable rather than absolute")

        linked_name = "menu-manager-constructors.elf"
        map_name = "context.map"
        link_args = ("-shared", "-Bsymbolic", "-L", dsos[0].parent, "-rpath-link", dsos[0].parent,
                     "-T", "context.ld", "-Map", map_name, "-o", linked_name, "early-context.o",
                     *dsos, "global-seed.o", "import-seed.o", OBJECT, "late-context.o")
        run("ld", *link_args)
        linked = read_elf(work / linked_name)
        link_map = (work / map_name).read_bytes()
        proof = validate_linked(linked, record, context, link_map, dsos, retail=retail, reference=reference)
        hashes[work / linked_name] = proof["linked_sha256"]
        hashes[work / map_name] = digest(link_map)
        unchanged()

        # Publish only validated results. The map and sidecar are local diagnostics.
        proof["seeds"] = seeds
        proof["commands"] = commands
        proof["input_sha256"] = {path.as_posix(): value for path, value in hashes.items()
                                 if path != work / linked_name}
        output.with_suffix(".map").write_bytes(link_map)
        output.with_suffix(".context.json").write_text(json.dumps(proof, indent=2) + "\n", encoding="utf-8")
        (work / linked_name).replace(output)
        need(digest(output.read_bytes()) == proof["linked_sha256"], "Published MenuManager link changed")
        return read_elf(output)
