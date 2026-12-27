"""Check config/data.tsv without the retail library.

``check_tables`` needs only the committed files: the rows tile every data section, every value is
known, and status, link and evidence agree. ``check_build`` runs in CI after every unit was built and
verified against the recorded evidence. It recomputes each unit's data digest, which was recorded
after the comparison with retail, and derives the ``matched`` and ``linked`` rows from those pieces.
"""

import bisect
import csv
from collections import defaultdict

from .data_catalogue import (DATA_SECTIONS, DATA_TABLE, HEADER, UNIT_HEADER, UNIT_TABLE, VAGUE_KINDS,
                             collect_units, name_kind, unit_row, unit_sources)
from .project import CONFIG, ROOT

KINDS = {"object", "vtable", "typeinfo", "typeinfo_name", "vtt", "guard", "string", "literal",
         "padding", "init_array", "bss"}
STATUSES = {"pending", "matched", "excluded"}
LINKS = {"linked", "unlinked", "excluded"}


def read_table(path, header):
    with (ROOT / path).open(encoding="utf-8", newline="") as stream:
        reader = csv.DictReader(stream, delimiter="\t")
        if tuple(reader.fieldnames or ()) != header:
            raise ValueError(f"{path}: unexpected header")
        return list(reader)


def row_errors(rows, units):
    """Every inconsistency of the catalogue rows, as messages."""
    errors, previous, seen = [], None, []
    for row in rows:
        where = f"{row['address']} {row['symbol']}"
        start, size = int(row["address"], 16), int(row["size"])
        if row["section"] not in DATA_SECTIONS or row["kind"] not in KINDS:
            errors.append(f"{where}: unknown section or kind")
        if row["status"] not in STATUSES or row["link"] not in LINKS:
            errors.append(f"{where}: unknown status or link")
        if size <= 0:
            errors.append(f"{where}: empty row")
        if previous and row["section"] == previous[0] and start != previous[1]:
            errors.append(f"{where}: gap or overlap after the previous row")
        if not previous or row["section"] != previous[0]:
            seen.append(row["section"])
        previous = row["section"], start + size
        excluded = row["origin"] != "game" or row["kind"] == "padding"
        if excluded != (row["status"] == "excluded") or excluded != (row["link"] == "excluded"):
            errors.append(f"{where}: exclusion disagrees with origin and kind")
        if (row["section"] == ".bss") != (row["kind"] == "bss") and row["kind"] != "padding":
            errors.append(f"{where}: .bss rows are exactly the bss kind")
        if row["section"] == ".init_array" and (size != 4 or start % 4):
            errors.append(f"{where}: .init_array rows are words")
        if not excluded and row["source_file"] == "-":
            errors.append(f"{where}: counted row without a source file")
        if row["link"] == "linked" and row["status"] != "matched":
            errors.append(f"{where}: linked but not matched")
        evidence = [] if row["evidence"] == "-" else row["evidence"].split(",")
        if bool(evidence) != (row["status"] == "matched"):
            errors.append(f"{where}: evidence disagrees with status")
        errors += [f"{where}: unknown evidence unit {unit}" for unit in evidence if unit not in units]
    if sorted(seen) != sorted(DATA_SECTIONS):
        errors.append("the rows do not cover every data section in one run each")
    return errors


def fail(errors):
    if errors:
        raise ValueError("data catalogue:\n" + "\n".join(errors[:50]))


def check_tables():
    """The committed tables; returns the data rows."""
    rows = read_table(DATA_TABLE, HEADER)
    units = read_table(UNIT_TABLE, UNIT_HEADER)
    fail(row_errors(rows, CONFIG["units"]))
    sources = unit_sources(CONFIG["units"])
    if {row["unit"]: row["source_file"] for row in units} != sources or len(units) != len(sources):
        raise ValueError(f"{UNIT_TABLE} does not list every configured unit once with its source file")
    return rows


def derived_errors(rows, units, sources):
    """Rows whose status, evidence or link does not follow from the built units' pieces."""
    pieces = sorted((p.address, p.address + p.size, unit) for unit, (found, _) in units.items() for p in found)
    starts = [piece[0] for piece in pieces]
    longest = max((end - start for start, end, _ in pieces), default=0)
    by_source = defaultdict(list)
    for unit, source in sources.items():
        by_source[source].append(unit)
    errors = []
    for row in rows:
        if row["status"] == "excluded":
            continue
        start, size = int(row["address"], 16), int(row["size"])
        end, cursor, evidence = start + size, start, set()
        first = bisect.bisect_left(starts, start - longest)
        for low, high, unit in pieces[first:bisect.bisect_left(starts, end)]:
            if high > start:
                evidence.add(unit)
                if low <= cursor:
                    cursor = max(cursor, high)
        # Up to 3 trailing zero bytes to the next word are the row's padding (tools/data_catalogue.py).
        padded = start < cursor < end and end - cursor < 4 and end % 4 == 0
        matched = row["status"] == "matched"
        if matched and not (cursor >= end or padded) or not matched and cursor >= end:
            errors.append(f"{row['address']} {row['symbol']}: status {row['status']} does not follow from the build")
        if not matched:
            continue
        if row["evidence"] != ",".join(sorted(evidence)):
            errors.append(f"{row['address']} {row['symbol']}: evidence differs from the build")
        users = evidence if name_kind(row["symbol"]) in VAGUE_KINDS else by_source[row["source_file"]]
        imported = any(start <= value < end for unit in users for value, _ in units[unit][1])
        if imported != (row["link"] == "unlinked"):
            errors.append(f"{row['address']} {row['symbol']}: link {row['link']} does not follow from the build")
    return errors


def check_build(build_root=None):
    """Prove the committed tables from the units that were just built and verified."""
    rows = check_tables()
    sources = unit_sources(CONFIG["units"])
    units = collect_units(None, build_root)
    recorded = {row["unit"]: tuple(row.values()) for row in read_table(UNIT_TABLE, UNIT_HEADER)}
    fail([f"{unit}: placed data differs from the recorded digest" for unit in units
          if tuple(map(str, unit_row(unit, sources[unit], *units[unit]))) != recorded[unit]])
    fail(derived_errors(rows, units, sources))
    done = [row for row in rows if row["status"] == "matched"]
    print(f"Data catalogue: {len(rows)} rows follow from {len(units)} built units, {len(done)} matched, "
          f"{sum(row['link'] == 'linked' for row in done)} linked")
