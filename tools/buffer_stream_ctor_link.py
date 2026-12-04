"""Pure independent checks for this single research link and its objdiff views."""

from collections import Counter
import re
import struct

from . import got_context, retail_got
from .elf import EM_ARM, ET_DYN, ET_REL, SHN_ABS
from .project import assert_relocation_free, digest, relocations, select, symbol_bytes

CHOSEN_SECTIONS = (".buffer_ctor1", ".buffer_ctor2")
OBJECT_ARG = "../buffer-stream-constructors.o"
VTABLE = "_ZTV12BufferStream"
VTABLE_INPUT = ".data.rel.ro.buffer_stream_vtable"
VTABLE_SECTION = ".data.rel.ro"
ZERO = {"code_bytes": 0, "data_bytes": 0, "complete_units": 0}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def thumb_bl(raw, offset):
    first, second = struct.unpack_from("<HH", raw, offset)
    require(first & 0xf800 == 0xf000 and second & 0xf800 == 0xf800, "Expected classic Thumb BL")
    immediate = ((first & 0x7ff) << 12) | ((second & 0x7ff) << 1)
    return immediate - (1 << 23) if immediate & (1 << 22) else immediate


def literal_at(raw, consumer):
    encoded, = struct.unpack_from("<H", raw, consumer)
    require(encoded & 0xf800 == 0x4800, "Expected Thumb LDR literal")
    return ((consumer + 4) & ~3) + (encoded & 255) * 4

HEX = r"0x[\da-fA-F]+"
TABLE_ADDRESS = 0x651550
TABLE_SIZE = 44


def shape(symbol):
    return (symbol.name, hex(symbol.st_value), symbol.st_size, symbol.st_bind,
            symbol.st_type, symbol.st_other, symbol.is_undefined)


def generated_metadata(elf, context, late):
    require((elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000),
            "Metadata object is not ARM EABI5")
    got_names = {item["name"] for item in context["global_references"]}
    expected = [row for row in context["context_symbols"] if (row[0] in got_names) == late]
    if late:
        expected = [row for row in expected if row[0] != VTABLE]
    symbols = [s for s in elf.symbols if s.table == ".symtab"]
    public = [s for s in symbols if s.st_bind]
    payload = [s for s in elf.sections if s.is_alloc and s.sh_size]
    records = list(relocations(elf))
    if late:
        table = select(elf, VTABLE, 0, kind="data")
        require(shape(table) == (VTABLE, "0x0", TABLE_SIZE, 1, 1, 0, False), "Assembly vtable symbol differs")
        section = elf.sections[table.st_shndx]
        require(payload == [section] and section.name == VTABLE_INPUT and section.sh_addr == 0
                and (section.sh_type, section.sh_flags, section.sh_size, section.sh_addralign) == (1, 3, TABLE_SIZE, 4)
                and symbol_bytes(elf, table) == bytes(TABLE_SIZE), "Assembly vtable storage or REL addends differ")
        sites = [(r.location, r.type_id, symbols[r.symbol_index].name) for r in records]
        require(len(sites) == 9 and sorted(sites) == [
            (offset, 2, target) for offset, target in zip(range(8, TABLE_SIZE, 4), context["vtable_slot_names"], strict=True)]
            and all(r.target_section == section.index and r.symbol_table == ".symtab" and r.addend is None
                    and r.overlap_width == 4 and r.section == ".rel" + VTABLE_INPUT for r in records),
                "Assembly input is missing its nine genuine reference relocations")
        slot_set = set(context["vtable_slot_names"])
        imports = [s for s in public if s.name in slot_set]
        require(len(imports) == 9 and {s.name for s in imports} == slot_set
                and all(shape(s)[1:] == ("0x0", 0, 1, 0, 0, True) for s in imports),
                "Assembly vtable references are not ordinary undefined symbols")
        public = [s for s in public if s.name != VTABLE and s.name not in slot_set]
    else:
        require(not payload and not records, "Early metadata contains allocated bytes or relocations")
    require(Counter(shape(s) for s in public) == Counter(tuple(row) for row in expected)
            and all(s.is_undefined or s.st_shndx == SHN_ABS for s in public), "Absolute context declarations differ")
    return {"sha256": digest(elf.data), "context_declarations": len(public),
            "vtable_reference_relocations": len(records), "credit": ZERO}


