"""Retail translation-unit (TU) attribution for every game function.

This follows West Coast Hustle's ``tools/layout.py`` method and combines two
independent signals:

* **Anchors.** Each ``STT_FILE`` symbol is followed in ``.symtab`` by the
  local symbols of its object file. The linker places the objects contiguously,
  so a local symbol's address marks a position inside a known object. Miami
  keeps the ARM mapping symbols (``$t``/``$a``/``$d``). Almost every function
  therefore has an anchor at its own start address, which is direct evidence
  of the object that emitted it. When a function has no anchor at its start,
  the nearest anchor below it in the same section is used, as WCH does.
* **Scope.** The outer class or namespace of a mangled name, when a ``.cpp``
  file with that stem exists in the retail manifest.

The two signals are combined without guessing:

``agree``
    The start anchor and the scope name the same file.
``anchor_only``
    The function has a start anchor and no scope file.
``anchor_below``
    The function has no start anchor. The nearest anchor below it is used,
    and the scope, if there is one, agrees.
``conflict_comdat``, ``conflict_clone``, ``conflict_scope``
    The start anchor and the scope disagree. The anchor wins because it marks
    where the retail code was emitted. A weak (COMDAT) definition is kept from
    the object that the linker selected. A GCC IPA clone (``.clone.N``,
    ``.constprop.N``, ``.isra.N``) is emitted in its caller's object. Any other
    disagreement is ``conflict_scope``, and the report lists it.
``ambiguous_scope``
    Several objects own an anchor at the start address, and the scope selects
    exactly one of them.
``unresolved``
    No rule applies. The ``tu`` column is empty. Examples: no anchor; several
    start owners that the scope does not select; or a below-only anchor that
    the scope contradicts.

``python -m tools tu-layout`` writes ``config/tu.tsv`` from the pinned retail
library and ``config/functions.tsv``, writes the data anchor runs to
``config/tu-data.tsv``, and prints the agreement summary. ``--check``
compares instead of writing. ``record`` checks both tables and pins their
SHA-256 values in ``config/android-arm-evidence.json`` (``tu_layout``), and
``check_repository`` compares them without the retail binary.
"""

from __future__ import annotations

import bisect
import csv
import re
from collections import Counter
from dataclasses import dataclass
from pathlib import Path

from .attribution import outer_scope
from .elf import STB_LOCAL, STB_WEAK, STT_FILE, STT_FUNC, STT_SECTION

SHN_UNDEF = 0
SHN_LORESERVE = 0xFF00
COLUMNS = ("address", "size", "symbol", "tu", "file_symbol_index", "status", "evidence")
RESOLVED = ("agree", "anchor_only", "anchor_below", "conflict_comdat", "conflict_clone",
            "conflict_scope", "ambiguous_scope")
CONFLICTS = ("conflict_comdat", "conflict_clone", "conflict_scope")
CLONE = re.compile(r"\.(?:clone|constprop|isra|part)\.\d+$")
MAPPING = re.compile(r"\$[atd](?:\..*)?")


@dataclass(frozen=True)
class TuFile:
    ordinal: int
    symtab_index: int
    name: str


@dataclass(frozen=True)
class Anchor:
    address: int
    owners: frozenset
    code_owners: frozenset
    labels: tuple


@dataclass(frozen=True)
class Row:
    address: int
    size: int
    symbol: str
    tu: str
    file_symbol_index: str
    status: str
    evidence: str
    scope_agrees: bool | None = None


def file_name(path):
    return path.replace("\\", "/").rsplit("/", 1)[-1]


def anchor_value(symbol):
    return symbol.st_value & ~1 if symbol.st_type == STT_FUNC else symbol.st_value


