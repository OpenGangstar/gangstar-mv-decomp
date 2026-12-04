"""Build and replay the dedicated, fully pinned Statistics constructor context."""

import json
import os
from pathlib import Path
import re
import shutil
from tempfile import TemporaryDirectory, mkdtemp

from . import retail_got
from .elf import ElfFile, EM_ARM, ET_DYN, Symbol, SHN_ABS
from .project import ROOT, digest, select, symbol_bytes
from .statistics_constructor_calls import (
    CONTEXT_PATH, EXTERNAL_FUNCTIONS, MODE, PROFILE, REQUIRED_FLAGS, SELECTED,
    SOURCE_PATH, STRINGS, UNIT, VTABLE, validate_object,
)
from .thumb_calls import retail_bindings

BASE_PATH = "config/android-arm-got-context.json"
BASE_SHA = "baab7b462d46aa05c8fc2a81a9ea1c1a290045db199c8d177d6d806ac5672a80"
SOURCE_SHA = "bfb4fcecfda5f96f1f6b0d0be2ab4d43f7e8ec45cca1ddf54c59dafb62b498c5"
CONTEXT_SHA = "7637d39b04520f7c6368c74b9e0d50740fb66524e0ead4ffb7f381a2c414046f"
OBJECT_SHA = "e321031e19dbd379029e788bb7b4fecc694cbbd621d8d2cb09d7155e34b5553f"
SELECTED_OBJ = "../statistics-constructors.o"
TABLE_INPUT = ".data.rel.ro.statistics_vtable"
ZERO = {"code_bytes": 0, "data_bytes": 0, "complete_units": 0}
COMMON = ("got", "plt", "global_references", "plt_imports", "imports")
COUNTERPARTS = ((12196, ["_ZN10AnimObjectC2Ev", "0x36306d", 44, 1, 2, 0, False]),
                (17045, ["_ZN10AnimObjectC1Ev", "0x363041", 44, 1, 2, 0, False]))
VIRTUALS = ("_ZNK10MenuWidget8AutoHideEv", "_ZN7Widgets10Statistics4ShowEv", "_ZN10MenuWidget4HideEb",
            "_ZN7Widgets10Statistics6EnableEv", "_ZN7Widgets10Statistics7DisableEv",
            "_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE", "_ZN7Widgets10Statistics18UpdateLocalizationEv")


def check(condition, message):
    if not condition:
        raise ValueError(message)


def canonical_sha(item):
    return digest(json.dumps(item, sort_keys=True, separators=(",", ":"), ensure_ascii=True).encode("ascii"))


def read_record(root=ROOT):
    raw = (root / CONTEXT_PATH).read_bytes()
    check(digest(raw) == CONTEXT_SHA and b"\r" not in raw, "Statistics context record bytes differ")
    record = json.loads(raw)
    check(record["schema_version"] == 1 and record["profile"] == PROFILE and record["credit"] == ZERO
          and record["selected_object"] == {"name": UNIT + ".o", "sha256": OBJECT_SHA, "definitions": list(SELECTED)}
          and record["anchor_base_sha256"] == BASE_SHA and record["virtuals"] == list(VIRTUALS), "Statistics context record schema differs")
    return record


def validate_spec(spec, root=ROOT):
    record = read_record(root)
    expected = {
        "source": SOURCE_PATH, "flags": list(REQUIRED_FLAGS),
        "symbols": {name: {"kind": "code", "address": addr} for name, addr in SELECTED.items()},
        "external_functions": EXTERNAL_FUNCTIONS, "external_globals": record["external_globals"],
        "verification_mode": MODE, "context": CONTEXT_PATH, "context_sha256": CONTEXT_SHA,
    }
    check(canonical_sha(spec) == canonical_sha(expected) and tuple(spec.get("symbols", ())) == tuple(SELECTED),
          "Statistics closed caller, source, flags or storage configuration differs")
    return record


def validate_unit_record(spec, runtime, record):
    expected = {"verification": "got_linked_code", "external_functions": EXTERNAL_FUNCTIONS,
                "external_globals": record["external_globals"], "context_sha256": spec["context_sha256"],
                "context_profile": PROFILE, "origin": "game", "section": ".text", "size": 100}
    check(set(runtime) == set(expected) | {"sha256"}
          and all(canonical_sha(runtime.get(key)) == canonical_sha(value) for key, value in expected.items())
          and runtime["sha256"] in {scope["sha256"] for scope in record["selected"].values()},
          "Statistics unit evidence requires exact typed replay metadata")
    return EXTERNAL_FUNCTIONS


