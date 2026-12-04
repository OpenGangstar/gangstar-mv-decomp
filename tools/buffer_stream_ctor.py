"""Closed live and replay verification for the two BufferStream constructors."""

import json
from pathlib import Path
import shutil
import struct
from tempfile import TemporaryDirectory

from . import retail_got
from .buffer_stream_ctor_link import (
    CHOSEN_SECTIONS, OBJECT_ARG, VTABLE, VTABLE_INPUT, ZERO, generated_metadata,
    linked_context, require, shape, thumb_bl,
)
from .character_onspawn_context import measure_seed_objects, validate_seed_objects
from .elf import ElfFile, EM_ARM, ET_DYN, ET_REL, SHT_REL
from .project import ROOT, assert_relocation_free, digest, relocations, retail_blob, select, symbol_bytes
from .thumb_calls import retail_bindings

MODE = "miami_buffer_stream_ctors_v1"
PROFILE = "miami-buffer-stream-ctors-v1"
PATH = "config/android-arm-buffer-stream-ctors-context.json"
SHA = "e21cd2342243c59f1ff3f537b89f0fd47344031336946550137b74daeccdc4e6"
BASE_PATH = "config/android-arm-got-context.json"
BASE_SHA = "baab7b462d46aa05c8fc2a81a9ea1c1a290045db199c8d177d6d806ac5672a80"
SOURCE = "src/game/persistence/BufferStreamConstructors.cpp"
LICENSE = "src/game/rendering/WCH-LICENSE.txt"
LICENSE_SHA = "4f57777cc109646744bda82380007a229bd351019fc4e03c046376352bdc669d"
OBJECT = "buffer-stream-constructors.o"
NAMES = ("_ZN12BufferStreamC1EiiPvb", "_ZN12BufferStreamC2EiiPvb")
CALLS = ("_ZN6StreamC2Ev", "_ZN12BufferStream4OpenEiiPvb")
EXPECTED_RELOCS = ((0x18, 10, CALLS[0], -4), (0x46, 10, CALLS[1], -4),
                   (0x58, 25, "_GLOBAL_OFFSET_TABLE_", 54), (0x5c, 26, VTABLE, 0))


def typed_equal(left, right):
    return json.dumps(left, sort_keys=True) == json.dumps(right, sort_keys=True)


def measured(raw):
    return {"size": len(raw), "sha256": digest(raw)}


def snapshot(path, role):
    return {"role": role, "path": path.as_posix(), **measured(path.read_bytes())}


def unchanged(snapshots):
    for saved in snapshots:
        path = Path(saved["path"])
        require(snapshot(path, saved["role"]) == saved, f"BufferStream {saved['role']} changed: {path.name}")


def run_native(tool, name, args, working, executable, outputs):
    """Record what ran and require outputs created by this invocation."""
    require(all(not path.exists() and not path.is_symlink() for path, _ in outputs),
            "BufferStream native output is not fresh")
    result = tool(name, *args, cwd=working)
    observed = list(map(str, result.args))
    require(bool(observed), "BufferStream native invocation has no argv")
    resolved = shutil.which(observed[0])
    require(result.returncode == 0 and observed[1:] == list(map(str, args))
            and resolved is not None and Path(resolved).resolve() == executable,
            "Observed native invocation or executable differs from the profile")
    require(all(path.is_file() and not path.is_symlink() for path, _ in outputs),
            "BufferStream native command did not create fresh regular outputs")
    return {"argv": observed, "resolved_executable": executable.as_posix(), "cwd": working.as_posix(),
            "returncode": result.returncode, "outputs": [snapshot(path, role) for path, role in outputs]}


def read_context(spec, root=ROOT):
    raw = (root / PATH).read_bytes()
    require(digest(raw) == SHA, "BufferStream closed context pin differs")
    record = json.loads(raw)
    require(record["schema_version"] == 1 and record["profile"] == PROFILE
            and record["retail"]["sha256"] == retail_got.RETAIL_SHA256
            and record["base_context"] == {"path": BASE_PATH, "sha256": BASE_SHA}
            and tuple(record["selected"]) == NAMES and tuple(record["external_functions"]) == CALLS
            and set(record["external_globals"]) == {VTABLE} and typed_equal(record["credit"], ZERO),
            "BufferStream closed context identity differs")
    expected = {"verification_mode": MODE, "context": PATH, "context_sha256": SHA,
                "source": SOURCE, "flags": record["flags"],
                "symbols": {name: {"kind": "code", "address": entry["address"]}
                            for name, entry in record["selected"].items()},
                "external_functions": record["external_functions"], "external_globals": record["external_globals"]}
    require(typed_equal(spec, expected) and record["source"]["path"] == SOURCE
            and digest((root / SOURCE).read_bytes()) == record["source"]["sha256"]
            and digest((root / LICENSE).read_bytes()) == LICENSE_SHA,
            "BufferStream configuration, source or complete WCH notice differs")
    return record


