"""Publish research catalogues and keep game-only README progress consistent."""

import csv
import re

from .catalogue import inventory, union_size, write_tsv
from .data_catalogue import DATA_SECTIONS
from .data_check import check_tables
from .evidence import load_evidence
from .project import BUILD, CONFIG, ROOT

TABLES = ("files.tsv", "symbols.tsv", "functions.tsv")
START = "<!-- progress:start -->"
END = "<!-- progress:end -->"
DATA_START = "<!-- data-progress:start -->"
DATA_END = "<!-- data-progress:end -->"


def matched_spans(evidence):
    spans = {}
    for unit, spec in CONFIG["units"].items():
        for name, symbol in spec["symbols"].items():
            record = evidence["symbols"][unit][name]
            if record["origin"] == "game" and symbol["kind"] == "code":
                spans[(int(symbol["address"], 0) & ~1, record["size"],
                       "thumb" if int(symbol["address"], 0) & 1 else "arm")] = spec["source"]
    return spans


def function_rows(rows, evidence):
    matches = matched_spans(evidence)
    for row in rows:
        game = row["area"] not in ("libraries", "unassigned") and not row["component"]
        row["origin"] = "game" if game else row["component"] or "unassigned"
        source = matches.get((int(row["address"], 0), int(row["size"]), row["isa"]), "") if game else ""
        row["status"] = "matched" if source else "pending" if game else "excluded"
        row["source_path"] = source
    return rows


def publish_catalogues(elf):
    inventory(elf, BUILD / "catalogue")
    evidence = load_evidence(ROOT / "config/android-arm-evidence.json")
    for name in TABLES:
        source = BUILD / "catalogue" / name
        target = ROOT / "config" / name
        if name == "functions.tsv":
            with source.open(encoding="utf-8", newline="") as stream:
                reader = csv.DictReader(stream, delimiter="\t")
                fields = reader.fieldnames + ["origin", "status", "source_path"]
                rows = function_rows(list(reader), evidence)
            write_tsv(target, fields, ([row[field] for field in fields] for row in rows))
        else:
            target.write_bytes(source.read_bytes())
    print("Published config/files.tsv, config/symbols.tsv and config/functions.tsv")


def check_catalogues(functions):
    with (ROOT / "config/symbols.tsv").open(encoding="utf-8", newline="") as stream:
        symbol_rows = list(csv.DictReader(stream, delimiter="\t"))
    symbols = {row["index"]: row for row in symbol_rows}
    if len(symbols) != len(symbol_rows):
        raise ValueError("duplicate symbol indices")
    with (ROOT / "config/files.tsv").open(encoding="utf-8", newline="") as stream:
        files = list(csv.DictReader(stream, delimiter="\t"))
    markers = {row["file_symbol_index"] for row in files}
    if len(markers) != len(files):
        raise ValueError("duplicate source-file marker indices")
    represented = set()
    extents = set()
    for row in functions:
        extent = (row["section_index"], row["address"], row["size"], row["isa"])
        if extent in extents:
            raise ValueError("duplicate function extents")
        extents.add(extent)
        for index in row["symbol_indices"].split(","):
            if index in represented or index not in symbols:
                raise ValueError("missing or duplicated function symbol index")
            represented.add(index)
            symbol = symbols[index]
            if (symbol["type"] != "2" or (int(symbol["value"], 0) & ~1) != int(row["address"], 0)
                    or symbol["size"] != row["size"] or symbol["isa"] != row["isa"]):
                raise ValueError("function extent disagrees with symbol map")
        if not set(filter(None, row["local_file_markers"].split(","))) <= markers:
            raise ValueError("function references an unknown source-file marker")
    expected = {index for index, row in symbols.items() if row["type"] == "2" and int(row["size"])}
    if represented != expected:
        raise ValueError("function catalogue does not preserve every sized function symbol")


