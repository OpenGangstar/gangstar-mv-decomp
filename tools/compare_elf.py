"""Compare sized function spans in two local ARM shared libraries."""

import argparse
import json
import re
import subprocess
from collections import Counter, defaultdict
from dataclasses import dataclass
from pathlib import Path

from .branch_fingerprint import populate
from .elf import EM_ARM, ET_DYN, ElfError, ElfFile
from .instruction_shape import annotate
from .project import digest, symbol_bytes


@dataclass
class Function:
    section: int
    address: int
    size: int
    isa: str
    sha256: str
    symbols: list[str]
    branch_sha256: str | None = None
    branch_edges: list[dict] | None = None


def read_functions(path, expected_sha256, symbol_table=".symtab"):
    data = path.read_bytes()
    sha256 = digest(data)
    if sha256 != expected_sha256.lower():
        raise ValueError(f"{path.name}: SHA-256 mismatch: {sha256}")
    elf = ElfFile.parse(str(path), data)
    if elf.e_machine != EM_ARM or elf.e_type != ET_DYN:
        raise ValueError(f"{path.name}: expected an ARM shared library")
    spans = {}
    for symbol in elf.defined_symbols(symbol_table):
        if (not symbol.is_func or not symbol.st_size
                or not 0 < symbol.st_shndx < len(elf.sections)
                or not elf.sections[symbol.st_shndx].is_exec):
            continue
        key = (symbol.st_shndx, symbol.st_value, symbol.st_size)
        if key not in spans:
            spans[key] = Function(
                *key, "thumb" if symbol.is_thumb else "arm",
                digest(symbol_bytes(elf, symbol)), [],
            )
        if symbol.name and symbol.name not in spans[key].symbols:
            spans[key].symbols.append(symbol.name)
    if not spans:
        raise ValueError(f"{path.name}: no sized executable functions in {symbol_table}")
    functions = [spans[key] for key in sorted(spans)]
    for function in functions:
        function.symbols.sort()
    return {
        "file": path.name,
        "sha256": sha256,
        "eabi": elf.e_flags >> 24,
        "symbol_table": symbol_table,
        "function_modes": dict(Counter(function.isa for function in functions)),
    }, functions, elf


def normalize_namespace(name, aliases):
    # Match complete namespace tokens, including those in parameter types.
    return re.sub(
        r"[A-Za-z_]\w*(?=::)",
        lambda match: aliases.get(match[0], match[0]),
        name,
    )


def demangle(names, command, aliases):
    names = sorted(set(names))
    if not names:
        return {}
    # c++filt scans prose in stdin mode. Isolate compiler clone suffixes
    # ourselves so that distinct clones retain distinct comparison names.
    bases = [name.split(".", 1)[0] if name.startswith("_Z") else name for name in names]
    decoded = subprocess.run(
        [command, "-n"], input="\n".join(bases) + "\n",
        capture_output=True, text=True, encoding="utf-8", check=True,
    ).stdout.splitlines()
    if len(decoded) != len(names):
        raise ValueError("demangler returned an unexpected number of names")
    return {
        name: (text + name[len(base):], normalize_namespace(text, aliases) + name[len(base):])
        for name, base, text in zip(names, bases, decoded)
    }


def branch_conflicts(source, target):
    source_offsets = {edge["offset"]: edge["aliases"] for edge in source.branch_edges or ()}
    return [edge["offset"] for edge in target.branch_edges or ()
            if edge["offset"] in source_offsets
            and set(edge["aliases"]).isdisjoint(source_offsets[edge["offset"]])]