def validate_unit_record(spec, actual, root=ROOT):
    record = read_context(spec, root=root)
    code_hashes = {entry["sha256"] for entry in record["selected"].values()}
    expected = {"origin": "game", "section": ".text", "size": 104, "sha256": actual.get("sha256"),
                "verification": "got_linked_code", "external_functions": record["external_functions"],
                "external_globals": record["external_globals"], "context_profile": PROFILE, "context_sha256": SHA}
    require(actual.get("sha256") in code_hashes and typed_equal(actual, expected),
            "BufferStream recorded symbol evidence differs")


def base_context(root=ROOT):
    raw = (root / BASE_PATH).read_bytes()
    require(digest(raw) == BASE_SHA, "Original Miami GOT/PLT context pin differs")
    return json.loads(raw)


def construct_context(record, canonical, retail=None):
    rows = [row for row in canonical["context_symbols"] if row[0] not in NAMES]
    require(len(rows) + 2 == len(canonical["context_symbols"]), "Selected context definitions differ")
    for entry in record["restore_base_context_rows"]:
        rows.insert(entry["index"], entry["row"])
    require(len(rows) == 26628 and len({row[0] for row in rows}) == len(rows),
            "Context symbol inventory is incomplete or contains duplicates")
    if retail is not None:
        _, named = retail_got._named_globals(retail)
        definitions = [s for s in reversed(retail.symbols) if s.table == ".symtab" and s.st_bind
                       and not s.is_undefined and s.name not in NAMES and s.name != "_GLOBAL_OFFSET_TABLE_"]
        for kind in (1, 2):
            definitions.extend(named[row["name"]][1] for row in sorted(canonical["imports"], key=lambda row: row["name"])
                               if row["type"] == kind)
        require(rows == [list(shape(symbol)) for symbol in definitions],
                "Live original symbol insertion order differs from recorded order")
    return {**canonical, "context_symbols": rows, "selected": record["selected"],
            "native_bindings": record["external_functions"], "vtable_slot_names": record["vtable_slot_names"]}


def placements(record):
    return [(output, ".text." + name, int(record["selected"][name]["address"], 16) & ~1)
            for output, name in zip(CHOSEN_SECTIONS, NAMES, strict=True)]


def render(record, context):
    rendered = retail_got._render_sources(context)
    filename, late = rendered["late_metadata"]
    old = (f".global {VTABLE}\n.type {VTABLE}, %object\n"
           f".set {VTABLE}, 0x651550\n.size {VTABLE}, 44\n")
    replacement = "\n".join([
        f'.pushsection {VTABLE_INPUT},"aw",%progbits', ".balign 4", f".global {VTABLE}",
        f".type {VTABLE}, %object", f"{VTABLE}:", "  .word 0", "  .word 0",
        *[f"  .word {name}" for name in context["vtable_slot_names"]],
        f".size {VTABLE}, . - {VTABLE}", ".popsection", ""])
    require(late.count(old) == 1 and len(context["vtable_slot_names"]) == 9
            and all(f".thumb_set {name}," not in late for name in context["vtable_slot_names"]),
            "The symbolic table would fold or duplicate a definition")
    rendered["late_metadata"] = (filename, late.replace(old, replacement))
    placement_lines = [f' {output} {address:#x} : {{ "{OBJECT_ARG}"({input_section}) }}'
                       for output, input_section, address in placements(record)]
    # Keep context filename patterns globbed. Literal names make ld 2.19
    # load those symbols while traversing the script, ahead of argv order.
    link = "\n".join(["SECTIONS {", " .plt 0x27e3c8 : { *(.plt) }", *placement_lines,
        f" .data.rel.ro 0x651550 : {{ *late-context.o({VTABLE_INPUT}) }}",
        " .dynamic 0x673aa0 : { *(.dynamic) }", " .got 0x673b88 : { *(.got.plt) *(.got) }",
        " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }",
        " .hash 0xc00000 : { *(.hash) }", " .dynsym : { *(.dynsym) }", " .dynstr : { *(.dynstr) }",
        " .rel.dyn : { *(.rel.dyn) *(.rel.got) *(.rel.data.rel.ro*) }",
        " .rel.plt : { *(.rel.plt) }", "}", ""])
    files = {name: body.encode("ascii") for name, body in rendered.values()}
    files["context.ld"] = link.encode("ascii")
    require(all(measured(body) == record["generated"][name] for name, body in files.items()),
            "Generated production context source differs")
    return files


