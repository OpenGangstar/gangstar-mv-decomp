
"""Generate local section, symbol and compilation-unit inventories."""

import csv
from collections import Counter, defaultdict

from .attribution import attribute_symbols
from .elf import STB_LOCAL, STT_FILE
from .project import CONFIG, address, relocations, write_json


def write_tsv(path, columns, rows):
    with path.open("w", encoding="utf-8", newline="") as output:
        writer = csv.writer(output, delimiter="\t", lineterminator="\n")
        writer.writerow(columns)
        writer.writerows(rows)


def union_size(spans):
    end = 0
    total = 0
    for start, stop in sorted(spans):
        total += max(0, stop - max(start, end))
        end = max(end, stop)
    return total


def game_inventory(elf, attribution):
    groups = defaultdict(list)
    names = defaultdict(set)
    for index, symbol in enumerate(s for s in elf.symbols if s.table == ".symtab"):
        if not (symbol.is_func or symbol.is_object) or not symbol.st_size:
            continue
        if not 0 < symbol.st_shndx < len(elf.sections):
            continue
        section = elf.sections[symbol.st_shndx]
        kind = "code" if symbol.is_func else "data"
        if kind == "code" and not section.is_exec:
            continue
        if kind == "data" and section.name not in CONFIG["stored_data_sections"]:
            continue
        start = address(symbol)
        if not section.sh_addr <= start < start + symbol.st_size <= section.sh_addr + section.sh_size:
            raise ValueError(f"{symbol.name}: extent outside section")
        key = (kind, symbol.st_shndx, start, symbol.st_size)
        groups[key].append(attribution[index])
        if symbol.name:
            names[key].add(symbol.name)
    spans = {"code": [], "data": []}
    game_functions = 0
    all_data = []
    excluded = Counter()
    units = defaultdict(lambda: {"code_spans": [], "data_spans": [], "total_functions": 0,
                                 "functions": []})
    for (kind, section, start, size), labels in groups.items():
        if kind == "data":
            all_data.append((start, start + size))
        if all(label.area not in ("libraries", "unassigned") for label in labels):
            spans[kind].append((start, start + size))
            game_functions += kind == "code"
            areas = {label.area for label in labels}
            sources = {label.source_file for label in labels}
            area = next(iter(areas)) if len(areas) == 1 else "shared"
            source = next(iter(sources)) if len(sources) == 1 and "" not in sources else ""
            unit = units[(area, source)]
            unit[kind + "_spans"].append((start, start + size))
            unit["total_functions"] += kind == "code"
            if kind == "code":
                unit["functions"].append({
                    "name": min(names[(kind, section, start, size)]),
                    "address": start, "size": size,
                })
        else:
            excluded[kind] += 1
    return {
        "total_code": union_size(spans["code"]),
        "total_data": union_size(spans["data"]),
        "total_functions": game_functions,
        "excluded_function_extents": excluded["code"],
        "excluded_data_extents": excluded["data"],
        "unattributed_stored_data_bytes": (
            sum(elf.section(name).sh_size for name in CONFIG["stored_data_sections"])
            - union_size(all_data)
        ),
        "data_scope": "classified file-backed game objects; unnamed and unresolved data excluded",
        "units": [
            {"name": f"{area}/{source or '<unresolved-source>'}",
             "area": area, "source_file": source,
             "total_functions": values["total_functions"],
             "functions": sorted(values["functions"], key=lambda item: (item["address"], item["name"])),
             "total_code": union_size(values["code_spans"]),
             "total_data": union_size(values["data_spans"]),
             "verification_spans": {
                 kind: [list(span) for span in values[kind + "_spans"]
                        if any(entry["kind"] == kind
                               and span[0] <= (int(entry["address"], 0) & (~1 if kind == "code" else -1)) < span[1]
                               for spec in CONFIG.get("units", {}).values()
                               for entry in spec["symbols"].values())]
                 for kind in ("code", "data")
             }}
            for (area, source), values in sorted(units.items())
        ],
    }


