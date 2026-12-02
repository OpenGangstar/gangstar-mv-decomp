
"""Generate local section, symbol and compilation-unit inventories."""

import csv
from collections import Counter

from .elf import STT_FILE
from .project import CONFIG, address, write_json


def write_tsv(path, columns, rows):
    with path.open("w", encoding="utf-8", newline="") as output:
        writer = csv.writer(output, delimiter="\t", lineterminator="\n")
        writer.writerow(columns)
        writer.writerows(rows)


def inventory(elf, out):
    out.mkdir(parents=True, exist_ok=True)
    table = [symbol for symbol in elf.symbols if symbol.table == ".symtab"]
    files = []
    symbols = []
    functions = set()
    for index, symbol in enumerate(table):
        if symbol.st_type == STT_FILE:
            files.append((index, symbol.name))
        section = elf.sections[symbol.st_shndx] if 0 < symbol.st_shndx < len(elf.sections) else None
        if section is None:
            continue
        start = address(symbol)
        isa = ("thumb" if symbol.is_thumb else "arm") if symbol.is_func else ""
        in_bounds = section.sh_addr <= start and start + symbol.st_size <= section.sh_addr + section.sh_size
        if symbol.is_func and symbol.st_size and section.is_exec and in_bounds:
            functions.add((start, symbol.st_size, isa))
        symbols.append((index, symbol.name, section.name, hex(symbol.st_value), symbol.st_size,
                        symbol.st_type, symbol.st_bind, isa,
                        files[-1][0] if files and not symbol.st_bind else ""))
    write_tsv(out / "files.tsv", ("file_symbol_index", "name"), files)
    write_tsv(out / "symbols.tsv", ("index", "name", "section", "value", "size", "type",
                                    "binding", "isa", "preceding_local_file"), symbols)
    write_tsv(out / "functions.tsv", ("address", "size", "isa"),
              ((hex(start), size, isa) for start, size, isa in sorted(functions)))
    sections = [{"name": s.name, "address": hex(s.sh_addr), "offset": hex(s.sh_offset),
                 "size": s.sh_size, "file_backed": not s.is_nobits}
                for s in elf.sections if s.is_alloc]
    data = {name: elf.section(name).sh_size for name in CONFIG["stored_data_sections"]}
    comments = elf.section(".comment")
    blob = elf.data[comments.sh_offset:comments.sh_offset + comments.sh_size]
    compilers = Counter(part.decode("ascii", "replace") for part in blob.split(b"\0") if part)
    summary = {
        "compiler_comments": dict(sorted(compilers.items())),
        "needed_libraries": elf.needed_libraries(),
        "symbol_entries": len(table),
        "source_file_markers": len(files),
        "function_extents": dict(sorted(Counter(isa for _, _, isa in functions).items())),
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