def compare(source, target, names):
    by_bytes = defaultdict(set)
    by_name = defaultdict(set)
    by_branches = defaultdict(set)
    for index, function in enumerate(source):
        by_bytes[function.isa, function.size, function.sha256].add(index)
        if function.branch_sha256:
            by_branches[function.isa, function.size, function.branch_sha256].add(index)
        for symbol in function.symbols:
            by_name[names[symbol][1]].add(index)

    for index, function in enumerate(target):
        exact = by_bytes.get((function.isa, function.size, function.sha256), set())
        branches = by_branches.get((function.isa, function.size, function.branch_sha256), set())
        named = set()
        for symbol in function.symbols:
            named.update(by_name.get(names[symbol][1], ()))
        corroborated = exact & named
        if corroborated:
            candidates, evidence = corroborated, "bytes_and_symbol"
        elif exact and named:
            candidates, evidence = exact | named, "conflicting_bytes_and_symbol"
        elif exact:
            candidates, evidence = exact, "bytes"
        elif branches & named:
            candidates, evidence = branches & named, "branches_and_symbol"
        elif branches and named:
            candidates, evidence = branches | named, "conflicting_branches_and_symbol"
        elif branches:
            candidates, evidence = branches, "branches"
        else:
            candidates, evidence = named, "symbol" if named else "none"
        classification = {"bytes_and_symbol": "exact", "bytes": "exact",
                          "branches_and_symbol": "branch_normalized", "branches": "branch_normalized",
                          "symbol": "symbol", "none": "unique"}.get(evidence, "ambiguous")
        if len(candidates) > 1:
            classification = "ambiguous"
        row = {"target": index, "classification": classification, "evidence": evidence,
               "source_candidates": sorted(candidates)}
        if classification == "exact":
            conflicts = branch_conflicts(source[row["source_candidates"][0]], function)
            if conflicts:
                row["branch_destination_conflicts"] = conflicts
        yield row


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("target", type=Path)
    parser.add_argument("--source-sha256", required=True)
    parser.add_argument("--target-sha256", required=True)
    for side in ("source", "target"):
        parser.add_argument(f"--{side}-symbol-table", choices=(".symtab", ".dynsym"),
                            default=".symtab", help=f"{side} function inventory (default: .symtab)")
    parser.add_argument("--namespace-alias", action="append", default=[], metavar="OLD=NEW")
    parser.add_argument("--demangler", default="c++filt")
    parser.add_argument("--normalize-branches", action="store_true")
    parser.add_argument("--instruction-shape", action="store_true")
    parser.add_argument("--similarity-threshold", type=float, default=0.85)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    if not 0 < args.similarity_threshold <= 1:
        parser.error("--similarity-threshold must be in (0, 1]")
    try:
        aliases = {}
        for alias in args.namespace_alias:
            old, separator, new = alias.partition("=")
            if not separator or not all(re.fullmatch(r"[A-Za-z_]\w*", token) for token in (old, new)):
                raise ValueError(f"expected namespace OLD=NEW, got {alias!r}")
            if old in aliases and aliases[old] != new:
                raise ValueError(f"conflicting aliases for {old}")
            aliases[old] = new
        source_info, source, source_elf = read_functions(
            args.source, args.source_sha256, args.source_symbol_table,
        )
        target_info, target, target_elf = read_functions(
            args.target, args.target_sha256, args.target_symbol_table,
        )
        names = demangle((symbol for group in (source, target) for function in group
                          for symbol in function.symbols), args.demangler, aliases)
        if args.normalize_branches:
            populate(source_elf, source, names)
            populate(target_elf, target, names)
        rows = list(compare(source, target, names))
        shape_settings = None
        if args.instruction_shape:
            version = annotate(rows, source_elf, source, target_elf, target,
                               args.similarity_threshold)
            shape_settings = {"capstone": version, "threshold": args.similarity_threshold}
        counts = Counter(row["classification"] for row in rows)
        report = {
            "schema_version": 2,
            "namespace_aliases": aliases,
            "normalize_branches": args.normalize_branches,
            "instruction_shape": shape_settings,
            "source": source_info,
            "target": target_info,
            "summary": dict(counts),
            "names": names,
            "source_functions": [vars(function) for function in source],
            "target_functions": [vars(function) for function in target],
            "comparisons": rows,
        }
        # Exclusive creation protects input binaries and prior reports.
        args.output.parent.mkdir(parents=True, exist_ok=True)
        with args.output.open("x", encoding="utf-8", newline="\n") as handle:
            json.dump(report, handle, separators=(",", ":"))
            handle.write("\n")
    except (ElfError, OSError, ValueError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"error: {error}\n")
    print(", ".join(f"{key}={value}" for key, value in sorted(counts.items())))


if __name__ == "__main__":
    main()
