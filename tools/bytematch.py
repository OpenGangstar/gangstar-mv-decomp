
"""Export the byte-verified coverage in objdiff report version 2."""

import csv
import os
import re
from pathlib import PurePosixPath
import shutil
import subprocess

from .project import BUILD, CONFIG, ROOT, write_json
from .attribution import AREA_BY_STEM, outer_scope, source_stem
from .warmup_family import REPORT_AREAS as WARMUP_REPORT_AREAS
from .warmup_family import SELECTED as WARMUP_SYMBOLS, SIZE as WARMUP_SIZE, SOURCE as WARMUP_FAMILY_SOURCE


def member_sources():
    """Unique game C++ manifest candidates for class-based viewer placement."""
    candidates = {}
    with (ROOT / "config/files.tsv").open(encoding="utf-8", newline="") as stream:
        for row in csv.DictReader(stream, delimiter="\t"):
            source = row["name"]
            stem = source_stem(source)
            if source.endswith(".cpp") and stem in AREA_BY_STEM:
                candidates.setdefault(stem, set()).add(source)
    return {scope: next(iter(paths)) for scope, paths in candidates.items() if len(paths) == 1}


def source_units(groups, verified):
    """Project verified extents into configured source units."""
    pending_units = {}
    owners = {}
    transferred = set()
    candidates = member_sources()
    # A thunk can have no in-span file marker even when its exact target has
    # one. Use the method identity, not the class: different methods of one
    # class can legitimately be emitted in different translation units.
    method_sources = {}
    for group in groups:
        if group["source_file"]:
            for function in group["functions"]:
                method_sources.setdefault(function["name"], set()).add(group["source_file"])

    def pending_unit(area, source):
        return pending_units.setdefault(f"{area}/{source or '<unresolved-source>'}", {
            "area": area, "functions": [], "total_code": 0, "total_data": 0,
            "matched_code": 0, "matched_data": 0,
        })

    # A source whose verified extents span several gameplay areas (one retail
    # translation unit can hold more than one) reports each area's share
    # separately. Single-area sources keep their directory-based name.
    source_areas = {}
    for group in groups:
        for kind in ("code", "data"):
            for start, end in group["verification_spans"][kind]:
                found = verified.get((kind, start, end - start))
                if found:
                    source_areas.setdefault(found[1], set()).add(group["area"])

    for group in groups:
        area = group["area"]
        source = group["source_file"]
        name = f"{area}/{source or '<unresolved-source>'}"
        pending = pending_unit(area, source)
        pending["total_code"] += group["total_code"]
        pending["total_data"] += group["total_data"]
        if len(group["functions"]) != group["total_functions"]:
            raise ValueError(f"{name}: incomplete function inventory")
        code_owners = {}
        for kind in ("code", "data"):
            for start, end in group["verification_spans"][kind]:
                size = end - start
                key = (kind, start, size)
                if key not in verified:
                    continue
                if key in transferred:
                    raise ValueError(f"{name}: duplicate verified {kind} extent at {start:#x}")
                transferred.add(key)
                symbol, source_path = verified[key]
                display_path = PurePosixPath(source_path).relative_to("src/game")
                if source_path == WARMUP_FAMILY_SOURCE:
                    # One compiled source supplies three functions in distinct game areas.
                    entry = WARMUP_SYMBOLS.get(symbol)
                    if (entry is None or WARMUP_REPORT_AREAS[symbol] != area
                            or kind != "code" or (start, size) != (entry[1] & ~1, WARMUP_SIZE)):
                        raise ValueError(f"{source_path}: invalid shared report identity for {symbol}")
                    display_path = PurePosixPath(area, display_path.name)
                elif len(source_areas.get(source_path, ())) > 1 and display_path.parts[0] != area:
                    display_path = PurePosixPath(area, display_path.name)
                owner_key = display_path.as_posix()
                owner = owners.setdefault(owner_key, {
                    "area": area, "source_path": source_path, "functions": [],
                    "total_code": 0, "total_data": 0, "matched_code": 0, "matched_data": 0,
                })
                if owner["area"] != area or owner["source_path"] != source_path:
                    raise ValueError(f"{source_path}: conflicting report categories")
                pending[f"total_{kind}"] -= size
                owner[f"total_{kind}"] += size
                owner[f"matched_{kind}"] += size
                if kind == "code":
                    code_owners[(start, size)] = (owner, symbol)

        for function in group["functions"]:
            key = (function["address"], function["size"])
            ownership = code_owners.pop(key, None)
            if ownership:
                owner, symbol = ownership
                owner["functions"].append(({**function, "name": symbol}, True))
            else:
                symbol = function["name"]
                # WCH groups named members by matching manifest class files.
                # Keep file-scope helpers and enclosing-function local names
                # with their emission evidence, rather than guessing a class.
                member = symbol.startswith(("_ZN", "_ZTh", "_ZTv", "_ZTc"))
                target = candidates.get(outer_scope(symbol)) if member else None
                if not target and not source:
                    thunk = re.fullmatch(r"_ZT(?:h[n0-9]+_|v[n0-9]+_[n0-9]+_)(N.+)", symbol)
                    sources = method_sources.get("_Z" + thunk[1], set()) if thunk else set()
                    if len(sources) == 1:
                        target = next(iter(sources))
                destination = pending_unit(area, target or source)
                if destination is not pending:
                    pending["total_code"] -= function["size"]
                    destination["total_code"] += function["size"]
                destination["functions"].append((function, False))
        if code_owners or pending["total_code"] < 0 or pending["total_data"] < 0:
            raise ValueError(f"{name}: verified spans disagree with inventory")

    if transferred != verified.keys():
        raise ValueError("verified symbols lack exact inventory extents")
    for name, unit in pending_units.items():
        if not (unit["functions"] or unit["total_code"] or unit["total_data"]):
            continue
        # The open functions and data of a retail file belong to the unit of its reconstructed source.
        owner = owners.setdefault(name, unit)
        if owner is not unit:
            if owner["area"] != unit["area"]:
                raise ValueError(f"{name}: conflicting report categories")
            for key in ("functions", "total_code", "total_data", "matched_code", "matched_data"):
                owner[key] += unit[key]
    units = [{"name": name, **unit} for name, unit in owners.items()]
    return sorted(units, key=lambda unit: unit["name"])


