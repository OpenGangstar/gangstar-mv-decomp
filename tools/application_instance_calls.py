"""Closed object proof for the observed Application singleton getter.

No relocations are applied and no game/data/unit credit follows. Original
retail NOBITS identity, complete linked context, input provenance and all
selected linked bytes require independent later verification.
"""

import struct

from .elf import EM_ARM, ET_REL, SHN_ABS, SHT_REL
from .project import address, digest, relocations, symbol_bytes
from .nobits_globals import validate_descriptor

PROFILE = "application_instance_nobits_v1"
SELECTED = "_ZN11Application11GetInstanceEv"
GLOBAL = "gApplication"
GOT = "_GLOBAL_OFFSET_TABLE_"
OBJECT_BYTES = bytes.fromhex("024b034a7b449b58186870470400000000000000")


def _require(condition, message):
    if not condition:
        raise ValueError(message)


def _span(elf, section):
    _require(0 <= section.sh_offset <= section.sh_offset + section.sh_size <= len(elf.data),
             "truncated compiler section")
    return elf.data[section.sh_offset:section.sh_offset + section.sh_size]


def _validate(elf, symbols, external_functions, external_globals, profile):
    _require(type(profile) is str and profile == PROFILE
             and all(type(value) is int for value in (elf.e_type, elf.e_machine, elf.e_flags))
             and elf.e_type == ET_REL and elf.e_machine == EM_ARM
             and elf.e_flags == 0x05000000, "unsupported singleton profile or ELF header")
    _require(type(external_functions) is dict and not external_functions,
             "singleton profile has no external function dependencies")
    _require(type(external_globals) is dict and set(external_globals) == {GLOBAL},
             "singleton profile requires only gApplication")
    validate_descriptor(GLOBAL, external_globals[GLOBAL], profile=PROFILE)
    before = digest(elf.data)
    symbols = list(symbols)
    _require(len(symbols) == 1 and symbols[0].name == SELECTED,
             "select only Application::GetInstance")
    _require(all(section.index == i for i, section in enumerate(elf.sections)),
             "noncanonical compiler section indices")
    text_name = ".text." + SELECTED
    rel_name = ".rel" + text_name
    shapes = {
        "": (0, 0), ".text": (1, 6), ".data": (1, 3), ".bss": (8, 3),
        text_name: (1, 6), rel_name: (9, 0), ".comment": (1, 0),
        ".note.GNU-stack": (1, 0), ".ARM.attributes": (0x70000003, 0),
        ".shstrtab": (3, 0), ".symtab": (2, 0), ".strtab": (3, 0),
    }
    _require(len(elf.sections) == len(shapes)
             and {section.name for section in elf.sections} == set(shapes),
             "unexpected or duplicate compiler sections")
    sections = {section.name: section for section in elf.sections}
    payloads = []
    for section in elf.sections:
        _require(all(type(getattr(section, key)) is int for key in
                     ("index", "sh_type", "sh_flags", "sh_addr", "sh_offset", "sh_size",
                      "sh_link", "sh_info", "sh_addralign", "sh_entsize")),
                 "compiler section metadata must contain integers")
        _require((section.sh_type, section.sh_flags) == shapes[section.name]
                 and section.sh_addr == 0, "compiler section type/flags/address differs")
        if section.is_alloc and section.name != text_name:
            _require(section.sh_size == 0, "unselected allocated payload or dummy BSS")
        if section.name not in (rel_name, ".symtab"):
            _require(section.sh_link == section.sh_info == section.sh_entsize == 0,
                     "unexpected compiler metadata links or entries")
        if not section.is_nobits:
            _span(elf, section)
            if section.sh_size:
                payloads.append((section.sh_offset, section.sh_offset + section.sh_size))
    payloads.sort()
    _require(all(a[1] <= b[0] for a, b in zip(payloads, payloads[1:])),
             "overlapping compiler section payloads")
    text = sections[text_name]
    _require((text.sh_size, text.sh_addralign, text.sh_entsize) == (20, 4, 0)
             and _span(elf, text) == OBJECT_BYTES,
             "singleton complete instructions or implicit addends differ")
    selected = symbols[0]
    table = list(elf.symbols)
    _require(all(symbol.table == ".symtab" for symbol in table),
             "unexpected compiler symbol table")
    _require(all(type(getattr(symbol, key)) is int for symbol in table for key in
                 ("st_value", "st_size", "st_info", "st_other", "st_shndx")),
             "compiler symbol metadata must contain integers")
    symtab = sections[".symtab"]
    _require(symtab.sh_entsize == 16 and symtab.sh_addralign == 4
             and symtab.sh_size == len(table) * 16
             and symtab.sh_link == sections[".strtab"].index,
             "malformed compiler symbol table")
    matches = [symbol for symbol in table if symbol.name == SELECTED]
    _require(len(matches) == 1 and matches[0] == selected
             and selected.table == ".symtab" and selected.st_value == 1
             and selected.st_size == 20 and selected.st_bind == 1
             and selected.st_type == 2 and selected.st_other == 0
             and selected.st_shndx == text.index and selected.is_thumb
             and address(selected) == 0 and symbol_bytes(elf, selected) == OBJECT_BYTES,
             "singleton selected definition/Thumb extent differs")

    # Exhaustive symbol roles: no hidden implementation, local definition,
    # context replacement, extra mapping, visibility bits or import alias.
    expected = [("", 0, 0, 0, 0, 0, 0),
                ("ApplicationGetInstance.cpp", 0, 0, 0, 4, 0, SHN_ABS),
                (SELECTED, 1, 20, 1, 2, 0, text.index),
                (GOT, 0, 0, 1, 0, 0, 0), (GLOBAL, 0, 0, 1, 0, 0, 0),
                ("$t", 0, 0, 0, 0, 0, sections[".text"].index),
                ("$t", 0, 0, 0, 0, 0, text.index),
                ("$d", 12, 0, 0, 0, 0, text.index)]
    for name in (".text", ".data", ".bss", text_name, ".note.GNU-stack",
                 ".comment", ".ARM.attributes"):
        expected.append(("", 0, 0, 0, 3, 0, sections[name].index))
    metadata = [(s.name, s.st_value, s.st_size, s.st_bind, s.st_type, s.st_other,
                 s.st_shndx) for s in table]
    _require(sorted(metadata) == sorted(expected), "compiler symbol roles/metadata differ")
    _require(table and metadata[0] == ("", 0, 0, 0, 0, 0, 0)
             and symtab.sh_info == sum(s.st_bind == 0 for s in table)
             and all(s.st_bind == 0 for s in table[:symtab.sh_info])
             and all(s.st_bind != 0 for s in table[symtab.sh_info:]),
             "compiler local/global symbol partition differs")

    rel = sections[rel_name]
    _require(rel.sh_type == SHT_REL and rel.sh_entsize == 8 and rel.sh_size == 16
             and rel.sh_info == text.index and rel.sh_link == symtab.index
             and rel.sh_addralign == 4,
             "singleton requires one exact two-entry REL table")
    actual = list(relocations(elf))
    roles = [(12, 25, GOT, 4), (16, 26, GLOBAL, 0)]
    _require(len(actual) == 2, "extra or missing singleton relocation")
    for site, (offset, kind, name, addend) in zip(actual, roles):
        _require(site.section == rel_name and site.target_section == text.index
                 and site.location == offset and site.type_id == kind
                 and site.addend is None and site.overlap_width == 4
                 and site.symbol_table == ".symtab"
                 and 0 <= site.symbol_index < len(table)
                 and table[site.symbol_index].name == name
                 and struct.unpack_from("<I", OBJECT_BYTES, offset)[0] == addend,
                 "singleton relocation identity/extent/REL addend differs")

    # Full bytes are pinned, but independently record the actual consumer proof.
    first, second, add_pc, indexed, load, ret = struct.unpack_from("<6H", OBJECT_BYTES)
    _require(first & 0xF800 == 0x4800 and (first >> 8) & 7 == 3
             and 4 + (first & 255) * 4 == 12
             and second & 0xF800 == 0x4800 and (second >> 8) & 7 == 2
             and 4 + (second & 255) * 4 == 16
             and (add_pc, indexed, load, ret) == (0x447b, 0x589b, 0x6818, 0x4770)
             and struct.unpack_from("<I", OBJECT_BYTES, 12)[0] == 12 - 8,
             "unsupported singleton literal/GOT/dereference consumer")
    _require(digest(elf.data) == before, "singleton validation mutated original object")
    return {"profile": PROFILE, "object_sha256": before,
            "proof_scope": "object_only_no_credit", "symbols": [{
                "name": SELECTED, "section": text_name, "size": 20,
                "gotpc_consumer_pc_offset": 8, "global_dereference_offset": 8,
                "roles": [{"offset": o, "type": t, "symbol": n, "addend": a}
                          for o, t, n, a in roles]}]}


def validate_object(elf, symbols, external_functions, external_globals, *, profile=PROFILE):
    """Validate the original closed20-byte object without applying relocations."""
    try:
        return _validate(elf, symbols, external_functions, external_globals, profile)
    except (KeyError, TypeError, IndexError, AttributeError, struct.error) as error:
        raise ValueError(f"malformed singleton object or descriptor: {error}") from error
