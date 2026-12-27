
"""Export the byte-verified coverage in objdiff report version 2.

Code comes from the verification records. Data comes from ``config/data.tsv`` (docs/DATA.md):
``total_data`` counts the stored bytes of every counted game row, ``.bss`` has no stored bytes and is
reported only in the ``bss`` category. ``complete_code`` is the code of the retail source files whose
functions are all matched, ``complete_data`` the stored data of the files whose rows, ``.bss``
included, are all linked. A unit is ``complete`` (objdiff's "linked") when both hold for its file.
"""

from collections import defaultdict
import csv
import os
import re
from pathlib import PurePosixPath
import shutil
import subprocess

from .project import BUILD, CONFIG, ROOT, write_json
from .attribution import AREA_BY_STEM, outer_scope, source_stem
from .data_check import check_tables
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
            "area": area, "functions": [], "total_code": 0, "matched_code": 0,
        })

    # A source whose verified extents span several gameplay areas (one retail
    # translation unit can hold more than one) reports each area's share
    # separately. Single-area sources keep their directory-based name.
    source_areas = {}
    for group in groups:
        for start, end in group["verification_spans"]["code"]:
            found = verified.get((start, end - start))
            if found:
                source_areas.setdefault(found[1], set()).add(group["area"])

    for group in groups:
        area = group["area"]
        source = group["source_file"]
        name = f"{area}/{source or '<unresolved-source>'}"
        pending = pending_unit(area, source)
        pending["total_code"] += group["total_code"]
        if len(group["functions"]) != group["total_functions"]:
            raise ValueError(f"{name}: incomplete function inventory")
        code_owners = {}
        for start, end in group["verification_spans"]["code"]:
            size = end - start
            key = (start, size)
            if key not in verified:
                continue
            if key in transferred:
                raise ValueError(f"{name}: duplicate verified code extent at {start:#x}")
            transferred.add(key)
            symbol, source_path = verified[key]
            display_path = PurePosixPath(source_path).relative_to("src/game")
            if source_path == WARMUP_FAMILY_SOURCE:
                # One compiled source supplies three functions in distinct game areas.
                entry = WARMUP_SYMBOLS.get(symbol)
                if (entry is None or WARMUP_REPORT_AREAS[symbol] != area
                        or (start, size) != (entry[1] & ~1, WARMUP_SIZE)):
                    raise ValueError(f"{source_path}: invalid shared report identity for {symbol}")
                display_path = PurePosixPath(area, display_path.name)
            elif len(source_areas.get(source_path, ())) > 1 and display_path.parts[0] != area:
                display_path = PurePosixPath(area, display_path.name)
            owner = owners.setdefault(display_path.as_posix(), {
                "area": area, "source_path": source_path, "functions": [], "total_code": 0, "matched_code": 0,
            })
            if owner["area"] != area or owner["source_path"] != source_path:
                raise ValueError(f"{source_path}: conflicting report categories")
            pending["total_code"] -= size
            owner["total_code"] += size
            owner["matched_code"] += size
            code_owners[key] = (owner, symbol)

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
        if code_owners or pending["total_code"] < 0:
            raise ValueError(f"{name}: verified spans disagree with inventory")

    if transferred != verified.keys():
        raise ValueError("verified symbols lack exact inventory extents")
    for name, unit in pending_units.items():
        if not (unit["functions"] or unit["total_code"]):
            continue
        # The open functions of a retail file belong to the unit of its reconstructed source.
        owner = owners.setdefault(name, unit)
        if owner is not unit:
            if owner["area"] != unit["area"]:
                raise ValueError(f"{name}: conflicting report categories")
            for key in ("functions", "total_code", "matched_code"):
                owner[key] += unit[key]
    units = [{"name": name, **unit} for name, unit in owners.items()]
    return sorted(units, key=lambda unit: unit["name"])