def demangled_names(names):
    names = sorted(set(names))
    command = (shutil.which(os.environ.get("ARM_PREFIX", "arm-eabi-") + "c++filt")
               or shutil.which("c++filt"))
    if not command or not names:
        return dict(zip(names, names))
    output = subprocess.run([command, "-n"], input="\n".join(names) + "\n",
                            capture_output=True, text=True, check=True).stdout.splitlines()
    if len(output) != len(names):
        raise ValueError("demangler returned an unexpected number of names")
    return dict(zip(names, output))


def unit_reports(groups):
    units = []
    names = demangled_names(function["name"] for group in groups for function, _ in group["functions"])
    for group in groups:
        total_code, code = group["total_code"], group["matched_code"]
        total_data, data = group["total_data"], group["matched_data"]
        count = len(group["functions"])
        matched = sum(verified for _, verified in group["functions"])
        functions = [
            {
                "name": function["name"], "size": function["size"],
                "fuzzy_match_percent": 100.0 if verified else 0.0,
                "metadata": {"virtual_address": function["address"],
                             "demangled_name": names[function["name"]]},
            }
            for function, verified in sorted(group["functions"], key=lambda row: (row[0]["address"], row[0]["name"]))
        ]
        measures = {
            "total_code": total_code, "matched_code": code,
            "matched_code_percent": 100 * code / total_code if total_code else 0,
            "fuzzy_match_percent": 100 * code / total_code if total_code else 0,
            "total_data": total_data, "matched_data": data,
            "matched_data_percent": 100 * data / total_data if total_data else 0,
            "total_functions": count, "matched_functions": matched,
            "matched_functions_percent": 100 * matched / count if count else 0,
            "total_units": 1, "complete_units": 0,
            "complete_code": 0, "complete_code_percent": 0,
            "complete_data": 0, "complete_data_percent": 0,
        }
        metadata = {"complete": False, "progress_categories": [group["area"]]}
        if "source_path" in group:
            metadata["source_path"] = group["source_path"]
        units.append({"name": group["name"], "measures": measures,
                      "functions": functions, "metadata": metadata})
    return units