def inventory(elf, out):
    out.mkdir(parents=True, exist_ok=True)
    table = [symbol for symbol in elf.symbols if symbol.table == ".symtab"]
    attribution = attribute_symbols(elf)
    files = []
    symbols = []
    functions = defaultdict(list)
    for index, symbol in enumerate(table):
        if symbol.st_type == STT_FILE:
            files.append((index, symbol.name))
        section = elf.sections[symbol.st_shndx] if 0 < symbol.st_shndx < len(elf.sections) else None
        if section is None:
            continue
        start = address(symbol)
        isa = ("thumb" if symbol.is_thumb else "arm") if symbol.is_func else ""
        local_file = files[-1][0] if files and symbol.st_bind == STB_LOCAL else None
        in_bounds = section.sh_addr <= start and start + symbol.st_size <= section.sh_addr + section.sh_size
        if symbol.is_func and symbol.st_size and section.is_exec and in_bounds:
            extent = (start, symbol.st_size, isa, section.index)
            functions[extent].append((index, local_file))
        assigned = attribution.get(index)
        symbols.append((index, symbol.name, section.name, hex(symbol.st_value), symbol.st_size,
                        symbol.st_type, symbol.st_bind, isa,
                        local_file,
                        assigned.area if assigned else "",
                        assigned.component if assigned else "",
                        assigned.source_file if assigned else "",
                        assigned.evidence if assigned else ""))
    write_tsv(out / "files.tsv", ("file_symbol_index", "name"), files)
    write_tsv(out / "symbols.tsv", ("index", "name", "section", "value", "size", "type",
                                    "binding", "isa", "preceding_local_file", "area", "component",
                                    "source_file", "attribution_evidence"), symbols)
    function_rows = []
    for (start, size, isa, section_index), members in sorted(functions.items()):
        marker_indices = {marker for _, marker in members if marker is not None}
        labels = {attribution[index].area for index, _ in members}
        components = {attribution[index].component for index, _ in members}
        area = next(iter(labels)) if len(labels) == 1 else "unassigned"
        component = next(iter(components)) if len(components) == 1 else ""
        function_rows.append((hex(start), size, isa, section_index,
                              ",".join(str(index) for index, _ in members),
                              ",".join(map(str, sorted(marker_indices))), area, component))
    write_tsv(out / "functions.tsv", ("address", "size", "isa", "section_index",
                                     "symbol_indices", "local_file_markers", "area", "component"), function_rows)
    write_tsv(out / "relocations.tsv",
              ("section", "location", "arm_type", "symbol_table", "symbol_index",
               "explicit_addend"),
              ((r.section, hex(r.location), r.type_id, r.symbol_table, r.symbol_index, r.addend)
               for r in relocations(elf)))
    sections = [{"name": s.name, "address": hex(s.sh_addr), "offset": hex(s.sh_offset),
                 "size": s.sh_size, "file_backed": not s.is_nobits}
                for s in elf.sections if s.is_alloc]
    data = {name: elf.section(name).sh_size for name in CONFIG["stored_data_sections"]}
    comments = elf.section(".comment")
    blob = elf.data[comments.sh_offset:comments.sh_offset + comments.sh_size]
    compilers = Counter(part.decode("ascii", "replace") for part in blob.split(b"\0") if part)
    summary = {
        "game": game_inventory(elf, attribution),
        "compiler_comments": dict(sorted(compilers.items())),
        "needed_libraries": elf.needed_libraries(),
        "symbol_entries": len(table),
        "source_file_markers": len(files),
        "function_extents": dict(sorted(Counter(isa for _, _, isa, _ in functions).items())),
        "total_code": elf.section(".text").sh_size,
        "total_data": sum(data.values()),
        "stored_data": data,
        "sections": sections,
    }
    write_json(out / "inventory.json", summary)
    return summary


def split_sections(elf, out):
    out.mkdir(parents=True, exist_ok=True)
    for section in elf.sections:
        if section.is_alloc and not section.is_nobits and section.sh_size:
            start = section.sh_offset
            (out / f"{section.index:02d}{section.name}.bin").write_bytes(
                elf.data[start:start + section.sh_size]
            )