def data_table(rows):
    """The README's data table: the stored sections, their total, and .bss by placement."""
    lines = ["| Data section | Objects | Bytes | Matched | Linked |", "| --- | ---: | ---: | ---: | ---: |"]
    counted = [row for row in rows if row["status"] != "excluded"]

    def line(label, members, bold=False):
        total = sum(int(row["size"]) for row in members)
        done = [sum(int(row["size"]) for row in members if row[column] == value)
                for column, value in (("status", "matched"), ("link", "linked"))]
        cells = [label, f"{len(members):,}", f"{total:,}", *(f"{100 * d / total if total else 0:.2f}%" for d in done)]
        return "| " + " | ".join(f"**{cell}**" if bold else cell for cell in cells) + " |"

    for section in DATA_SECTIONS:
        if section != ".bss":
            lines.append(line(f"`{section}`", [row for row in counted if row["section"] == section]))
    lines.append(line("stored data", [row for row in counted if row["section"] != ".bss"], bold=True))
    lines.append(line("`.bss` (placement only)", [row for row in counted if row["section"] == ".bss"]))
    return "\n".join(lines)


def replace_block(text, start, end, body):
    pattern = re.compile(re.escape(start) + r".*?" + re.escape(end), re.S)
    if len(pattern.findall(text)) != 1:
        raise ValueError(f"README must contain one generated block {start}")
    return pattern.sub(lambda _: f"{start}\n{body}\n{end}", text)


def progress(check=False):
    evidence = load_evidence(ROOT / "config/android-arm-evidence.json")
    path = ROOT / "config/functions.tsv"
    with path.open(encoding="utf-8", newline="") as stream:
        reader = csv.DictReader(stream, delimiter="\t")
        fields = reader.fieldnames
        original = list(reader)
    check_catalogues(original)
    expected = function_rows([dict(row) for row in original], evidence)
    game = [row for row in expected if row["origin"] == "game"]
    totals = evidence["inventory"]["game"]
    if len(game) != totals["total_functions"]:
        raise ValueError("game function catalogue count differs from retail evidence")
    spans = [(int(r["address"], 0), int(r["address"], 0) + int(r["size"])) for r in game]
    if union_size(spans) != totals["total_code"]:
        raise ValueError("game function byte coverage differs from retail evidence")
    matched = [row for row in game if row["status"] == "matched"]
    indexed_matches = {(int(row["address"], 0), int(row["size"]), row["isa"]) for row in matched}
    if indexed_matches != set(matched_spans(evidence)):
        raise ValueError("verified game symbols are missing from the function catalogue")

    lines = ["| Area | Functions | Code bytes | Matched |",
             "| --- | ---: | ---: | ---: |"]
    for area in sorted({r["area"] for r in game}):
        members = [r for r in game if r["area"] == area]
        size = union_size([(int(r["address"], 0), int(r["address"], 0) + int(r["size"])) for r in members])
        done = union_size([(int(r["address"], 0), int(r["address"], 0) + int(r["size"]))
                           for r in members if r["status"] == "matched"])
        percent = 100 * done / size if size else 0.0
        lines.append(f"| {area} | {len(members):,} | {size:,} | {percent:.2f}% |")
    done = union_size([(int(r["address"], 0), int(r["address"], 0) + int(r["size"])) for r in matched])
    percent = 100 * done / totals["total_code"] if totals["total_code"] else 0.0
    lines.append(f"| **total** | **{len(game):,}** | **{totals['total_code']:,}** | **{percent:.2f}%** |")
    readme = ROOT / "README.md"
    text = readme.read_text(encoding="utf-8")
    updated = replace_block(text, START, END, "\n".join(lines))
    updated = replace_block(updated, DATA_START, DATA_END, data_table(check_tables()))
    if check:
        if original != expected or text != updated:
            raise ValueError("progress is stale; run python -m tools progress")
    else:
        write_tsv(path, fields, ([row[field] for field in fields] for row in expected))
        readme.write_text(updated, encoding="utf-8", newline="\n")
    print(f"Game progress {'checked' if check else 'updated'}: {len(matched)}/{len(game)} functions, {done} code bytes")
