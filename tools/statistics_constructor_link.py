"""Validate the normal linked Statistics pair and recorded loader context."""

from collections import Counter
from pathlib import Path
import re
import struct

from . import got_context, retail_got
from .branch_fingerprint import direct_branch, signed
from .elf import EM_ARM, ET_DYN, ET_REL, SHN_ABS, SHT_PROGBITS
from .project import assert_relocation_free, digest, relocations, select, symbol_bytes
from .statistics_constructor_context import TABLE_INPUT, ZERO, check
from .statistics_constructor_calls import VTABLE
from .thumb_calls import validate_plt

HEX = r"0x[\da-fA-F]+"


def retail_branch(raw, offset, pc, opcode):
    if opcode == "bl":
        width, _, destination = direct_branch(raw, offset, pc, "thumb")
        check(width == 4 and destination is not None, "Statistics expected Thumb BL")
        return destination
    first, second = struct.unpack_from("<HH", raw, offset)
    check(opcode == "blx" and first & 0xf800 == 0xf000 and second & 0xf801 == 0xe800,
          "Statistics expected immediate Thumb BLX")
    return ((pc + 4) & ~3) + (signed(first & 0x7ff, 11) << 12) + ((second & 0x7ff) << 1)


def typed(symbol):
    info = retail_got.symbol_metadata(symbol)
    return tuple(info[key] for key in retail_got.SYMBOL_FIELDS)


def generated_metadata(elf, context, late):
    check((elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000), "Metadata input requires ARM EABI5 ET_REL")
    got_names = {row["name"] for row in context["global_references"]}
    expected = [tuple(row) for row in context["context_symbols"] if (row[0] in got_names) == late]
    symbols = [s for s in elf.symbols if s.table == ".symtab"]
    external = [s for s in symbols if s.st_bind]
    payload = [s for s in elf.sections if s.is_alloc and s.sh_size]
    sites = list(relocations(elf))
    if late:
        table = select(elf, VTABLE, 0, kind="data")
        section = elf.sections[table.st_shndx]
        check(typed(table) == (VTABLE, "0x0", 36, 1, 1, 0, False)
                and payload == [section] and section.name == TABLE_INPUT and section.sh_addr == 0
                and (section.sh_type, section.sh_flags, section.sh_size, section.sh_addralign) == (1, 3, 36, 4)
                and symbol_bytes(elf, table) == bytes(36), "Late metadata's sole allocated table differs")
        incoming = {name for name in context["virtuals"]}
        check(Counter((r.location, symbols[r.symbol_index].name) for r in sites) ==
                Counter(zip(range(8, 36, 4), context["virtuals"], strict=True)), "Vtable slot order or set differs")
        check(all(r.type_id == 2 and r.overlap_width == 4 and r.target_section == section.index
                    and r.section == ".rel" + TABLE_INPUT and r.symbol_table == ".symtab" and r.addend is None
                    for r in sites), "Seven canonical symbolic ABS32 vtable entries required")
        check(Counter(typed(s) for s in external if s.name in incoming) ==
                Counter((name, "0x0", 0, 1, 0, 0, True) for name in incoming), "The vtable slots must bind to real undefined names")
        external = [s for s in external if s.name not in incoming | {VTABLE}]
        expected = [row for row in expected if row[0] != VTABLE]
    else:
        check(not payload and not sites, "Early metadata adds storage or relocations")
    check(Counter(typed(s) for s in external) == Counter(expected)
            and all(s.is_undefined or s.st_shndx == SHN_ABS for s in external), "Absolute metadata role differs")
    return {"sha256": digest(elf.data), "context_declarations": len(external), "vtable_relocations": len(sites), "credit": ZERO}


def file_segment(elf, section, required_flags):
    phoff, = struct.unpack_from("<I", elf.data, 28)
    entsize, count = struct.unpack_from("<HH", elf.data, 42)
    check(entsize == 32 and 0 < count and phoff + entsize * count <= len(elf.data), "Invalid ELF program headers")
    found = []
    for i in range(count):
        ph = struct.unpack_from("<8I", elf.data, phoff + i * entsize)
        typ, offset, start, _, filesz, memsz, flags, align = ph
        end = section.sh_addr + section.sh_size
        if typ == 1 and memsz and start < end and section.sh_addr < start + memsz:
            check(start <= section.sh_addr and end <= start + memsz and flags & required_flags == required_flags
                    and end <= start + filesz
                    and section.sh_offset == offset + section.sh_addr - start and section.sh_offset + section.sh_size <= len(elf.data)
                    and align > 0 and start % align == offset % align, f"Invalid file-backed LOAD for {section.name}")
            found.append({"index": i, "program_header": [hex(value) for value in ph]})
    check(len(found) == 1, f"Expected sole file-backed LOAD for {section.name}")
    return found[0]