def validate_retail_table(retail, descriptor):
    table = select(retail, VTABLE, 0x651550, kind="data")
    require(retail_got.symbol_metadata(table) == descriptor["identity"]
            and table.st_value == int(descriptor["address_point"], 16) - 8
            and descriptor["storage_kind"] == "file_backed_symbolic_vtable",
            "Original vtable identity differs")
    start = table.st_value
    end = start + table.st_size
    section = retail.sections[table.st_shndx]
    observed_section = {"index": section.index, "name": section.name, "type": section.sh_type,
                        "flags": section.sh_flags, "address": hex(section.sh_addr),
                        "file_offset": hex(section.sh_offset), "size": section.sh_size,
                        "alignment": section.sh_addralign, "symbol_offset": hex(start-section.sh_addr)}
    require(typed_equal(observed_section, descriptor["section"])
            and section.sh_addr <= start < end <= section.sh_addr + section.sh_size
            and not any(s != section and s.is_alloc and s.sh_size and
                        s.sh_addr < end and start < s.sh_addr+s.sh_size for s in retail.sections),
            "Original vtable section coverage differs")
    for table_name in (".symtab", ".dynsym"):
        symbols = [s for s in retail.symbols if s.table == table_name]
        entries = [(index, symbol) for index, symbol in enumerate(symbols) if symbol.name == VTABLE]
        require(len(entries) == 1, "Vtable symbol table multiplicity differs")
        index, symbol = entries[0]
        actual = {"symbol_index": index, "section_index": symbol.st_shndx,
                  "metadata": retail_got.symbol_metadata(symbol)}
        require(typed_equal(actual, descriptor["symbol_table_memberships"][table_name]),
                "Vtable membership differs")
    require(not any(s.is_object and s.st_size and s.name != VTABLE and
                    s.st_value < end and start < s.st_value+s.st_size
                    for s in retail.defined_symbols(".symtab")), "Original vtable has a sized object alias")
    raw = retail.data
    phoff, = struct.unpack_from("<I", raw, 28)
    entsize, count = struct.unpack_from("<HH", raw, 42)
    require((phoff, entsize, count) == (52, 32, 5), "Retail program header framing differs")
    matches = []
    for index in range(count):
        header = raw[phoff+index*entsize:phoff+(index+1)*entsize]
        kind, offset, va, pa, size, mem_len, flags, alignment = struct.unpack("<8I", header)
        if kind != 1:
            continue
        require(size <= mem_len and offset + size <= len(raw) and alignment > 0
                and alignment & (alignment-1) == 0 and va % alignment == offset % alignment,
                "Malformed original LOAD segment")
        if va < end and start < va+mem_len:
            require(va <= start < end <= va+size and flags == 6
                    and offset+start-va == section.sh_offset+start-section.sh_addr,
                    "Whole file-backed vtable load coverage differs")
            matches.append({"index": index, "type": kind, "file_offset": hex(offset), "address": hex(va),
                            "physical_address": hex(pa), "file_size": hex(size), "memory_size": hex(mem_len),
                            "flags": flags, "alignment": hex(alignment), "program_header_sha256": digest(header)})
    require(matches == [descriptor["load_segment"]]
            and hex(section.sh_offset+start-section.sh_addr) == descriptor["symbol_file_offset"]
            and digest(symbol_bytes(retail, table)) == descriptor["raw_sha256"]
            and retail_got.normalize_relocations(retail, start, table.st_size) == descriptor["relocations"]
            and retail_got.normalize_relocations(retail, 0x674dc4, 4) == descriptor["got"]["relocations"],
            "Original vtable bytes, LOAD header or loader relocations differ")


