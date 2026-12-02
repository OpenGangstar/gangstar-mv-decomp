
"""Export the byte-verified coverage in objdiff report version 2."""

from .project import BUILD, CONFIG, write_json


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
        "total_units": 1, "complete_units": 0,
        "complete_code": 0, "complete_code_percent": 0.0,
        "complete_data": 0, "complete_data_percent": 0.0,
    }
    # This coverage bucket carries the classified game denominator until units can
    # be attributed. It is not a claim that the ELF is one compilation unit.
    report = {
        "version": 2, "measures": measures,
        "units": [{
            "name": "Gameloft game-code coverage",
            "measures": measures, "functions": functions,
            "metadata": {"complete": False},
        }],
        "categories": [],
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