def map_block(lines, output):
    hits = [i for i, line in enumerate(lines) if re.fullmatch(re.escape(output) + rf"(?:\s+{HEX}\s+{HEX})?\s*", line)]
    check(len(hits) == 1, f"Missing or repeated map block {output}")
    start, = hits
    stop = next((i for i in range(start + 1, len(lines)) if lines[i] and not lines[i][0].isspace()), len(lines))
    body = [line.strip() for line in lines[start:stop] if line.strip()]
    if body[0] == output:
        body[:2] = [" ".join(body[:2])]
    return body


def map_proof(raw, placements, seeds, linked):
    lines = raw.decode("utf-8").splitlines()
    check(raw.count(b"Linker script and memory map") == 1 and b"\0" not in raw, "Malformed map")
    proven = []
    for row in placements:
        output, input_, owner = (row[key] for key in ("output", "input", "owner"))
        expected = row["address"], row["size"]
        body = map_block(lines, output)
        file_selector = "*" + Path(owner).name if row["kind"] == "table" else owner
        selector = f"{file_selector}({input_})"
        check(len(body) >= 3 and body[1] == selector, f"{output} map selector differs")
        if body[2] == input_:
            body[2:4] = [" ".join(body[2:4])]
        extent = re.fullmatch(re.escape(output) + rf"\s+({HEX})\s+({HEX})", body[0])
        contribution = re.fullmatch(re.escape(input_) + rf"\s+({HEX})\s+({HEX})\s+(\S+)", body[2])
        check(extent and contribution and tuple(int(x, 16) for x in extent.groups()) == expected
                and tuple(int(x, 16) for x in contribution.groups()[:2]) == expected and contribution.group(3) == owner,
                f"{output} map contribution differs")
        display = row["display"]
        if display is None:
            check(len(body) == 3, f"Unexpected string map lines in {output}")
        else:
            check(len(body) == 4, f"Unexpected symbol map lines in {output}")
            matched = re.fullmatch(rf"({HEX})\s+" + re.escape(display), body[3])
            check(matched and int(matched.group(1), 16) == row["address"], f"Wrong map symbol address in {output}")
        check(sum(line.strip() == selector for line in lines) == 1 and
                sum(re.match(re.escape(input_) + r"(?:\s|$)", line.strip()) is not None for line in lines) == 1,
                f"Repeated map ownership for {input_}")
        proven.append(row)
    seed_body = map_block(lines, ".seeds")
    check(len(seed_body) == 8 and re.fullmatch(r"\.seeds\s+0x0*b00000\s+0x0*94c0", seed_body[0])
          and re.fullmatch(r"\.text\.stub\s+0x0*b081d0\s+0x0*e34\s+linker stubs", seed_body[-1]),
          "Statistics seed map contains unexpected allocation or missing linker stubs")
    for basename, expected_symbol in (("global-seed.o", "seed_globals"), ("import-seed.o", "seed_imports")):
        obj = seeds[basename]
        symbol = select(obj, expected_symbol, kind="code")
        code = obj.sections[symbol.st_shndx]
        selector = f"*{basename}(.text)"
        check(seed_body.count(selector) == 1, f"Missing seed map selector {selector}")
        k = seed_body.index(selector)
        token = re.fullmatch(rf"\.text\s+({HEX})\s+({HEX})\s+" + re.escape(basename), seed_body[k + 1])
        check(token and int(token.group(2), 16) == code.sh_size, "Seed contribution differs")
        linked_symbol = select(linked, expected_symbol, kind="code")
        start = linked_symbol.st_value & ~int(linked_symbol.is_thumb)
        display = re.fullmatch(rf"({HEX})\s+" + re.escape(expected_symbol), seed_body[k + 2])
        check(display and int(display.group(1), 16) == start and int(token.group(1), 16) == start
              and linked.sections[linked_symbol.st_shndx].name == ".seeds",
                "Seed symbol or map address differs")
    return {"sha256": digest(raw), "contributions": proven, "context_seed_contributions_verified": 2}