def segment_join(elf, section, flags):
    phoff, = struct.unpack_from("<I", elf.data, 28)
    entsize, count = struct.unpack_from("<HH", elf.data, 42)
    require(entsize == 32 and 0 < count and phoff + entsize * count <= len(elf.data), "Invalid ELF program header extent")
    segments = []
    for index in range(count):
        values = struct.unpack_from("<8I", elf.data, phoff + index * entsize)
        p_type, offset, start, _, file_size, mem_size, p_flags, alignment = values
        if p_type != 1:
            continue
        require(file_size <= mem_size and offset+file_size <= len(elf.data)
                and start+mem_size <= 0x100000000
                and (alignment in (0, 1) or alignment & (alignment-1) == 0
                     and start % alignment == offset % alignment),
                f"{section.name} has a malformed LOAD envelope")
        end = section.sh_addr + section.sh_size
        if not (start < end and section.sh_addr < start + mem_size):
            continue
        require(start <= section.sh_addr < end <= start + mem_size
                and end <= start + file_size and (p_flags & flags) == flags
                and section.sh_offset == offset + section.sh_addr-start
                and section.sh_offset+section.sh_size <= len(elf.data),
                f"{section.name} lacks original-address file mapping")
        segments.append({"index": index, "program_header": [hex(value) for value in values]})
    require(len(segments) == 1, f"{section.name} requires exactly one covering LOAD")
    return segments[0]


def original_map(raw, placements, *, selected_owner=OBJECT_ARG, late_owner="late-context.o"):
    lines = raw.decode("utf-8").splitlines()
    require(raw.count(b"Linker script and memory map") == 1 and b"\0" not in raw, "Malformed link map")
    block_headers = (".buffer_ctor1", ".buffer_ctor2", VTABLE_SECTION)
    details = [
        *[(output, section, address, 104, selected_owner, "BufferStream::BufferStream(int, int, void*, bool)")
          for output, section, address in placements],
        (VTABLE_SECTION, VTABLE_INPUT, TABLE_ADDRESS, TABLE_SIZE, late_owner, "vtable for BufferStream"),
    ]
    results = []
    for output, section, address, size, owner, display in details:
        hits = [i for i, line in enumerate(lines) if re.fullmatch(re.escape(output) + rf"(?:\s+{HEX}\s+{HEX})?\s*", line)]
        require(len(hits) == 1, f"Expected one map block for {output}")
        start, = hits
        stop = next((i for i in range(start+1, len(lines)) if lines[i] and not lines[i][0].isspace()), len(lines))
        compact = [line.strip() for line in lines[start:stop] if line.strip()]
        if compact[0] == output:
            compact[:2] = [compact[0] + " " + compact[1]]
        selector = f"{owner if output != VTABLE_SECTION else '*late-context.o'}({section})"
        require(len(compact) in (4, 5) and compact[1] == selector, f"Unexpected map contents for {output}")
        if compact[2] == section:
            compact[2:4] = [compact[2] + " " + compact[3]]
        require(len(compact) == 4, f"Incomplete input contribution for {output}")
        extent = re.fullmatch(re.escape(output) + rf"\s+({HEX})\s+({HEX})", compact[0])
        contribution = re.fullmatch(re.escape(section) + rf"\s+({HEX})\s+({HEX})\s+(\S+)", compact[2])
        sym = re.fullmatch(rf"({HEX})\s+" + re.escape(display), compact[3])
        require(extent is not None and contribution is not None and sym is not None
                and tuple(int(x, 16) for x in extent.groups()) == (address, size)
                and tuple(int(x, 16) for x in contribution.groups()[:2]) == (address, size)
                and contribution.group(3) == owner and int(sym.group(1), 16) == address,
                f"Map extent, sole object contribution, or symbol differs for {output}")
        require(sum(line.strip() == selector for line in lines) == 1
                and sum(re.match(re.escape(section) + r"(?:\s|$)", line.strip()) is not None for line in lines) == 1,
                f"Input section repeated outside its sole contribution: {section}")
        results.append({"output_section": output, "input_section": section, "object": owner,
                        "address": hex(address), "size": size})
    require(tuple(item["output_section"] for item in results) == block_headers, "Three required map blocks differ")
    return {"sha256": digest(raw), "contributions": results}