def attach_data(units, rows, sources, function_tus):
    """Give every counted data row to the unit of its retail source file, and decide completeness.

    *sources* maps a retail translation unit to its reconstructed source path, *function_tus* a
    function address to its retail translation unit. Returns the units, sorted by name."""
    by_name = {unit["name"]: unit for unit in units}
    by_path, files = {}, defaultdict(set)
    for unit in units:
        unit["data"] = []
        if "source_path" in unit:
            by_path.setdefault(unit["source_path"], unit)
        for function, _ in unit["functions"]:
            files[unit["name"]].add(function_tus.get(function["address"]) or PurePosixPath(unit["name"]).name)
    open_code, open_data = set(), set()
    for unit in units:
        for function, matched in unit["functions"]:
            if not matched:
                open_code.add(function_tus.get(function["address"]) or PurePosixPath(unit["name"]).name)
    for row in rows:
        if row["status"] == "excluded":
            continue
        source, path = row["source_file"], sources.get(row["source_file"])
        if row["link"] != "linked":
            open_data.add(source)
        unit = None
        if path:
            # A file that spans several areas keeps its data under the directory of its source.
            unit = by_name.get(path.removeprefix("src/game/")) or by_path.get(path)
        name = f"{row['area']}/{source}"
        unit = unit or by_name.get(name)
        if unit is None:
            unit = by_name[name] = {"name": name, "area": row["area"], "functions": [], "total_code": 0,
                                    "matched_code": 0, "data": [], **({"source_path": path} if path else {})}
        unit["data"].append(row)
        files[unit["name"]].add(source)
    for name, unit in by_name.items():
        # A file that is reported in several areas is finished only as a whole.
        unit["code_done"] = not files[name] & open_code
        unit["data_done"] = not files[name] & open_data
    return sorted(by_name.values(), key=lambda unit: unit["name"])


def row_bytes(rows, column="", value=""):
    return sum(int(row["size"]) for row in rows if not column or row[column] == value)


def section_reports(rows):
    """One report item for each retail data section that the unit has counted rows in."""
    sections = defaultdict(list)
    for row in rows:
        sections[row["section"]].append(row)
    result = []
    for name, members in sorted(sections.items(), key=lambda item: int(item[1][0]["address"], 16)):
        total = row_bytes(members)
        result.append({"name": name, "size": total,
                       "fuzzy_match_percent": 100 * row_bytes(members, "status", "matched") / total,
                       "metadata": {"virtual_address": int(members[0]["address"], 16)}})
    return result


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
        stored = [row for row in group["data"] if row["section"] != ".bss"]
        total_data, data = row_bytes(stored), row_bytes(stored, "status", "matched")
        complete_code = total_code if group["code_done"] else 0
        complete_data = total_data if group["data_done"] else 0
        complete = group["code_done"] and group["data_done"]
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
            "total_units": 1, "complete_units": int(complete),
            "complete_code": complete_code,
            "complete_code_percent": 100 * complete_code / total_code if total_code else 0,
            "complete_data": complete_data,
            "complete_data_percent": 100 * complete_data / total_data if total_data else 0,
        }
        metadata = {"complete": complete, "progress_categories": [group["area"]]}
        if "source_path" in group:
            metadata["source_path"] = group["source_path"]
        units.append({"name": group["name"], "measures": measures, "sections": section_reports(group["data"]),
                      "functions": functions, "metadata": metadata})
    return units


PERCENTAGES = (("matched_code", "total_code"), ("matched_data", "total_data"), ("complete_code", "total_code"),
               ("complete_data", "total_data"), ("matched_functions", "total_functions"))


def add_percentages(measures):
    for done, total in PERCENTAGES:
        if not 0 <= measures[done] <= measures[total]:
            raise ValueError(f"{done} exceeds {total}")
        measures[done + "_percent"] = 100 * measures[done] / measures[total] if measures[total] else 0.0
    if measures["complete_data"] > measures["matched_data"]:
        raise ValueError("complete_data exceeds matched_data")
    measures["fuzzy_match_percent"] = measures["matched_code_percent"]
    return measures