def category_reports(units):
    categories = []
    for area in sorted({unit["metadata"]["progress_categories"][0] for unit in units}):
        members = [unit for unit in units if area in unit["metadata"]["progress_categories"]]
        measures = {
            key: sum(unit["measures"][key] for unit in members)
            for key in members[0]["measures"] if not key.endswith("_percent")
        }
        for kind in ("code", "data", "functions"):
            total = measures["total_" + kind]
            measures["matched_" + kind + "_percent"] = (
                100 * measures["matched_" + kind] / total if total else 0.0
            )
        measures["fuzzy_match_percent"] = measures["matched_code_percent"]
        measures["complete_code_percent"] = measures["complete_data_percent"] = 0.0
        categories.append({"id": area, "name": area, "measures": measures})
    return categories


def export(summary, records, out=BUILD):
    total_code = summary["game"]["total_code"]
    total_data = summary["game"]["total_data"]
    total_functions = summary["game"]["total_functions"]
    verified = {}
    probes = 0
    occupied = {"code": [], "data": []}
    for unit, spec in CONFIG["units"].items():
        for name, entry in spec["symbols"].items():
            record = records[unit][name]
            if record["origin"] != "game":
                probes += entry["kind"] == "code"
                continue
            start = int(entry["address"], 0)
            kind = entry["kind"]
            if kind == "code":
                start &= ~1
            size = record["size"]
            source_path = spec["source"]
            if not (ROOT / source_path).is_file():
                raise ValueError(f"{unit}: configured source file missing: {source_path}")
            verified[(kind, start, size)] = (name, source_path)
            occupied[kind].append((start, start + size))

    def verified_bytes(kind):
        seen_end = 0
        total = 0
        for start, end in sorted(occupied[kind]):
            if start < seen_end:
                raise ValueError(f"overlapping verified {kind} ranges")
            total += end - start
            seen_end = end
        return total

    def percentage(done, total):
        if not 0 <= done <= total:
            raise ValueError("verified coverage exceeds inventory")
        return 100 * done / total if total else 0.0

    code, data = verified_bytes("code"), verified_bytes("data")
    units = unit_reports(source_units(summary["game"]["units"], verified))
    matched_functions = len(occupied["code"])
    measures = {
        "total_code": total_code, "matched_code": code,
        "matched_code_percent": percentage(code, total_code),
        "fuzzy_match_percent": percentage(code, total_code),
        "total_data": total_data, "matched_data": data,
        "matched_data_percent": percentage(data, total_data),
        "total_functions": total_functions, "matched_functions": matched_functions,
        "matched_functions_percent": percentage(matched_functions, total_functions),
        "total_units": len(units), "complete_units": 0,
        "complete_code": 0, "complete_code_percent": 0.0,
        "complete_data": 0, "complete_data_percent": 0.0,
    }
    for key in ("total_code", "total_data", "total_functions", "matched_code",
                "matched_data", "matched_functions", "total_units"):
        if sum(unit["measures"][key] for unit in units) != measures[key]:
            raise ValueError(f"unit totals disagree with game coverage for {key}")
    report = {
        "version": 2, "measures": measures,
        "units": units,
        "categories": category_reports(units),
    }
    write_json(out / "report.json", report)
    write_json(out / "progress.json", {
        **measures,
        "scope": "gameloft_game_only",
        "data_scope": summary["game"]["data_scope"],
        "unattributed_stored_data_bytes": summary["game"]["unattributed_stored_data_bytes"],
        "verified_probe_functions": probes,
        "linked_code_bytes": code,
        "linked_data_bytes": data,
    })
    print(f"Verified {matched_functions}/{total_functions} game functions, "
          f"{code}/{total_code} code bytes, {data}/{total_data} data bytes")
