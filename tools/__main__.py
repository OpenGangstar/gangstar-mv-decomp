
"""Configure, build, inspect, and report on the Android target."""

import argparse
import json
import subprocess
import sys
from pathlib import Path
from zipfile import BadZipFile

from .build import asm_symbol, assemble_reference, link_object, prepare_targets, retail_records, tool, verify
from .bytematch import export
from .analyze import audit
from .workflow import publish_catalogues, progress
from .catalogue import inventory, split_sections
from .data_catalogue import check_generated, publish as publish_data
from .data_check import check_build
from .elf import ElfError
from .evidence import load_evidence, write_evidence
from .disasm import DEFAULT_OUTPUT, generate, matched_extents
from .project import (
    BASE, BUILD, ROOT, address, assert_relocation_free, load_retail, select, symbol_bytes, write_json,
)

EVIDENCE = ROOT / "config/android-arm-evidence.json"


def disassemble(elf, name, value):
    symbol = select(elf, name, value, kind="code")
    data = symbol_bytes(elf, symbol)
    # Materialize only the selected, hash-verified ELF, including for APK input.
    BUILD.mkdir(parents=True, exist_ok=True)
    original = BUILD / BASE.name
    original.write_bytes(elf.data)
    tool("objdump", "-d", f"--start-address={address(symbol)}",
         f"--stop-address={address(symbol) + len(data)}", original)


def fallback(elf, name, value):
    symbol = select(elf, name, value, kind="code")
    assert_relocation_free(elf, symbol)
    out = BUILD / "fallback" / f"{address(symbol):08x}"
    out.mkdir(parents=True, exist_ok=True)
    assembly = out / "function.s"
    assembly.write_text(asm_symbol(elf, symbol), encoding="ascii")
    obj = out / "function.o"
    assemble_reference(assembly, obj, "-march=armv7-a")
    section = elf.sections[symbol.st_shndx].name
    linked = link_object(obj, out / "function.elf", {f"{section}.{name}": address(symbol)})
    copy = select(linked, name, symbol.st_value, kind="code")
    if symbol_bytes(elf, symbol) != symbol_bytes(linked, copy):
        raise ValueError("linked fallback bytes differ")
    print(f"Assembly fallback at {out} (no decompilation credit)")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--baselib", type=Path, default=BASE, help="supported .so or APK")
    commands = parser.add_subparsers(dest="command", required=True)
    for command in ("configure", "build", "record", "ci", "analyze", "catalogue"):
        commands.add_parser(command)
    for command in ("disasm", "fallback"):
        sub = commands.add_parser(command)
        sub.add_argument("symbol")
        sub.add_argument("--address", type=lambda value: int(value, 0),
                         help="retail symbol value, including the Thumb bit")
    listings = commands.add_parser("disasm-all", help="write annotated per-function listings")
    listings.add_argument("--include-vendored", action="store_true",
                          help="also emit library and unresolved analysis listings")
    listings.add_argument("--asm-root", type=Path, default=DEFAULT_OUTPUT)
    listings.add_argument("--limit", type=int, default=0, help="maximum listings; zero means all")
    layout = commands.add_parser("tu-layout", help="write the retail TU of every game function")
    layout.add_argument("--check", action="store_true", help="fail if config/tu.tsv is stale")
    progress_parser = commands.add_parser("progress", help="update or check catalogued game progress")
    progress_parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    try:
        if args.command == "progress":
            progress(args.check)
            return 0
        if args.command in ("build", "record", "ci"):
            for filename in ("report.json", "progress.json"):
                (BUILD / filename).unlink(missing_ok=True)
        if args.command == "ci":
            evidence = load_evidence(EVIDENCE)
            verify(evidence["symbols"])
            check_build()
            export(evidence["inventory"], evidence["symbols"])
            return 0
        elf = load_retail(args.baselib)
        if args.command == "catalogue":
            publish_catalogues(elf)
        elif args.command == "analyze":
            output = BUILD / "analysis.json"
            write_json(output, audit(elf))
            print(f"Structural audit written to {output}")
        elif args.command == "tu-layout":
            from .tu_layout import run, summary
            stats = summary(run(elf, ROOT / "config/functions.tsv", ROOT / "config/tu.tsv", args.check,
                                    ROOT / "config/tu-data.tsv"))
            print(json.dumps(stats, indent=2))
        elif args.command == "disasm-all":
            matched = frozenset()
            if args.asm_root.resolve() == DEFAULT_OUTPUT.resolve():
                with (ROOT / "config/functions.tsv").open(encoding="utf-8", newline="") as stream:
                    matched = matched_extents(stream)
            generate(elf, args.asm_root, args.limit, args.include_vendored, matched)
        elif args.command == "disasm":
            disassemble(elf, args.symbol, args.address)
        elif args.command == "fallback":
            fallback(elf, args.symbol, args.address)
        else:
            summary = inventory(elf, BUILD / "catalogue")
            split_sections(elf, BUILD / "sections")
            records = retail_records(elf)
            prepare_targets(elf)
            if args.command != "configure":
                from .tu_rules import record_digests, table_digests
                # got-tools-v3.7: record proves tu.tsv/tu-data.tsv against retail and pins their
                # digests, which build and check_repository compare without re-deriving them.
                layout = record_digests(elf, ROOT) if args.command == "record" else table_digests(ROOT)
                evidence = {"inventory": summary, "symbols": records, "tu_layout": layout}
                if args.command == "build" and evidence != load_evidence(EVIDENCE):
                    raise ValueError("retail evidence differs; review with the record command")
                verify(records, retail=elf)
                if args.command == "record":
                    write_evidence(EVIDENCE, evidence)
                    publish_data(elf)
                else:
                    check_generated(elf)
                export(summary, records)
    except (BadZipFile, ElfError, OSError, ValueError, subprocess.CalledProcessError) as error:
        print(f"error: {error}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