def total_measures(units):
    return add_percentages({key: sum(unit["measures"][key] for unit in units)
                            for key in units[0]["measures"] if not key.endswith("_percent")})


def category_reports(units, rows):
    categories = []
    for area in sorted({unit["metadata"]["progress_categories"][0] for unit in units}):
        members = [unit for unit in units if area in unit["metadata"]["progress_categories"]]
        categories.append({"id": area, "name": area, "measures": total_measures(members)})
    bss = [row for row in rows if row["section"] == ".bss" and row["status"] != "excluded"]
    if bss:
        # Uninitialized storage has no bytes to compare: placement only, never part of total_data.
        measures = dict.fromkeys((key for key in units[0]["measures"] if not key.endswith("_percent")), 0)
        measures.update(total_data=row_bytes(bss), matched_data=row_bytes(bss, "status", "matched"),
                        complete_data=row_bytes(bss, "link", "linked"))
        categories.append({"id": "bss", "name": "Uninitialized storage (.bss, placement only)",
                           "measures": add_percentages(measures)})
    return categories


def retail_functions():
    """Function address -> the retail translation unit that holds it."""
    with (ROOT / "config/tu.tsv").open(encoding="utf-8", newline="") as stream:
        return {int(row["address"], 16): row["tu"] for row in csv.DictReader(stream, delimiter="\t")}


def export(summary, records, out=BUILD, data_rows=None):
    data_rows = check_tables() if data_rows is None else data_rows
    total_code = summary["game"]["total_code"]
    total_functions = summary["game"]["total_functions"]
    verified = {}
    probes = 0
    occupied = []
    for unit, spec in CONFIG["units"].items():
        for name, entry in spec["symbols"].items():
            record = records[unit][name]
            if record["origin"] != "game":
                probes += entry["kind"] == "code"
                continue
            source_path = spec["source"]
            if not (ROOT / source_path).is_file():
                raise ValueError(f"{unit}: configured source file missing: {source_path}")
            if entry["kind"] != "code":
                continue        # config/data.tsv accounts for data
            start, size = int(entry["address"], 0) & ~1, record["size"]
            verified[(start, size)] = (name, source_path)
            occupied.append((start, start + size))
    occupied.sort()
    if any(right[0] < left[1] for left, right in zip(occupied, occupied[1:])):
        raise ValueError("overlapping verified code ranges")
    code = sum(end - start for start, end in occupied)
    sources = {spec["tu"]["name"]: spec["source"] for spec in CONFIG["units"].values() if spec.get("tu")}
    units = unit_reports(attach_data(source_units(summary["game"]["units"], verified), data_rows, sources,
                                     retail_functions()))
    measures = total_measures(units)
    stored = [row for row in data_rows if row["status"] != "excluded" and row["section"] != ".bss"]
    expected = {"total_code": total_code, "matched_code": code, "total_functions": total_functions,
                "matched_functions": len(occupied), "total_units": len(units),
                "total_data": row_bytes(stored), "matched_data": row_bytes(stored, "status", "matched")}
    for key, value in expected.items():
        if measures[key] != value:
            raise ValueError(f"unit totals disagree with game coverage for {key}")
    write_json(out / "report.json", {"version": 2, "measures": measures, "units": units,
                                     "categories": category_reports(units, data_rows)})
    linked = row_bytes(stored, "link", "linked")
    write_json(out / "progress.json", {
        **measures,
        "scope": "gameloft_game_only",
        "data_scope": "counted rows of config/data.tsv without .bss (docs/DATA.md)",
        "verified_probe_functions": probes,
        "linked_code_bytes": code,
        "linked_data_bytes": linked,
    })
    print(f"Verified {len(occupied)}/{total_functions} game functions, {code}/{total_code} code bytes, "
          f"{measures['matched_data']}/{measures['total_data']} data bytes ({linked} linked)")
    print(f"Fully linked: {measures['complete_units']}/{len(units)} units, {measures['complete_code']} code bytes, "
          f"{measures['complete_data']} data bytes")