def validate_live(retail, spec, root=ROOT):
    record = read_context(spec, root=root)
    canonical = base_context(root)
    require((retail.e_type, retail.e_machine, retail.e_flags) == (ET_DYN, EM_ARM, 0x05000002)
            and digest(retail.data) == record["retail"]["sha256"], "Pinned original Miami image differs")
    require(retail_got._inventory_tables(retail) == tuple(
        canonical[name] for name in ("got", "plt", "global_references", "plt_imports", "imports")),
            "Live complete GOT/PLT identity differs from the shared original record")
    require(retail_bindings(retail, spec) == record["external_functions"], "Original native call bindings differ")
    validate_retail_table(retail, record["external_globals"][VTABLE])
    for name, expected in record["selected"].items():
        symbol = select(retail, name, int(expected["address"], 16), kind="code")
        require(symbol.is_thumb and measured(symbol_bytes(retail, symbol)) ==
                {key: expected[key] for key in ("size", "sha256")}, "Original selected body differs")
        assert_relocation_free(retail, symbol)
    construct_context(record, canonical, retail=retail)
    return record


def validate_object(obj, record):
    require((obj.e_type, obj.e_machine, obj.e_flags) == (ET_REL, EM_ARM, 0x05000000)
            and measured(obj.data) == record["original_object"], "Original compiler container differs")
    symbols = [s for s in obj.symbols if s.table == ".symtab"]
    public = [s for s in symbols if s.st_bind]
    defined = [s for s in public if not s.is_undefined]
    undefined = [s for s in public if s.is_undefined]
    require(tuple(s.name for s in defined) == NAMES and len({s.st_shndx for s in defined}) == 2
            and len(undefined) == 4 and {s.name for s in undefined} == {r[2] for r in EXPECTED_RELOCS}
            and all(shape(s)[1:] == ("0x0", 0, 1, 0, 0, True) for s in undefined),
            "Original constructor identities, distinct extents or undefined references differ")
    allocated = {s.index for s in obj.sections if s.is_alloc and s.sh_size}
    require(allocated == {s.st_shndx for s in defined}, "Original object has extra allocated bytes")
    all_relocations = list(relocations(obj))
    require(len(all_relocations) == 8 and {r.target_section for r in all_relocations} == allocated,
            "Original object has extra or missing relocations")
    for symbol in defined:
        section = obj.sections[symbol.st_shndx]
        require(shape(symbol)[1:] == ("0x1", 104, 1, 2, 0, False)
                and (section.name, section.sh_addr, section.sh_size, section.sh_flags,
                     section.sh_type, section.sh_addralign) == (".text." + symbol.name, 0, 104, 6, 1, 4),
                "Original constructor section is not the entire 104-byte Thumb definition")
        modes = sorted((s.st_value, s.name, s.st_info, s.st_other) for s in symbols
                       if s.st_shndx == section.index and s.name.startswith("$"))
        require(modes == [(0, "$t", 0, 0), (88, "$d", 0, 0)], "Original mappings differ")
        body = symbol_bytes(obj, symbol)
        require(digest(body) == record["original_body_sha256"], "Original selected instructions or pool differ")
        declarations = [s for s in obj.sections if s.sh_type == SHT_REL and s.sh_info == section.index]
        require(len(declarations) == 1 and declarations[0].name == ".rel" + section.name
                and declarations[0].sh_size == 32 and declarations[0].sh_entsize == 8,
                "Original relocation section framing differs")
        found = []
        for site in all_relocations:
            if site.target_section != section.index:
                continue
            require(site.symbol_table == ".symtab" and site.addend is None and site.overlap_width == 4,
                    "Original reference is not a complete implicit-addend REL")
            off = site.location
            addend = thumb_bl(body, off) if site.type_id == 10 else struct.unpack_from("<i", body, off)[0]
            found.append((off, site.type_id, symbols[site.symbol_index].name, addend))
        require(tuple(found) == EXPECTED_RELOCS, "Original relocated call or GOT word differs")


