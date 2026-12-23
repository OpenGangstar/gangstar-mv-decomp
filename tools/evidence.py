"""Reading and writing config/android-arm-evidence.json.

In memory every symbol has a complete record. Most generic GOT record fields (external bindings,
globals, COMDAT referrers and so on) describe the whole unit, so on disk a container value that is
equal in every record of a unit is written once, under ``unit_fields``:

    {"inventory": ..., "symbols": {unit: {symbol: record}}, "unit_fields": {unit: {field: value}}}

``unpack`` restores the complete records, so no consumer or check sees a difference, and it still
reads files written before ``unit_fields`` existed. Always go through ``load_evidence``.
"""

import json
from pathlib import Path

from .project import write_json


def pack(evidence):
    """The on-disk form of *evidence* (which is left unchanged)."""
    if "unit_fields" in evidence:
        raise ValueError("evidence is already packed")
    symbols, unit_fields = {}, {}
    for unit, records in evidence["symbols"].items():
        rows = list(records.values())
        shared = {}
        if len(rows) > 1:
            shared = {field: value for field, value in rows[0].items()
                      if isinstance(value, (dict, list)) and all(
                          field in row and (row[field] is value or same(row[field], value)) for row in rows[1:])}
        if shared:
            unit_fields[unit] = shared
        symbols[unit] = {name: {field: value for field, value in record.items() if field not in shared}
                         for name, record in records.items()}
    return {**evidence, "symbols": symbols, "unit_fields": unit_fields}


def same(left, right):
    """Equal as JSON: Python's == also equates 1, 1.0 and True."""
    return json.dumps(left, sort_keys=True) == json.dumps(right, sort_keys=True)


def unpack(packed):
    """Complete per-symbol records from the on-disk form."""
    unit_fields = packed.get("unit_fields", {})
    symbols = packed.get("symbols", {})
    if set(unit_fields) - set(symbols):
        raise ValueError("evidence unit_fields names an unrecorded unit")
    expanded = {}
    for unit, records in symbols.items():
        shared = unit_fields.get(unit, {})
        for name, record in records.items():
            if set(record) & set(shared):
                raise ValueError(f"{unit}/{name}: evidence repeats a unit field")
        expanded[unit] = {name: {**record, **shared} for name, record in records.items()}
    result = {key: value for key, value in packed.items() if key != "unit_fields"}
    if "symbols" in packed:
        result["symbols"] = expanded
    return result


def load_evidence(path):
    return unpack(json.loads(Path(path).read_text(encoding="utf-8")))


def write_evidence(path, evidence):
    write_json(Path(path), pack(evidence))
