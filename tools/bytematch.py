
"""Export the byte-verified coverage in objdiff report version 2."""

from collections import defaultdict
import os
import shutil
import subprocess

from .attribution import AREA_BY_STEM, source_stem
from .project import BUILD, CONFIG, write_json


def source_units(groups):
    """Keep every known source's fragments in one viewer unit.

    Function attribution describes the function's subsystem, which can differ
    from its containing source. The source-stem rules own viewer placement;
    unknown stems spanning multiple areas use a shared unit. Missing sources
    stay separate by area rather than becoming one invented source file.
    """
    sources = defaultdict(list)
    for group in groups:
        key = ("source", group["source_file"]) if group["source_file"] else ("area", group["area"])
        sources[key].append(group)
    result = []
    for fragments in sources.values():
        source = fragments[0]["source_file"]
        areas = {fragment["area"] for fragment in fragments}
        area = AREA_BY_STEM.get(source_stem(source)) if source else None
        area = area or (next(iter(areas)) if len(areas) == 1 else "shared")
        result.append({
            "name": f"{area}/{source or '<unresolved-source>'}",
            "area": area, "source_file": source,
            **{key: sum(fragment[key] for fragment in fragments)
               for key in ("total_code", "total_data", "total_functions")},
            "functions": sorted((function for fragment in fragments
                                 for function in fragment["functions"]),
                                key=lambda function: (function["address"], function["name"])),
            "verification_spans": {
                kind: [span for fragment in fragments for span in fragment["verification_spans"][kind]]
                for kind in ("code", "data")},
        })
    return sorted(result, key=lambda group: group["name"])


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


def unit_reports(summary, records):
    units = []
    groups = source_units(summary["game"]["units"])
    names = demangled_names(function["name"] for group in groups for function in group["functions"])
    for group in groups:
        verified = {}
        code = data = 0
        for unit, spec in CONFIG["units"].items():
            for name, entry in spec["symbols"].items():
                record = records[unit][name]
                if record["origin"] != "game":
                    continue
                kind = entry["kind"]
                start = int(entry["address"], 0) & (~1 if kind == "code" else -1)
                end = start + record["size"]
                if not any(a <= start and end <= b for a, b in group["verification_spans"][kind]):
                    continue
                if kind == "code":
                    code += record["size"]
                    verified[(start, record["size"])] = name
                else:
                    data += record["size"]
        total_code = group["total_code"]
        total_data = group["total_data"]
        count = group["total_functions"]
        functions = []
        for function in group["functions"]:
            name = verified.get((function["address"], function["size"]))
            functions.append({
                "name": name or function["name"], "size": function["size"],
                "fuzzy_match_percent": 100.0 if name else 0.0,
                "metadata": {"virtual_address": function["address"],
                             "demangled_name": names.get(name or function["name"], name or function["name"])},
            })
        if len(functions) != count:
            raise ValueError(f"{group['name']}: incomplete function inventory")
        measures = {
            "total_code": total_code, "matched_code": code,
            "matched_code_percent": 100 * code / total_code if total_code else 0,
            "fuzzy_match_percent": 100 * code / total_code if total_code else 0,
            "total_data": total_data, "matched_data": data,
            "matched_data_percent": 100 * data / total_data if total_data else 0,
            "total_functions": count, "matched_functions": len(verified),
            "matched_functions_percent": 100 * len(verified) / count if count else 0,
            "total_units": 1, "complete_units": 0,
            "complete_code": 0, "complete_code_percent": 0,
            "complete_data": 0, "complete_data_percent": 0,
        }
        metadata = {"complete": False, "progress_categories": [group["area"]]}
        if group["source_file"]:
            metadata["source_path"] = f"src/game/{group['area']}/{group['source_file']}"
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
    functions = []
    probes = 0
    occupied = {"code": [], "data": []}
    for unit, spec in CONFIG["units"].items():
        for name, entry in spec["symbols"].items():
            record = records[unit][name]
            if record["origin"] != "game":
                probes += entry["kind"] == "code"
                continue
            start = int(entry["address"], 0)
            if entry["kind"] == "code":
                start &= ~1
                functions.append({"name": name, "size": record["size"],
                                  "fuzzy_match_percent": 100.0,
                                  "metadata": {"virtual_address": start}})
            occupied[entry["kind"]].append((start, start + record["size"]))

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
    measures = {
        "total_code": total_code, "matched_code": code,
        "matched_code_percent": percentage(code, total_code),
        "fuzzy_match_percent": percentage(code, total_code),
        "total_data": total_data, "matched_data": data,
        "matched_data_percent": percentage(data, total_data),
        "total_functions": total_functions, "matched_functions": len(functions),
        "matched_functions_percent": percentage(len(functions), total_functions),
        "total_units": len(source_units(summary["game"]["units"])), "complete_units": 0,
        "complete_code": 0, "complete_code_percent": 0.0,
        "complete_data": 0, "complete_data_percent": 0.0,
    }
    units = unit_reports(summary, records)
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
    print(f"Verified {len(functions)}/{total_functions} game functions, "
          f"{code}/{total_code} code bytes, {data}/{total_data} data bytes")
