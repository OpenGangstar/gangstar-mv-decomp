"""Generate annotated per-function objdump listings from the pinned retail ELF."""

import bisect
import hashlib
import re
from pathlib import Path
from collections import defaultdict

from .build import tool
from .catalogue import write_tsv
from .elf import STB_LOCAL, STT_FILE
from .project import BASE, BUILD, ROOT, address, symbol_bytes

INSTRUCTION = re.compile(r"^\s*([0-9a-fA-F]+):\s+[0-9a-fA-F]{2,8}\s")
DEFAULT_OUTPUT = ROOT / "asm"


def instruction_index(listing):
    instructions = {}
    for line in listing.splitlines():
        match = INSTRUCTION.match(line)
        if match:
            instructions[int(match[1], 16)] = line.rstrip()
    return instructions


def filename(symbol):
    safe = re.sub(r"[^A-Za-z0-9_.-]", "_", symbol.name)[:70] or "unnamed"
    identity = f"{symbol.st_shndx}:{symbol.st_value}:{symbol.st_size}:{symbol.name}"
    suffix = hashlib.sha256(identity.encode()).hexdigest()[:12]
    return f"{symbol.st_value:08x}_{safe}_{suffix}.s"


def generate(elf, out=DEFAULT_OUTPUT, limit=0):
    if limit < 0:
        raise ValueError("limit must be zero or positive")
    BUILD.mkdir(parents=True, exist_ok=True)
    original = BUILD / BASE.name
    original.write_bytes(elf.data)
    listing = tool("objdump", "-d", "-z", original, capture_output=True, text=True).stdout
    instructions = instruction_index(listing)
    order = sorted(instructions)
    table = [s for s in elf.symbols if s.table == ".symtab"]
    owners = {}
    current_file = None
    for index, symbol in enumerate(table):
        if symbol.st_type == STT_FILE:
            current_file = (index, symbol.name)
        if symbol.st_bind == STB_LOCAL and current_file:
            owners[index] = current_file

    functions = {}
    aliases = defaultdict(list)
    for index, symbol in enumerate(table):
        if not symbol.is_func or not 0 < symbol.st_shndx < len(elf.sections):
            continue
        section = elf.sections[symbol.st_shndx]
        if not section.is_exec or symbol.st_size <= 0:
            continue
        symbol_bytes(elf, symbol)  # Check the complete declared span.
        key = (symbol.st_shndx, symbol.st_value, symbol.st_size)
        aliases[key].append((index, symbol.name))
        functions[(key, symbol.name)] = (index, symbol)

    names = sorted({name for _, name in functions})
    demangled = {}
    if names:
        output = tool("c++filt", "-n", input="\n".join(names) + "\n",
                      capture_output=True, text=True).stdout.splitlines()
        if len(output) != len(names):
            raise ValueError("demangler returned an unexpected number of names")
        demangled = dict(zip(names, output))

    # Global symbol order does not establish original source ownership.
    # File-marker evidence is exposed for review without assigning areas.
    destination = out / "unassigned"
    destination.mkdir(parents=True, exist_ok=True)
    rows = []
    skipped = 0
    for (key, name), (index, symbol) in sorted(functions.items()):
        start = address(symbol)
        begin = bisect.bisect_left(order, start)
        end = bisect.bisect_left(order, start + symbol.st_size)
        body = [instructions[location] for location in order[begin:end]]
        if not body:
            skipped += 1
            continue
        owner = owners.get(index)
        local_evidence = sorted({owners[i] for i, _ in aliases[key] if i in owners})
        # Escape metadata that could otherwise terminate a C comment.
        def comment(value):
            return str(value).replace("*/", "* /").replace("\r", " ").replace("\n", " ")
        header = [
            f"/* {comment(name)}",
            f" * {comment(demangled[name])}",
            " * Annotated retail objdump listing for analysis.",
            f" * Symbol index: {index}",
            f" * Address: 0x{symbol.st_value:08x}  Size: 0x{symbol.st_size:x}",
            f" * Instruction mode: {'Thumb' if symbol.is_thumb else 'ARM'}",
            f" * Section: {comment(elf.sections[symbol.st_shndx].name)}",
            f" * Local source marker: {comment(owner if owner else 'unassigned')}",
            f" * Alias local source evidence: {comment(local_evidence)}",
            f" * Alias symbol indices: {','.join(str(i) for i, _ in aliases[key])}",
            " * Status: analysis listing",
            " */", "", f"{start:08x} <{name}>:",
        ]
        relative = Path("unassigned") / filename(symbol)
        (out / relative).write_text("\n".join(header + body) + "\n",
                                    encoding="utf-8", newline="\n")
        rows.append((index, name, hex(symbol.st_value), symbol.st_size,
                     "thumb" if symbol.is_thumb else "arm", relative.as_posix()))
        if limit and len(rows) >= limit:
            break
    write_tsv(out / "functions.tsv", ("symbol_index", "name", "value", "size", "isa", "path"), rows)
    print(f"Wrote {len(rows)} annotated listings under {out}; {skipped} empty spans skipped")
    return len(rows)