def linked_context(linked, context, storage_descriptor, placements, map_raw, *, retail=None):
    require((linked.e_type, linked.e_machine, linked.e_flags) == (ET_DYN, EM_ARM, 0x05000002)
            and linked.needed_libraries() == [name for name, _ in retail_got.DSO_PINS],
            "Linked ARM EABI or dynamic dependency order differs")
    got, got_raw = got_context._section(linked, ".got", context["got"])
    plt, _ = got_context._section(linked, ".plt", context["plt"])
    context_loads = {"got": segment_join(linked, got, 6), "plt": segment_join(linked, plt, 5)}
    sites = list(relocations(linked))
    rows = got_context._got_relocations(linked, sites, got, got_raw)
    require(got_context._multiset(rows) == got_context._multiset(context["got"]["relocations"])
            and not retail_got.normalize_relocations(linked, plt.sh_addr, plt.sh_size),
            "Full GOT relocation roles or PLT extent differ")
    got_base, = [s for s in linked.symbols if s.name == "_GLOBAL_OFFSET_TABLE_"]
    require(got_base.table == ".symtab" and shape(got_base)[1:] == ("0x673b88", 0, 0, 1, 2, False)
            and got_base.st_shndx == SHN_ABS, "Linked GOT origin metadata differs")
    static = {s.name:s for s in linked.defined_symbols(".symtab") if s.st_bind}
    runtime = [s for s in linked.symbols if s.table == ".dynsym" and s.is_undefined and s.name]
    require(len(static) == len([s for s in linked.defined_symbols(".symtab") if s.st_bind]),
            "Duplicate linked static definition")
    require(Counter(shape(s) for s in runtime) ==
            Counter(tuple(row[key] for key in retail_got.SYMBOL_FIELDS) for row in context["imports"]),
            "Complete dynamic import metadata differs")
    imports = {s.name:s for s in runtime}
    records = {row["offset"]: row for row in rows}
    for binding in context["global_references"]:
        name = binding["name"]
        expected = binding["symbol"]
        actual = imports[name] if expected["undefined"] else static[name]
        require(shape(actual) == tuple(expected[key] for key in retail_got.SYMBOL_FIELDS),
                f"Wrong metadata for global GOT symbol {name}")
        require(expected["undefined"] or name == VTABLE or actual.st_shndx == SHN_ABS,
                f"Unexpected allocated GOT context symbol {name}")
        record = records[binding["offset"]]
        require(int(binding["slot"], 16) == got.sh_addr + binding["offset"]
                and (record["raw_value"], record["type"]) == (binding["value"], binding["relocation_type"])
                and record["symbol"] == (name if expected["undefined"] else ""),
                f"Wrong slot address, value or role for {name}")
    table = select(linked, VTABLE, TABLE_ADDRESS, kind="data")
    actual_table_section = linked.sections[table.st_shndx]
    require((actual_table_section.name, actual_table_section.sh_type, actual_table_section.sh_flags,
             actual_table_section.sh_addr, actual_table_section.sh_size, actual_table_section.sh_addralign) ==
            (VTABLE_SECTION, 1, 3, TABLE_ADDRESS, TABLE_SIZE, 4)
            and digest(symbol_bytes(linked, table)) == storage_descriptor["raw_sha256"],
            "Full linked file-backed vtable storage differs")
    vtable_dyn = [s for s in linked.symbols if s.table == ".dynsym" and s.name == VTABLE]
    require(len(vtable_dyn) == 1 and vtable_dyn[0].st_shndx == table.st_shndx and shape(vtable_dyn[0]) == shape(table),
            "Dynamic vtable symbol differs from its one actual storage definition")
    require(retail_got.normalize_relocations(linked, TABLE_ADDRESS, TABLE_SIZE) == storage_descriptor["relocations"],
            "Exactly nine linked R_ARM_RELATIVE vtable relocations required")
    table_load = segment_join(linked, actual_table_section, 6)
    allowed_dynamic_relocs = {int(context["got"]["address"], 16)+r["offset"] for r in rows}
    allowed_dynamic_relocs.update(TABLE_ADDRESS + r["offset"] for r in storage_descriptor["relocations"])
    require(Counter(r.location for r in sites) == Counter(allowed_dynamic_relocs),
            "Unexpected dynamic relocation outside verified GOT and vtable spans")
    for name, reference in context["native_bindings"].items():
        signature = (name, reference["address"], reference["size"], 1, 2, 0, False)
        require(name in static and shape(static[name]) == signature and static[name].st_shndx == SHN_ABS,
                f"Native call binding differs for {name}")
    rows_by_name = {row[0]: tuple(row) for row in context["context_symbols"]}
    for name in context["vtable_slot_names"]:
        require(name in static and shape(static[name]) == rows_by_name[name] and static[name].st_shndx == SHN_ABS,
                f"Symbolic vtable target metadata differs for {name}")
    require(storage_descriptor["got"]["relocations"] ==
            retail_got.normalize_relocations(linked, int(storage_descriptor["got"]["slot"], 16), 4),
            "Named vtable GOT relocation differs")
    selected = {}
    for (name, expected), (output, _, start) in zip(context["selected"].items(), placements, strict=True):
        target = select(linked, name, start | 1, kind="code")
        section = linked.sections[target.st_shndx]
        require((section.name, section.sh_addr, section.sh_size, section.sh_flags, section.sh_addralign,
                 section.sh_type, target.st_bind, target.st_other, target.st_size) ==
                (output, start, 104, 6, 4, 1, 1, 0, 104), "Selected output extent or flags differ")
        selected_raw = symbol_bytes(linked, target)
        require(digest(selected_raw) == expected["sha256"]
                and (retail is None or selected_raw == symbol_bytes(retail, select(retail, name, start | 1, kind="code"))),
                f"Full original-address equality failed for {name}")
        modes = sorted((s.st_value - start, s.name) for s in linked.defined_symbols(".symtab")
                       if s.st_shndx == section.index and s.name.startswith("$"))
        require(modes == [(0, "$t"), (88, "$d")], "Thumb and literal mappings differ")
        assert_relocation_free(linked, target)
        calls = {offset: start+offset+4+thumb_bl(selected_raw, offset) | 1 for offset in (0x18, 0x46)}
        require(list(calls.values()) == [int(v["address"], 16) for v in context["native_bindings"].values()],
                "Linked direct Thumb callees differ")
        require([literal_at(selected_raw, off) for off in (0x0c, 0x1c, 0x2c, 0x3c)] == [0x58, 0x5c, 0x60, 0x64],
                "Linked literal consumers differ")
        a, b, x, y = struct.unpack_from("<4I", selected_raw, 0x58)
        require(start+0x22+a == got.sh_addr and got.sh_addr+b == 0x674dc4 and (x, y) == (0x40c, 0x41c),
                "Linked GOT and field-offset literal values differ")
        selected[name] = {"address": hex(start | 1), "size": 104, "sha256": digest(selected_raw),
                          "section": section.name, "segment": segment_join(linked, section, 5),
                          "calls": {hex(offset):hex(address) for offset,address in calls.items()}}
    return {"selected": selected, "got_relocations": len(rows), "imports": len(runtime),
            "globals": len(context["global_references"]), "vtable_segment": table_load,
            "context_loads": context_loads,
            "vtable_relocations": len(storage_descriptor["relocations"]),
            "map": original_map(map_raw, placements), "elf_sha256": digest(linked.data), "credit": ZERO}