def build_anchors(symtab):
    """Return the manifest and the anchors of each section, sorted by address."""
    files = []
    owners = {}
    current = None
    for index, symbol in enumerate(symtab):
        if symbol.st_type == STT_FILE:
            current = TuFile(len(files), index, file_name(symbol.name))
            files.append(current)
            continue
        if (current is None or symbol.st_bind != STB_LOCAL or symbol.st_type == STT_SECTION
                or not symbol.st_value or symbol.st_shndx == SHN_UNDEF
                or symbol.st_shndx >= SHN_LORESERVE):
            continue
        key = (symbol.st_shndx, anchor_value(symbol))
        entry = owners.setdefault(key, [set(), set(), []])
        entry[0].add(current.ordinal)
        if symbol.st_type == STT_FUNC or symbol.name in ("$a", "$t") or symbol.name.startswith(("$a.", "$t.")):
            entry[1].add(current.ordinal)
        entry[2].append(symbol.name or "<local>")
    sections = {}
    for (section, value), (all_owners, code, labels) in sorted(owners.items()):
        addresses, anchors = sections.setdefault(section, ([], []))
        addresses.append(value)
        anchors.append(Anchor(value, frozenset(all_owners), frozenset(code), tuple(labels)))
    return files, sections


def scope_files(names, files):
    """Ordinals of manifest ``.cpp`` files named after a scope of any alias."""
    by_stem = {}
    for item in files:
        if item.name.endswith(".cpp"):
            by_stem.setdefault(item.name[:-4], set()).add(item.ordinal)
    scopes = sorted({scope for scope in map(outer_scope, names) if scope})
    found = set()
    for scope in scopes:
        found |= by_stem.get(scope, set())
    return scopes, found


def describe(files, ordinals):
    return ",".join(f"{files[o].name}#{files[o].symtab_index}" for o in sorted(ordinals))


def attribute(names, binds, section, address, size, files, sections):
    """Attribute one function, given all of its alias names and bindings."""
    symbol = names[0]
    scopes, scoped = scope_files(names, files)
    scope_text = "scope:" + ("|".join(scopes) if scopes else "-")
    if scoped:
        scope_text += "=" + describe(files, scoped)
    addresses, anchors = sections.get(section, ([], []))
    index = bisect.bisect_right(addresses, address) - 1

    def row(status, ordinal, evidence, agrees=None):
        tu = files[ordinal].name if ordinal is not None else ""
        position = str(files[ordinal].symtab_index) if ordinal is not None else ""
        return Row(address, size, symbol, tu, position, status, evidence + "; " + scope_text, agrees)

    if index < 0:
        return row("unresolved", None, "no anchor below in section")
    anchor = anchors[index]
    at_start = anchor.address == address
    owners = (anchor.code_owners or anchor.owners) if at_start else anchor.owners
    where = f"anchor:{'start' if at_start else 'below-' + hex(address - anchor.address)}@{anchor.address:#x}"
    where += f"[{','.join(sorted(set(anchor.labels)))}]={describe(files, owners)}"
    if len(owners) != 1:
        chosen = owners & scoped
        if at_start and len(chosen) == 1:
            return row("ambiguous_scope", next(iter(chosen)), where, True)
        return row("unresolved", None, where + "; several anchor owners")
    owner = next(iter(owners))
    agrees = owner in scoped if scoped else None
    if not at_start:
        if agrees is False:
            return row("unresolved", None, where + "; scope contradicts a below-only anchor", False)
        return row("anchor_below", owner, where, agrees)
    if agrees is None:
        return row("anchor_only", owner, where)
    if agrees:
        return row("agree", owner, where, True)
    if STB_WEAK in binds:
        status = "conflict_comdat"
    elif any(CLONE.search(name) for name in names):
        status = "conflict_clone"
    else:
        status = "conflict_scope"
    return row(status, owner, where, False)


def read_functions(path):
    with open(path, encoding="utf-8", newline="") as handle:
        return list(csv.DictReader(handle, delimiter="\t"))


def attribute_game(elf, function_rows):
    symtab = [symbol for symbol in elf.symbols if symbol.table == ".symtab"]
    files, sections = build_anchors(symtab)
    rows = []
    for record in function_rows:
        if record["origin"] != "game":
            continue
        aliases = [symtab[int(value)] for value in record["symbol_indices"].split(",")]
        rows.append(attribute([alias.name for alias in aliases], {alias.st_bind for alias in aliases},
                              aliases[0].st_shndx, int(record["address"], 16), int(record["size"]),
                              files, sections))
    return rows


def summary(rows):
    statuses = Counter(row.status for row in rows)
    both = [row for row in rows if row.scope_agrees is not None]
    agree = sum(1 for row in both if row.scope_agrees)
    return {
        "functions": len(rows),
        "resolved": sum(statuses[status] for status in RESOLVED),
        "unresolved": statuses["unresolved"],
        "statuses": dict(sorted(statuses.items())),
        "both_signals": len(both),
        "agree": agree,
        "agreement": agree / len(both) if both else 0.0,
        "files": len({row.tu for row in rows if row.tu}),
    }


