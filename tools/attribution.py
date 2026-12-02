"""Evidence-backed subsystem labels for the Miami Vindication symbol table."""

import bisect
import json
import re
from collections import defaultdict
from dataclasses import dataclass

from .elf import STB_LOCAL, STT_FILE
from .project import ROOT, address

RULES = json.loads((ROOT / "config/areas.json").read_text(encoding="utf-8"))
LIBRARY_BY_STEM = {}
for component, stems in RULES["library_sources"].items():
    for stem in stems:
        if stem in LIBRARY_BY_STEM:
            raise ValueError(f"duplicate library source stem: {stem}")
        LIBRARY_BY_STEM[stem] = component
AREA_BY_STEM = {}
for area, stems in RULES["areas"].items():
    for stem in stems:
        if stem in AREA_BY_STEM:
            raise ValueError(f"duplicate gameplay stem: {stem}")
        AREA_BY_STEM[stem] = area


def source_stem(source):
    return source.replace("\\", "/").rsplit("/", 1)[-1].rsplit(".", 1)[0]


def outer_scope(name):
    """Read the first explicit Itanium name component, including member thunks."""
    if not name.startswith("_Z"):
        return None
    body = name[2:]
    if body.startswith(("TV", "TI", "TS")):
        body = body[2:]
    if body.startswith(("Th", "Tv", "Tc")):
        match = re.search(r"_[NZ]", body)
        if not match:
            return None
        body = body[match.start() + 1:]
    if body.startswith("Z"):
        body = body[1:]
    if body.startswith("N"):
        body = body[1:].lstrip("rVK")
    if body.startswith("L"):
        body = body[1:]
    if body[:2] in ("St", "Sa", "Sb", "Ss", "Si", "So", "Sd"):
        return "std"
    match = re.match(r"(\d+)", body)
    if not match:
        return None
    length = int(match[1])
    begin = match.end()
    return body[begin:begin + length] if length and begin + length <= len(body) else None


@dataclass(frozen=True)
class Attribution:
    area: str = "unassigned"
    source_file: str = ""
    evidence: str = "no matching rule"
    component: str = ""


def attribute_symbols(elf):
    table = [symbol for symbol in elf.symbols if symbol.table == ".symtab"]
    manifest = defaultdict(set)
    local_files = defaultdict(set)
    current = None
    for symbol in table:
        if symbol.st_type == STT_FILE:
            current = symbol.name
            manifest[source_stem(current)].add(current)
        if (symbol.is_func or symbol.is_object) and symbol.st_bind == STB_LOCAL and current:
            key = (symbol.st_shndx, symbol.st_value, symbol.st_size)
            local_files[key].add(current)
    markers = defaultdict(lambda: defaultdict(set))
    current = None
    for symbol in table:
        if symbol.st_type == STT_FILE:
            current = symbol.name
        elif (current and symbol.st_bind == STB_LOCAL
              and re.fullmatch(r"\$[atd](?:\..*)?", symbol.name)):
            markers[symbol.st_shndx][symbol.st_value].add(current)
    marker_order = {section: sorted(locations) for section, locations in markers.items()}
    for symbol in table:
        if not symbol.is_func or not symbol.st_size:
            continue
        key = (symbol.st_shndx, symbol.st_value, symbol.st_size)
        positions = marker_order.get(symbol.st_shndx, [])
        start = address(symbol)
        begin = bisect.bisect_left(positions, start)
        end = bisect.bisect_left(positions, start + symbol.st_size)
        for position in positions[begin:end]:
            local_files[key].update(markers[symbol.st_shndx][position])
    result = {}
    for index, symbol in enumerate(table):
        if not (symbol.is_func or symbol.is_object):
            continue
        scope = outer_scope(symbol.name)
        key = (symbol.st_shndx, symbol.st_value, symbol.st_size)
        sources = local_files[key]
        source = next(iter(sources)) if len(sources) == 1 else ""
        component = RULES["library_scopes"].get(scope or symbol.name)
        if not component:
            component = next((library for prefix, library in RULES["library_c_prefixes"].items()
                              if (scope or symbol.name).startswith(prefix)), None)
        source_component = LIBRARY_BY_STEM.get(source_stem(source)) if source else None
        for rule in RULES.get("symbol_patterns", ()):
            if (not component and (rule["area"] == "libraries" or not source_component)
                    and re.search(rule["pattern"],
                                           symbol.name if rule.get("target") == "symbol"
                                           else scope or symbol.name)):
                result[index] = Attribution(rule["area"], source, rule["evidence"],
                                            rule.get("component", ""))
                break
        if index in result:
            continue
        if not component and source:
            component = source_component
        if component:
            evidence = f"component scope/prefix/source:{scope or symbol.name};{source}"
            result[index] = Attribution("libraries", source, evidence, component)
            continue
        if scope == "Data":
            match = re.match(r"_ZN[rVK]*4Data(\d+)", symbol.name)
            if match:
                start = match.end()
                typename = symbol.name[start:start + int(match[1])]
                rule = RULES.get("data_types", {}).get(typename)
                if rule:
                    result[index] = Attribution(rule["area"], source,
                                                rule["evidence"] + f":Data::{typename}")
                    continue
        scope_area = AREA_BY_STEM.get(scope)
        file_areas = {AREA_BY_STEM[source_stem(path)] for path in sources
                      if source_stem(path) in AREA_BY_STEM}
        if scope_area:
            evidence = f"symbol scope:{scope}"
            if file_areas and file_areas != {scope_area}:
                evidence += "; source-marker subsystem differs:" + ",".join(sorted(file_areas))
            if not sources and len(manifest.get(scope, ())) == 1:
                source = next(iter(manifest[scope]))
                evidence += "; source candidate from matching manifest stem"
            result[index] = Attribution(scope_area, source, evidence)
        elif len(file_areas) > 1:
            result[index] = Attribution(source_file=source,
                                        evidence="conflicting subsystem signals:" + ",".join(sorted(file_areas)))
        elif file_areas:
            area = next(iter(file_areas))
            evidence = "in-span mapping/local-alias source markers:" + ",".join(sorted(sources))
            result[index] = Attribution(area, source, evidence)
        else:
            result[index] = Attribution(source_file=source)
    return result