def compile_candidate(spec, obj, *, tool):
    """Discard any stale success by compiling to a fresh same-filesystem directory."""
    from .got_build import _binary

    obj = obj.absolute()
    record = read_context(spec)
    require(obj.name == OBJECT and not obj.is_symlink(), "BufferStream canonical object path differs")
    compiler = _binary("gcc")
    source = ROOT / SOURCE
    inputs = [snapshot(compiler, "gcc"), snapshot(source, "selected_source"),
              snapshot(ROOT / PATH, "profile_record"), snapshot(ROOT / LICENSE, "source_license")]
    require(inputs[1]["sha256"] == record["source"]["sha256"] and inputs[2]["sha256"] == SHA
            and inputs[3]["sha256"] == LICENSE_SHA, "BufferStream compile snapshot differs")
    with TemporaryDirectory(prefix="buffer-stream-object-", dir=obj.parent) as folder:
        working = Path(folder).resolve()
        fresh = working / obj.name
        receipt = run_native(tool, "gcc", [*record["flags"], "-c", source, "-o", fresh],
                             working, compiler, [(fresh, "fresh_selected_object")])
        unchanged(inputs + receipt["outputs"])
        validate_object(ElfFile.load(str(fresh)), record)
        unchanged(inputs + receipt["outputs"])
        fresh.replace(obj)
        published = snapshot(obj, "selected_object")
        require({key: published[key] for key in ("size", "sha256")} == record["original_object"],
                "Published original compiler object differs")
        compile_receipt = working / "compile.json"
        compile_receipt.write_text(json.dumps({
            "inputs": inputs, "native": receipt, "selected_object": published, "credit": ZERO,
        }, indent=2) + "\n", encoding="utf-8")
        compile_receipt.replace(obj.with_suffix(".compile.json"))