def render(rows):
    lines = ["\t".join(COLUMNS)]
    for row in sorted(rows, key=lambda item: (item.address, item.symbol)):
        lines.append("\t".join((f"{row.address:#x}", str(row.size), row.symbol, row.tu,
                                row.file_symbol_index, row.status, row.evidence)))
    return "\n".join(lines) + "\n"


DATA_COLUMNS = ("section", "start", "end", "tu", "file_symbol_index", "anchors", "evidence")
SHF_ALLOC = 0x2
SHF_EXECINSTR = 0x4


@dataclass(frozen=True)
class DataRange:
    section: str
    start: int
    end: int
    tu: str
    file_symbol_index: str
    anchors: int
    evidence: str


def data_ranges(elf):
    """Anchor runs of every allocated non-code section.

    Consecutive anchors with the same owner form a run. A run reaches the next run's first anchor,
    or the end of its section. A data span gets a TU only when it lies wholly inside one run that has
    a single owner. This is WCH's nearest-anchor-below rule, and it never crosses an anchor of
    another object.
    """
    symtab = [symbol for symbol in elf.symbols if symbol.table == ".symtab"]
    files, sections = build_anchors(symtab)
    ranges = []
    for index, (addresses, anchors) in sorted(sections.items()):
        header = elf.sections[index]
        if not header.sh_flags & SHF_ALLOC or header.sh_flags & SHF_EXECINSTR:
            continue
        runs = []
        for anchor in anchors:
            if runs and runs[-1][1] == anchor.owners:
                runs[-1][2].append(anchor)
            else:
                runs.append([anchor.address, anchor.owners, [anchor]])
        for position, (start, owners, members) in enumerate(runs):
            end = runs[position + 1][0] if position + 1 < len(runs) else header.sh_addr + header.sh_size
            labels = sorted({label for anchor in members for label in anchor.labels})
            evidence = "anchors:" + ",".join(labels[:6]) + (",..." if len(labels) > 6 else "")
            if len(owners) == 1:
                owner = files[next(iter(owners))]
                ranges.append(DataRange(header.name, start, end, owner.name, str(owner.symtab_index),
                                        len(members), evidence))
            else:
                ranges.append(DataRange(header.name, start, end, "", "", len(members),
                                        evidence + "; several owners=" + describe(files, owners)))
    return ranges


def render_data(ranges):
    lines = ["\t".join(DATA_COLUMNS)]
    for item in ranges:
        lines.append("\t".join((item.section, f"{item.start:#x}", f"{item.end:#x}", item.tu,
                                item.file_symbol_index, str(item.anchors), item.evidence)))
    return "\n".join(lines) + "\n"


def read_data_ranges(path):
    with open(path, encoding="utf-8", newline="") as handle:
        return [DataRange(row["section"], int(row["start"], 16), int(row["end"], 16), row["tu"],
                          row["file_symbol_index"], int(row["anchors"]), row["evidence"])
                for row in csv.DictReader(handle, delimiter="\t")]


def data_tu(ranges, section, address, size):
    """(name, file_symbol_index) of a data span, or None plus the reason."""
    for item in ranges:
        if item.section == section and item.start <= address < item.end:
            if address + max(size, 1) > item.end:
                return None, f"{section} {address:#x}+{size} crosses an anchor of another object at {item.end:#x}"
            if not item.tu:
                return None, f"{section} {address:#x} lies in a run with several owners"
            return (item.tu, item.file_symbol_index), ""
    return None, f"{section} {address:#x} has no anchor below it"


def _sync(path, text, check):
    output = Path(path)
    if check:
        if not output.exists() or output.read_text(encoding="utf-8") != text:
            raise ValueError(f"{output} is stale; run python -m tools tu-layout")
    else:
        output.write_text(text, encoding="utf-8", newline="\n")


def run(elf, functions_path, output_path, check=False, data_path=None):
    rows = attribute_game(elf, read_functions(functions_path))
    _sync(output_path, render(rows), check)
    if data_path is not None:
        _sync(data_path, render_data(data_ranges(elf)), check)
    return rows