def expand(record, root=ROOT):
    raw = (root / BASE_PATH).read_bytes()
    check(digest(raw) == BASE_SHA, "Original AnimObject context anchor bytes differ")
    base = json.loads(raw)
    check(base["retail"] == record["retail"] and base["context_symbol_fields"] == retail_got.SYMBOL_FIELDS
          and base["dsos"] == record["dsos"], "Statistics shared context records disagree")
    rows = [row for row in base["context_symbols"] if row[0] not in SELECTED]
    check(len(rows) == len(base["context_symbols"]) - 2, "Missing selected rows in prior declaration inventory")
    for index, row in COUNTERPARTS:
        rows.insert(index, row)
    check(canonical_sha(rows) == record["declarations_sha256"], "Statistics declaration order differs")
    return {**{key: base[key] for key in COMMON}, "context_symbols": rows,
            "context_symbol_fields": retail_got.SYMBOL_FIELDS, "virtuals": list(VIRTUALS),
            "selected": record["selected"], "external_globals": record["external_globals"],
            "vtable": record["vtable"], "native_bindings": EXTERNAL_FUNCTIONS, "credit": ZERO}


def placements(record):
    rows = [{"output": f".statistics_c{idx}", "input": ".text." + name, "owner": SELECTED_OBJ,
             "address": int(SELECTED[name], 16) & ~1, "size": 100, "symbol": name,
             "display": "Widgets::Statistics::Statistics()", "kind": "code", "sha256": record["selected"][name]["sha256"]}
            for idx, name in enumerate(SELECTED, 1)]
    for ((_, (symbol, address, length, size, sha)), out) in zip(STRINGS.items(), (".statistics_name", ".statistics_animation"), strict=True):
        rows.append({"output": out, "input": ".rodata." + symbol, "owner": SELECTED_OBJ, "address": int(address, 16),
                     "size": size, "hash": sha, "symbol": symbol, "display": None, "kind": "string", "literal_size": length})
    rows.append({"output": ".data.rel.ro", "input": TABLE_INPUT, "owner": "late-context.o", "address": 0x650d30,
                 "size": 36, "symbol": VTABLE, "display": "vtable for Widgets::Statistics", "kind": "table"})
    return rows


def render(record, expanded):
    rendered = retail_got._render_sources(expanded)
    table = record["external_globals"][VTABLE]
    original = Symbol(VTABLE, int(table["address"], 16), table["size"], 0x11, table["visibility"], SHN_ABS)
    declaration = retail_got.metadata_assembly([original]).removeprefix(".syntax unified\n.thumb\n")
    name, source = rendered["late_metadata"]
    check(source.count(declaration) == 1, "Statistics vtable declaration multiplicity differs")
    symbolic = "\n".join([f'.pushsection {TABLE_INPUT},"aw",%progbits', ".balign 4", f".global {VTABLE}",
         f".type {VTABLE}, %object", f"{VTABLE}:", "  .word 0", "  .word 0", *[f"  .word {v}" for v in VIRTUALS],
         f".size {VTABLE}, . - {VTABLE}", ".popsection", ""])
    rendered["late_metadata"] = (name, source.replace(declaration, symbolic))
    lines = ["SECTIONS {", " .plt 0x27e3c8 : { *(.plt) }"]
    for row in placements(record):
        owner = f'"{SELECTED_OBJ}"' if row["kind"] != "table" else "*late-context.o"
        lines.append(f' {row["output"]} {row["address"]:#x} : {{ {owner}({row["input"]}) }}')
    lines.extend([" .dynamic 0x673aa0 : { *(.dynamic) }", " .got 0x673b88 : { *(.got.plt) *(.got) }",
                  " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }",
                  " .hash 0xc00000 : { *(.hash) }", " .dynsym : { *(.dynsym) }", " .dynstr : { *(.dynstr) }",
                  " .rel.dyn : { *(.rel.dyn) *(.rel.got) *(.rel.data.rel.ro*) }", " .rel.plt : { *(.rel.plt) }", "}", ""])
    rendered["linker_script"] = ("context.ld", "\n".join(lines))
    return rendered


