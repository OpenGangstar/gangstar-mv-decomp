"""Generate annotated per-function objdump listings from the pinned retail ELF.

``asm/<area>/`` holds the listing of every indexed function that has no match
yet. A listing is deleted when its function matches; ``asm/functions.tsv``
keeps the row. Another output directory receives every listing."""

import bisect
import csv
import hashlib
import re
from pathlib import Path
from collections import defaultdict

from .build import tool
from .attribution import attribute_symbols
from .catalogue import write_tsv
from .elf import STB_LOCAL, STT_FILE
from .project import BASE, BUILD, ROOT, address, symbol_bytes

INSTRUCTION = re.compile(r"^\s*([0-9a-fA-F]+):\s+[0-9a-fA-F]{2,8}\s")
DEFAULT_OUTPUT = ROOT / "asm"


def matched_extents(lines):
    """(address, size, isa) of every matched function in the rows of config/functions.tsv."""
    return {(int(row["address"], 16), int(row["size"]), row["isa"])
            for row in csv.DictReader(lines, delimiter="\t") if row["status"] == "matched"}


def listing_extent(row):
    """The same key for a row of asm/functions.tsv, whose value includes the Thumb bit."""
    return int(row["value"], 16) & ~1, int(row["size"]), row["isa"]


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


def generate(elf, out=DEFAULT_OUTPUT, limit=0, include_vendored=False, matched=frozenset()):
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
    # File-marker evidence is exposed for review alongside subsystem labels.
    attribution = attribute_symbols(elf)
    previous = {}
    manifest = out / "functions.tsv"
    if manifest.exists():
        with manifest.open(encoding="utf-8", newline="") as source:
            previous = {row["path"]: row for row in csv.DictReader(source, delimiter="\t")}
    replacements = []
    preserved = 0
    rows = []
    skipped = 0
    omitted = 0
    for (key, name), (index, symbol) in sorted(functions.items()):
        assigned = attribution[index]
        if not include_vendored and assigned.area in ("libraries", "unassigned"):
            continue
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
            f" * Gameplay area: {assigned.area}",
            f" * Component: {assigned.component or 'unassigned'}",
            f" * Attribution evidence: {comment(assigned.evidence)}",
            f" * Source file candidate: {comment(assigned.source_file or 'unassigned')}",
            f" * Section: {comment(elf.sections[symbol.st_shndx].name)}",
            f" * Local source marker: {comment(owner if owner else 'unassigned')}",
            f" * Alias local source evidence: {comment(local_evidence)}",
            f" * Alias symbol indices: {','.join(str(i) for i, _ in aliases[key])}",
            " * Status: analysis listing",
            " */", "", f"{start:08x} <{name}>:",
        ]
        directory = Path(assigned.area)
        if assigned.component:
            directory /= assigned.component
        relative = directory / filename(symbol)
        contents = "\n".join(header + body) + "\n"
        isa = "thumb" if symbol.is_thumb else "arm"
        if (start, symbol.st_size, isa) in matched:
            omitted += 1
        else:
            (out / directory).mkdir(parents=True, exist_ok=True)
            (out / relative).write_text(contents, encoding="utf-8", newline="\n")
        legacy = Path("unassigned") / filename(symbol)
        old = previous.get(legacy.as_posix())
        if legacy != relative and old:
            old_path = out / legacy
            if old_path.exists():
                if not old_path.resolve().is_relative_to(out.resolve()):
                    raise ValueError(f"previous listing escapes output directory: {legacy}")
                old_contents = old_path.read_text(encoding="utf-8")
                metadata = (" * Gameplay area:", " * Component:", " * Attribution evidence:",
                            " * Source file candidate:")
                expected = "\n".join(line for line in contents.splitlines()
                                     if not line.startswith(metadata)) + "\n"
                original = "\n".join(line for line in old_contents.splitlines()
                                     if not line.startswith(metadata)) + "\n"
                if original == expected:
                    replacements.append(old_path)
                else:
                    preserved += 1
        rows.append((index, name, hex(symbol.st_value), symbol.st_size,
                     isa, relative.as_posix(),
                     assigned.area, assigned.component, assigned.source_file, assigned.evidence))
        if limit and len(rows) >= limit:
            break
    write_tsv(out / "functions.tsv", ("symbol_index", "name", "value", "size", "isa", "path",
                                     "area", "component", "source_file", "attribution_evidence"), rows)
    for old_path in replacements:
        # Each path was resolved inside the output root and its generated
        # contents checked before removing the superseded unassigned copy.
        old_path.unlink()
    print(f"Wrote {len(rows) - omitted} annotated listings under {out}; "
          f"{omitted} matched functions indexed without a listing; {skipped} empty spans skipped; "
          f"{len(replacements)} unassigned copies migrated; {preserved} edited copies preserved")
    return len(rows)