def build_link(obj, output, requested, spec, *, tool, retail=None):
    from .got_build import _binary, _dsos

    obj, output = obj.resolve(), output.resolve()
    record = validate_live(retail, spec) if retail is not None else read_context(spec)
    require(obj.name == OBJECT and output.name == "buffer-stream-constructors.elf"
            and requested == {section: address for _, section, address in placements(record)}
            and obj.parent == output.parent and obj != output, "Closed BufferStream path or placement differs")
    original = ElfFile.load(str(obj))
    validate_object(original, record)
    canonical = base_context()
    context = construct_context(record, canonical)
    rendered = render(record, context)
    tools = {name: _binary(name) for name in ("gcc", "as", "ld")}
    dsos = _dsos(tools["gcc"])
    dso_report = []
    for path in dsos:
        elf = ElfFile.load(str(path))
        require((elf.e_type, elf.e_machine, elf.e_flags >> 24) in ((ET_DYN, EM_ARM, 4), (ET_DYN, EM_ARM, 5)),
                "Unexpected dependency ABI")
        dso_report.append({"name": elf.soname(), **measured(elf.data)})
    require(dso_report == canonical["dsos"], "Real DSO identity/order differs")
    object_receipt_path = obj.with_suffix(".compile.json")
    compilation = json.loads(object_receipt_path.read_bytes())
    selected_object = snapshot(obj, "selected_object")
    require(compilation["selected_object"] == selected_object and typed_equal(compilation["credit"], ZERO),
            "Fresh original compiler object provenance differs")
    unchanged(compilation["inputs"])
    inputs = [selected_object, snapshot(object_receipt_path, "selected_compile_receipt"),
              snapshot(ROOT / PATH, "profile_record"), snapshot(ROOT / SOURCE, "selected_source"),
              snapshot(ROOT / LICENSE, "source_license"), snapshot(ROOT / BASE_PATH, "base_context"),
              *(snapshot(path, name) for name, path in tools.items()),
              *(snapshot(path, "dependency:" + path.name) for path in dsos)]
    if retail is not None:
        retail_path = Path(retail.path).resolve()
        inputs.append(snapshot(retail_path, "retail_input"))
    by_role = {entry["role"]: entry for entry in inputs}
    require(selected_object["sha256"] == digest(original.data) and by_role["profile_record"]["sha256"] == SHA
            and by_role["selected_source"]["sha256"] == record["source"]["sha256"]
            and by_role["base_context"]["sha256"] == BASE_SHA and by_role["source_license"]["sha256"] == LICENSE_SHA
            and [by_role["dependency:" + path.name]["sha256"] for path in dsos] == [entry["sha256"] for entry in dso_report]
            and (retail is None or retail_blob(retail_path) == retail.data),
            "Production input snapshot differs from parsed inputs")
    command_receipts = []
    generated_inputs = []
    link_outputs = []

    with TemporaryDirectory(prefix="buffer-stream-ctors-", dir=obj.parent) as folder:
        working = Path(folder).resolve()

        def run(name, *args, outputs):
            unchanged(inputs + generated_inputs + link_outputs)
            require(_binary(name) == tools[name], "Resolved native tool changed")
            receipt = run_native(tool, name, args, working, tools[name], outputs)
            command_receipts.append(receipt)
            unchanged(inputs + generated_inputs + link_outputs + receipt["outputs"])
            return receipt["outputs"]

        for name, contents in rendered.items():
            path = working / name
            path.write_bytes(contents)
            saved = snapshot(path, "source:" + name)
            require(saved["sha256"] == digest(contents), "Written context source changed")
            generated_inputs.append(saved)
        for name in ("global-seed", "import-seed"):
            path = working / (name+".o")
            receipt, = run("gcc", *retail_got.HARNESS_FLAGS, "-c", name+".cpp", "-o", name+".o",
                           outputs=[(path, "object:" + path.name)])
            require({key: receipt[key] for key in ("size", "sha256")} == record["generated"][path.name],
                    "Generated seed object differs")
            generated_inputs.append(receipt)
        seed_inputs = [working / name for name in ("global-seed.o", "import-seed.o")]
        validate_seed_objects(*seed_inputs)
        require(measure_seed_objects(*seed_inputs) == record["seed_measurements"], "Seed relocation roles differ")
        for name, late in (("early-context", False), ("late-context", True)):
            path = working / (name+".o")
            receipt, = run("as", "-march=armv5te", "-meabi=5", "-o", name+".o", name+".s",
                           outputs=[(path, "object:" + path.name)])
            require({key: receipt[key] for key in ("size", "sha256")} == record["generated"][path.name],
                    "Generated metadata object differs")
            generated_inputs.append(receipt)
            generated_metadata(ElfFile.load(str(path)), context, late)
        link_inputs = ["early-context.o", *(path.as_posix() for path in dsos),
                       "global-seed.o", "import-seed.o", OBJECT_ARG, "late-context.o"]
        native_output = working / "buffer-stream-constructors.elf"
        map_path = working / "context.map"
        run("ld", "-shared", "-Bsymbolic", "-L", dsos[0].parent.as_posix(),
            "-rpath-link", dsos[0].parent.as_posix(), "-T", "context.ld", "-Map", "context.map",
            "-o", "buffer-stream-constructors.elf", *link_inputs,
            outputs=[(native_output, "normal_link"), (map_path, "link_map")])
        link_outputs.extend(command_receipts[-1]["outputs"])
        elf = ElfFile.load(str(native_output))
        native_map = map_path.read_bytes()
        require([line[5:].replace("\\", "/") for line in native_map.decode().splitlines()
                 if line.startswith("LOAD ")] == link_inputs, "Normal map input order differs")
        proof = linked_context(elf, context, record["external_globals"][VTABLE], placements(record),
                               native_map, retail=retail)
        require(proof["elf_sha256"] == record["linked_sha256"]
                and all(row["segment"] == record["linked_segments"]["constructors"] for row in proof["selected"].values())
                and proof["vtable_segment"] == record["linked_segments"]["vtable"],
                "Canonical linked image or PT_LOAD measurements differ")
        unchanged(inputs + generated_inputs + link_outputs)
        require(native_output.read_bytes() == elf.data and map_path.read_bytes() == native_map,
                "Original verified link output or map changed")
        native_output.replace(output)
        installed_map = output.with_suffix(".map")
        map_path.replace(installed_map)
        installed = [snapshot(output, "installed_normal_link"), snapshot(installed_map, "installed_link_map")]
        require([row["sha256"] for row in installed] == [row["sha256"] for row in link_outputs],
                "Installed normal link output or map differs from verified artifacts")
        unchanged(inputs + generated_inputs + installed)
        context_receipt = working / "link-context.json"
        context_receipt.write_text(json.dumps({
            "profile": PROFILE, "selected_compilation": compilation,
            "inputs": inputs, "generated_inputs": generated_inputs, "commands": command_receipts,
            "verified_outputs": link_outputs, "installed_outputs": installed, "proof": proof, "credit": ZERO,
        }, indent=2) + "\n", encoding="utf-8")
        context_receipt.replace(output.with_suffix(".context.json"))
        unchanged(inputs + installed)
    return ElfFile.load(str(output))