def validate_retail(retail, spec, record, root=ROOT):
    from .statistics_constructor_link import file_segment

    check(digest(retail.data) == record["retail"]["sha256"] and retail.needed_libraries() == [d["name"] for d in record["dsos"]],
          "Statistics retail image pin or dependency order differs")
    expanded = expand(record, root)
    got, plt, refs, plt_imports, imports = retail_got._inventory_tables(retail)
    check((got, plt, refs, plt_imports, imports) == tuple(expanded[k] for k in COMMON), "Statistics live GOT/PLT inventory differs")
    check(retail_bindings(retail, spec) == EXTERNAL_FUNCTIONS, "Statistics native and PLT bindings differ")
    for row in placements(record):
        start, size = row["address"], row["size"]
        section = retail.section_for_address(start)
        flags, parent = {"code": (6, ".text"), "string": (2, ".rodata"), "table": (3, ".data.rel.ro")}[row["kind"]]
        check(section is not None and section.name == parent and section.sh_flags == flags
              and section.contains(start + size - 1), "Statistics wrong original section storage")
        file_segment(retail, section, {"code": 5, "string": 4, "table": 6}[row["kind"]])
        data = retail.read_at(start, size)
        if row["kind"] == "table":
            spec_table = record["external_globals"][VTABLE]
            symbol = select(retail, VTABLE, start, kind="data")
            check(symbol.st_size == size and digest(data) == spec_table["sha256"]
                  and retail_got.normalize_relocations(retail, start, size) == spec_table["relocations"], "Statistics live vtable differs")
        else:
            check(digest(data) == row.get("sha256", row.get("hash")) and not retail_got.normalize_relocations(retail, start, size),
                  "Statistics live selected code or readonly bytes differ")
    v = record["vtable"]
    check(retail_got.normalize_relocations(retail, int(v["got_slot"], 16), 4) == v["got_relocations"], "Statistics live vtable GOT identity differs")
    return record


def compile_original(obj, spec, *, tool):
    from .got_build import _binary, _hashes, _unchanged

    validate_spec(spec, root=ROOT)
    compiler = _binary("gcc")
    original = ROOT / SOURCE_PATH
    inputs = [original, ROOT / CONTEXT_PATH, ROOT / BASE_PATH, compiler]
    obj = Path(obj).absolute()
    check(obj.name == UNIT + ".o" and not obj.is_symlink()
          and (not obj.exists() or all(not obj.samefile(path) for path in inputs)), "Invalid Statistics compile target")
    snapshots = _hashes(inputs)
    check(snapshots[str(original.resolve())] == SOURCE_SHA
          and snapshots[str((ROOT / CONTEXT_PATH).resolve())] == CONTEXT_SHA
          and snapshots[str((ROOT / BASE_PATH).resolve())] == BASE_SHA, "Statistics precompile inputs differ")
    with TemporaryDirectory(prefix=UNIT + ".compile-", dir=obj.parent) as directory:
        fresh = Path(directory) / obj.name
        args = [*REQUIRED_FLAGS, "-c", original, "-o", fresh]
        result = tool("gcc", *args)
        check(result.returncode == 0 and list(map(str, result.args[1:])) == list(map(str, args))
              and Path(shutil.which(result.args[0]) or result.args[0]).resolve() == compiler,
              "Statistics compile command differs")
        _unchanged(snapshots)
        check(fresh.is_file() and not fresh.is_symlink() and digest(fresh.read_bytes()) == OBJECT_SHA,
              "Statistics fresh compiler output differs from measured original")
        os.replace(fresh, obj)


