"""Reproduce a structural audit of the hash-pinned retail ELF without executing it."""

import re
import struct
from collections import Counter, defaultdict

from .attribution import attribute_symbols
from .build import tool
from .catalogue import game_inventory, union_size
from .project import address, digest, relocations


def audit(elf):
    table = [s for s in elf.symbols if s.table == ".symtab"]
    dynamic = [s for s in elf.symbols if s.table == ".dynsym"]
    labels = attribute_symbols(elf)
    groups = defaultdict(list)
    for index, symbol in enumerate(table):
        if (symbol.is_func and symbol.st_size and 0 < symbol.st_shndx < len(elf.sections)
                and elf.sections[symbol.st_shndx].is_exec):
            groups[(symbol.st_shndx, address(symbol), symbol.st_size, symbol.is_thumb)].append(index)
    totals = defaultdict(lambda: {"functions": 0, "spans": []})
    mixed = 0
    for (section, start, size, thumb), indices in groups.items():
        components = {(labels[i].area, labels[i].component) for i in indices}
        if len(components) == 1:
            area, component = next(iter(components))
            key = component if component else area
        else:
            key = "mixed_alias_attribution"
            mixed += 1
        totals[key]["functions"] += 1
        totals[key]["spans"].append((start, start + size))
    ownership = {key: {"functions": value["functions"],
                       "code_bytes": union_size(value["spans"])}
                 for key, value in sorted(totals.items())}

    header = struct.unpack_from("<HHIIIIIHHHHHH", elf.data, 16)
    phoff, phsize, phcount = header[4], header[8], header[9]
    segments = []
    for index in range(phcount):
        values = struct.unpack_from("<8I", elf.data, phoff + index * phsize)
        kind, offset, virtual, physical, stored, memory, flags, alignment = values
        segments.append({"type": hex(kind), "offset": hex(offset), "address": hex(virtual),
                         "file_size": stored, "memory_size": memory,
                         "flags": flags, "alignment": alignment})
    rel = list(relocations(elf))
    rel_sections = Counter()
    for entry in rel:
        section = elf.section_for_address(entry.location)
        rel_sections[section.name if section else "<outside allocated sections>"] += 1
    imports = sorted({s.name for s in dynamic if s.name and s.is_undefined})
    exports = [s for s in dynamic if s.name and not s.is_undefined and s.st_other & 3 in (0, 3)]
    comment = elf.section(".comment")
    comments = Counter(part.decode("ascii", "replace") for part in
                       elf.data[comment.sh_offset:comment.sh_offset + comment.sh_size].split(b"\0") if part)
    init = elf.section(".init_array")
    pointers = struct.unpack_from(f"<{init.sh_size // 4}I", elf.data, init.sh_offset)
    init_counts = Counter()
    for pointer in pointers:
        if pointer in (0, 0xffffffff):
            init_counts["null_or_sentinel"] += 1
        else:
            section = elf.section_for_address(pointer & ~1)
            mode = "thumb" if pointer & 1 else "arm"
            init_counts[mode + ("_executable" if section and section.is_exec else "_outside_code")] += 1

    # Reuse the configured readelf for attributes and limited DWARF summaries.
    # The binary is already hash-verified before reaching this function.
    from .project import BASE, BUILD
    BUILD.mkdir(parents=True, exist_ok=True)
    original = BUILD / BASE.name
    original.write_bytes(elf.data)
    attributes = tool("readelf", "-A", original, capture_output=True, text=True).stdout
    dwarf = tool("readelf", "--debug-dump=info", original, capture_output=True, text=True).stdout
    cu_records = []
    current = None
    for line in dwarf.splitlines():
        if "DW_TAG_compile_unit" in line:
            current = {}
            cu_records.append(current)
        elif re.match(r"\s*<1>", line):
            current = None
        elif current is not None and (match := re.search(r"DW_AT_(producer|name|comp_dir)\s*:\s*(.*)", line)):
            current[match[1]] = re.sub(r"^\(indirect string[^)]*\):\s*", "", match[2]).strip()

    code_spans = [(start, start + size) for _, start, size, _ in groups]
    return {
        "retail_sha256": digest(elf.data), "file_size": len(elf.data),
        "elf": {"class": 32, "endianness": "little", "type": elf.e_type,
                "machine": elf.e_machine, "entry": hex(elf.e_entry), "flags": hex(elf.e_flags),
                "section_count": len(elf.sections), "segments": segments},
        "attributes": [line.strip() for line in attributes.splitlines() if "Tag_" in line],
        "compiler_comments": dict(sorted(comments.items())), "dwarf_compile_units": cu_records,
        "needed_libraries": elf.needed_libraries(), "soname": elf.soname(),
        "symbols": {"static_entries": len(table), "dynamic_entries": len(dynamic),
                    "file_markers": sum(s.st_type == 4 for s in table),
                    "function_entries": sum(s.is_func for s in table),
                    "sized_function_extents": len(groups),
                    "instruction_modes": dict(Counter("thumb" if key[3] else "arm" for key in groups)),
                    "sized_function_union_bytes": union_size(code_spans),
                    "text_bytes_outside_sized_functions": elf.section(".text").sh_size - union_size(code_spans),
                    "dynamic_import_names": imports,
                    "dynamic_export_entries": len(exports),
                    "undefined_function_entries": sum(s.is_func and s.is_undefined for s in table),
                    "zero_sized_defined_functions": sum(s.is_func and not s.st_size and not s.is_undefined for s in table),
                    "zero_sized_functions": sum(s.is_func and not s.st_size for s in table)},
        "relocations": {"total": len(rel), "arm_type_counts": dict(sorted(Counter(r.type_id for r in rel).items())),
                        "target_section_counts": dict(sorted(rel_sections.items()))},
        "initializers": {"entries": len(pointers), "pointer_kinds": dict(init_counts)},
        "unwind": {"exidx_entries": elf.section(".ARM.exidx").sh_size // 8,
                   "extab_bytes": elf.section(".ARM.extab").sh_size},
        "sections": [{"name": s.name, "type": s.sh_type, "flags": hex(s.sh_flags),
                      "address": hex(s.sh_addr), "offset": hex(s.sh_offset), "size": s.sh_size,
                      "alignment": s.sh_addralign} for s in elf.sections],
        "classified_code": ownership, "mixed_alias_groups": mixed,
        "game_scope": game_inventory(elf, labels),
        "limitations": [
            "Subsystem and component labels are analysis inferences from rules and symbol evidence.",
            "No game function semantics or runtime behavior are verified by this audit.",
            "Game data accounting excludes unnamed and unresolved objects.",
            "A passing compiler probe establishes only its tested flags and symbol bytes.",
        ],
    }