def linked_proof(linked, context, record, placements, seeds, map_raw):
    from .statistics_constructor_seeds import verify_linked_seeds

    check((linked.e_type, linked.e_machine, linked.e_flags) == (ET_DYN, EM_ARM, 0x05000002)
            and linked.needed_libraries() == [dso["name"] for dso in record["dsos"]], "Wrong ARM ELF type or DSO order")
    expected_names = {p["output"] for p in placements} | {".plt", ".dynamic", ".got", ".seeds", ".hash", ".dynsym", ".dynstr", ".rel.dyn", ".rel.plt"}
    check(Counter(s.name for s in linked.sections if s.is_alloc and s.sh_size) == Counter(expected_names), "Unexpected allocated sections")
    dynamic = linked.section(".dynamic")
    check((dynamic.sh_type, dynamic.sh_flags, dynamic.sh_addr) == (6, 3, 0x673aa0)
            and [value for tag, value in linked.dynamic_entries() if tag == 16] == [0],
            "Wrong dynamic section placement or DT_SYMBOLIC record")
    got, got_storage = got_context._section(linked, ".got", context["got"])
    plt, _ = got_context._section(linked, ".plt", context["plt"])
    sites = list(relocations(linked))
    actual_got = got_context._got_relocations(linked, sites, got, got_storage)
    check(got_context._multiset(actual_got) == got_context._multiset(context["got"]["relocations"])
            and not retail_got.normalize_relocations(linked, plt.sh_addr, plt.sh_size), "Complete GOT/PLT relocation roles differ")
    got_base, = [s for s in linked.symbols if s.name == "_GLOBAL_OFFSET_TABLE_"]
    check(got_base.table == ".symtab" and typed(got_base) == ("_GLOBAL_OFFSET_TABLE_", "0x673b88", 0, 0, 1, 2, False)
            and got_base.st_shndx == SHN_ABS, "Linked GOT origin differs")

    items = [s for s in linked.defined_symbols(".symtab") if s.st_bind]
    static = {s.name: s for s in items}
    imports = [s for s in linked.symbols if s.table == ".dynsym" and s.is_undefined and s.name]
    check(len(items) == len(static) and Counter(typed(s) for s in imports) ==
            Counter(tuple(row[key] for key in retail_got.SYMBOL_FIELDS) for row in context["imports"]), "Complete dynamic import identity differs")
    imports_by_name = {s.name: s for s in imports}
    records = {row["offset"]: row for row in actual_got}
    for binding in context["global_references"]:
        name, expected = binding["name"], binding["symbol"]
        symbol = imports_by_name[name] if expected["undefined"] else static[name]
        role = records[binding["offset"]]
        check(typed(symbol) == tuple(expected[key] for key in retail_got.SYMBOL_FIELDS)
                and (expected["undefined"] or name == VTABLE or symbol.st_shndx == SHN_ABS)
                and (role["raw_value"], role["type"], role["symbol"]) ==
                (binding["value"], binding["relocation_type"], name if expected["undefined"] else "")
                and int(binding["slot"], 16) == got.sh_addr + binding["offset"], f"Wrong named GOT role for {name}")
    validate_plt(linked, "memset", context["native_bindings"]["memset"])
    code_bindings = set(context["native_bindings"]) - {"memset"} | set(context["virtuals"])
    rows = {row[0]: tuple(row) for row in context["context_symbols"] if row[0] in code_bindings}
    check(set(rows) == code_bindings, "Statistics complete helper binding inventory differs")
    for name, exact_type in rows.items():
        check(static[name].st_shndx == SHN_ABS and typed(static[name]) == exact_type,
              f"Statistics incorrect native dependency binding {name}")

    data_out = {}
    code_out = {}
    allowed = {got.sh_addr + row["offset"] for row in actual_got}
    for row in placements:
        output, start, size = row["output"], row["address"], row["size"]
        kind = row["kind"]
        symbol = select(linked, row["symbol"], start | (kind == "code"), kind="code" if kind == "code" else "data")
        section = linked.sections[symbol.st_shndx]
        flags = {"code": 6, "string": 2, "table": 3}[kind]
        check((section.name, section.sh_addr, section.sh_size, section.sh_addralign, section.sh_flags, section.sh_type) ==
                (output, start, size, 4, flags, SHT_PROGBITS), f"Linked section shape differs for {output}")
        payload = linked.read_at(start, size)
        permissions = {"code": 5, "string": 4, "table": 6}[kind]
        measured = {"section": output, "address": hex(start), "size": size, "sha256": digest(payload),
                    "segment": file_segment(linked, section, permissions)}
        check(int(measured["segment"]["program_header"][6], 16) == permissions, f"Statistics {output} LOAD permissions differ")
        if kind == "table":
            table = context["vtable"]
            check(digest(payload) == table["sha256"] and typed(symbol) == (VTABLE, hex(start), size, 1, 1, 0, False), "Linked vtable differs")
            dyn, = [s for s in linked.symbols if s.table == ".dynsym" and s.name == VTABLE]
            check(typed(dyn) == typed(symbol) and dyn.st_shndx == symbol.st_shndx, "Vtable dynamic symbol differs")
            normalized = retail_got.normalize_relocations(linked, start, size)
            check(normalized == context["external_globals"][VTABLE]["relocations"]
                    and len(normalized) == 7, "Complete vtable dynamic relocations differ")
            allowed.update(start + r["offset"] for r in normalized)
            slot = int(table["got_slot"], 16)
            check(retail_got.normalize_relocations(linked, slot, 4) == table["got_relocations"]
                    and linked.read_at(slot, 4) == struct.pack("<I", start) and int(table["address_point"], 16) == start + 8,
                    "Linked vtable GOT/primary address point differs")
            measured["relocations"] = normalized
        elif kind == "string":
            check(digest(payload) == row["hash"] and typed(symbol) ==
                    (row["symbol"], hex(start), row["literal_size"], 0, 1, 0, False), "Linked compiler-owned string differs")
            check(not retail_got.normalize_relocations(linked, start, size), "Unexpected linked string relocation")
        else:
            scopes = context["selected"][symbol.name]
            check(symbol.is_thumb and (symbol.st_size, symbol.st_bind, symbol.st_other) == (100, 1, 0)
                    and digest(payload) == scopes["sha256"], "Wrong complete selected code bytes")
            modes = sorted([s.st_value - start, s.name] for s in linked.defined_symbols(".symtab")
                           if s.st_shndx == section.index and s.name in ("$a", "$t", "$d"))
            check(modes == record["retail_shape"]["mappings"], "Linked Thumb/literal mapping differs")
            assert_relocation_free(linked, symbol)
            dynamic_symbol, = [s for s in linked.symbols if s.table == ".dynsym" and s.name == symbol.name]
            check(typed(dynamic_symbol) == typed(symbol) and dynamic_symbol.st_shndx == symbol.st_shndx,
                  "Statistics selected dynamic code identity differs")
            for role in record["retail_shape"]["roles"]:
                off = role["offset"]
                if role["kind"] == "call":
                    check(retail_branch(payload, off, start + off, role["retail_opcode"]) ==
                            int(context["native_bindings"][role["symbol"]]["address"], 16) & ~1, "Linked call target differs")
                    continue
                (word,) = struct.unpack_from("<I", payload, off)
                consumer = role["ldr_offset"]
                (ldr,) = struct.unpack_from("<H", payload, consumer)
                check(ldr & 0xf800 == 0x4800 and ((start + consumer + 4) & ~3) + (ldr & 255) * 4 == start + off,
                        "Linked literal consumer differs")
                if role["kind"] == "gotpc":
                    check(start + record["retail_shape"]["gotpc_arch_pc_offset"] + word == got.sh_addr, "Linked GOTPC differs")
                elif role["kind"] == "got_brel":
                    check(got.sh_addr + word == int(context["vtable"]["got_slot"], 16), "Linked GOT_BREL differs")
                else:
                    check((got.sh_addr + word) & 0xffffffff == int(role["retail_string"], 16), "Linked GOTOFF differs")
        (code_out if kind == "code" else data_out)[row["symbol"]] = measured
    check(Counter(r.location for r in sites) == Counter(allowed), "Unexpected dynamic relocation outside context")
    return {"selected": code_out, "context_storage": data_out, "map": map_proof(map_raw, placements, seeds, linked),
            "seeds": verify_linked_seeds(linked, seeds, context),
            "dynamic": {"address": hex(dynamic.sh_addr), "dt_symbolic": True, "load": file_segment(linked, dynamic, 6)},
            "got": {"size": got.sh_size, "load": file_segment(linked, got, 6), "relocations": len(actual_got)},
            "plt": {"size": plt.sh_size, "load": file_segment(linked, plt, 5), "memset": context["native_bindings"]["memset"]},
            "imports": len(imports), "named_globals": len(context["global_references"]), "elf_sha256": digest(linked.data), "credit": ZERO}