def build_context(obj, output, spec, record, *, tool, retail=None):
    from .got_build import _binary, _dsos, _hashes, _unchanged
    from .character_onspawn_context import validate_seed_objects
    from .statistics_constructor_link import generated_metadata, linked_proof

    obj, output = Path(obj).absolute(), Path(output).absolute()
    check(obj.name == UNIT + ".o" and output.name == UNIT + ".elf" and obj.parent == output.parent
          and not obj.is_symlink() and not output.is_symlink()
          and obj != output and not (output.exists() and output.samefile(obj)), "Statistics canonical object/output paths differ")
    check(record == validate_spec(spec, root=ROOT) and digest((ROOT / SOURCE_PATH).read_bytes()) == SOURCE_SHA,
          "Statistics source or versioned record differs")
    compiled = ElfFile.load(str(obj))
    check(digest(compiled.data) == OBJECT_SHA, "Statistics original compiler object hash differs")
    validate_object(compiled, [select(compiled, name, kind="code") for name in SELECTED], EXTERNAL_FUNCTIONS)
    if retail is not None:
        validate_retail(retail, spec, record, root=ROOT)
    expanded = expand(record, root=ROOT)
    binaries = {name: _binary(name) for name in ("gcc", "as", "ld")}
    dsos = _dsos(binaries["gcc"])
    check([{"name": p.name, "sha256": digest(p.read_bytes()), "size": p.stat().st_size} for p in dsos] == record["dsos"],
          "Statistics DSO replay pins/order differ")
    for path in dsos:
        dso = ElfFile.load(str(path))
        check(dso.soname() == path.name and dso.e_machine == EM_ARM and dso.e_type == ET_DYN and dso.e_flags >> 24 in (4, 5),
              "Statistics DSO header/SONAME differs")

    directory = Path(mkdtemp(prefix=UNIT + ".context-", dir=output.parent))
    check(directory.resolve() == directory and (directory / SELECTED_OBJ).resolve() == obj,
          "Statistics context directory is not canonical")
    readonly = [obj, ROOT / SOURCE_PATH, ROOT / CONTEXT_PATH, ROOT / BASE_PATH, *binaries.values(), *dsos]
    if retail is not None and Path(retail.path).is_file():
        from .project import retail_blob
        check(retail_blob(Path(retail.path)) == retail.data, "Statistics disk retail differs from parsed image")
        readonly.append(Path(retail.path))
    check(not output.exists() or all(not output.samefile(path) for path in readonly), "Statistics output aliases input")
    snapshots = _hashes(readonly)
    check(snapshots[str(obj)] == OBJECT_SHA and snapshots[str((ROOT / SOURCE_PATH).resolve())] == SOURCE_SHA
          and snapshots[str((ROOT / CONTEXT_PATH).resolve())] == CONTEXT_SHA
          and snapshots[str((ROOT / BASE_PATH).resolve())] == BASE_SHA, "Statistics source or original object changed before snapshot")
    sources = {}
    for role, (name, content) in render(record, expanded).items():
        path = directory / name
        raw = content.encode("ascii")
        check({"path": name, "size": len(raw), "sha256": digest(raw)} == record["artifacts"][role], "Statistics harness source differs")
        check(not path.exists() or (not path.is_symlink() and all(not path.samefile(inp) for inp in readonly)), "Statistics harness output aliases input")
        path.write_bytes(raw)
        sources[role] = path
    snapshots.update(_hashes(sources.values()))

    commands = []
    def run(name, *args, **kwargs):
        _unchanged(snapshots)
        result = tool(name, *args, cwd=directory, **kwargs)
        check(result.returncode == 0 and [str(arg) for arg in result.args[1:]] == list(map(str, args))
              and Path(shutil.which(result.args[0]) or result.args[0]).resolve() == binaries[name], "Statistics executed command differs")
        commands.append(list(map(str, result.args)))
        _unchanged(snapshots)
        return result

    for name in ("as", "ld"):
        version = run(name, "--version", capture_output=True, text=True).stdout.splitlines()
        check(version and re.search(r"\b2\.19(?:\D|$)", version[0]), f"Statistics expected binutils 2.19 for {name}")
    for role in ("global_source", "import_source"):
        name = sources[role].with_suffix(".o").name
        run("gcc", *retail_got.HARNESS_FLAGS, "-c", sources[role], "-o", name)
        snapshots.update(_hashes([directory / name]))
    seeds = {name: ElfFile.load(str(directory / name)) for name in ("global-seed.o", "import-seed.o")}
    validate_seed_objects(*seeds.values())
    for role, late in (("early_metadata", False), ("late_metadata", True)):
        name = sources[role].with_suffix(".o").name
        run("as", "-march=armv5te", "-meabi=5", "-o", name, sources[role])
        path = directory / name
        snapshots.update(_hashes([path]))
        generated_metadata(ElfFile.load(str(path)), expanded, late)
    fresh_link = directory / "linked.elf"
    run("ld", "-shared", "-Bsymbolic", "-L", dsos[0].parent, "-rpath-link", dsos[0].parent,
        "-T", sources["linker_script"], "-Map", "context.map", "-o", fresh_link, "early-context.o", *dsos,
        "global-seed.o", "import-seed.o", SELECTED_OBJ, "late-context.o")
    linked = ElfFile.load(str(fresh_link))
    proof = linked_proof(linked, expanded, record, placements(record), seeds, (directory / "context.map").read_bytes())
    check(digest(fresh_link.read_bytes()) == proof["elf_sha256"] and digest((directory / "context.map").read_bytes()) == proof["map"]["sha256"],
          "Statistics output changed while verifying")
    _unchanged(snapshots)
    (directory / "provenance.json").write_text(json.dumps({"commands": commands, "proof": proof, "input_sha256": snapshots,
        "retail_mode": "live" if retail is not None else "recorded_replay", "published_output": str(output),
        "credit": ZERO}, indent=2) + "\n", encoding="utf-8")
    _unchanged(snapshots)
    os.replace(fresh_link, output)
    published = ElfFile.load(str(output))
    check(published.data == linked.data, "Statistics published linked image differs")
    return published
