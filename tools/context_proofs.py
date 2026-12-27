"""Helpers shared by the remaining closed verification profiles.

They prove the parts of a complete linked context that do not depend on the
profile: the pinned base record, program headers, file-backed LOAD coverage,
dynamic tables, typed absolute dependencies and the ordinary seed objects.
Nothing here grants match credit.
"""

import json
import struct

from .elf import EM_ARM, ET_REL, SHN_ABS, ElfFile
from .got_build import _unchanged
from .project import digest, relocations, retail_blob
from .statistics_constructor_link import file_segment


BASE = "config/android-arm-got-context.json"
BASE_SHA = "baab7b462d46aa05c8fc2a81a9ea1c1a290045db199c8d177d6d806ac5672a80"
COMMON = ("got", "plt", "global_references", "plt_imports", "imports")
ZERO = {"code_bytes": 0, "data_bytes": 0, "complete_units": 0}
SEEDS = {'global-seed': {'size': 32012,
                 'sha256': 'be9e9cb26702c5503e7e720e680cd7e1219356b4a34b556877393063bd6e113f',
                 'roles': 3195,
                 'role_sha256': 'c3c12607b5b4b525d330f941120f2dd6dd8b2317ffa63c98dd79e813ff37605e',
                 'public': {'name': 'seed_globals',
                            'st_value': 1,
                            'st_size': 32012,
                            'st_info': 18,
                            'st_other': 0,
                            'st_shndx': 1,
                            'table': '.symtab'}},
 'import-seed': {'size': 1220,
                 'sha256': '6ab5b13b28b830d988da4c7ecde0937d3f92756c199d57047aab9a4c35300f60',
                 'roles': 303,
                 'role_sha256': '205ebec728880c3cd4b718b7f0a3cccd41d92d843e74834afbbe1b2d538369af',
                 'public': {'name': 'seed_imports',
                            'st_value': 1,
                            'st_size': 1220,
                            'st_info': 18,
                            'st_other': 0,
                            'st_shndx': 1,
                            'table': '.symtab'}}}


def _require(condition, message):
    if not condition:
        raise ValueError(message)


def _same_typed(actual, expected):
    if type(actual) is not type(expected):
        return False
    if type(expected) is dict:
        return (all(type(key) is str for key in actual)
                and actual.keys() == expected.keys()
                and all(_same_typed(actual[key], value) for key, value in expected.items()))
    if type(expected) is list:
        return len(actual) == len(expected) and all(
            _same_typed(a, e) for a, e in zip(actual, expected))
    return actual == expected


def program_headers(elf):
    offset, = struct.unpack_from("<I", elf.data, 28)
    size, count = struct.unpack_from("<HH", elf.data, 42)
    _require(size == 32 and 0 < count and offset + size * count <= len(elf.data),
             "Invalid Achievement program table")
    return [struct.unpack_from("<8I", elf.data, offset + index * size) for index in range(count)]


def exact_file_load(elf, section, flags):
    coverage = file_segment(elf, section, flags)
    _, offset, _, _, file_size, mem_size, access, align = (int(v, 16) for v in coverage["program_header"])
    _require(access == flags and file_size <= mem_size and offset + file_size <= len(elf.data)
             and align & (align - 1) == 0, "Achievement LOAD permissions, extent or alignment differs")
    return coverage


def validate_dynamic(elf):
    dynamic, got, plt, rel, jump, dynsym, dynstr, hash_ = (elf.section(name) for name in
        (".dynamic", ".got", ".plt", ".rel.dyn", ".rel.plt", ".dynsym", ".dynstr", ".hash"))
    _require((dynamic.sh_type, dynamic.sh_flags, dynamic.sh_addr, dynamic.sh_entsize, dynamic.sh_link) ==
             (6, 3, 0x673AA0, 8, dynstr.index)
             and rel.sh_link == jump.sh_link == dynsym.index and jump.sh_info == plt.index
             and dynsym.sh_link == dynstr.index and hash_.sh_link == dynsym.index
             and (rel.sh_type, jump.sh_type, rel.sh_entsize, jump.sh_entsize, dynsym.sh_entsize) == (9, 9, 8, 8, 16)
             and (rel.sh_size, jump.sh_size) == (3194 * 8, 303 * 8)
             and rel.sh_addr + rel.sh_size == jump.sh_addr, "Achievement dynamic tables differ")
    _require([p for p in program_headers(elf) if p[0] == 2] ==
             [(2, dynamic.sh_offset, dynamic.sh_addr, dynamic.sh_addr, dynamic.sh_size, dynamic.sh_size, 6, 4)],
             "Achievement PT_DYNAMIC does not describe .dynamic")
    tags = list(elf.dynamic_entries())
    expected = {2: jump.sh_size, 3: got.sh_addr, 4: hash_.sh_addr, 5: dynstr.sh_addr, 6: dynsym.sh_addr,
                10: dynstr.sh_size, 11: 16, 16: 0, 17: rel.sh_addr, 18: rel.sh_size, 19: 8, 20: 17, 23: jump.sh_addr}
    _require(all([v for t, v in tags if t == key] == [value] for key, value in expected.items())
             and tags[-1:] == [(0, 0)] and not any(t in {7, 8, 9, 22} for t, _ in tags),
             "Achievement runtime dynamic tag or pointer differs")
    relative = [v for t, v in tags if t == 0x6FFFFFFA]
    _require(relative in ([], [3187]), "Achievement DT_RELCOUNT differs")
    if relative:
        info = [value for _, value in struct.iter_unpack("<II", elf.read_at(rel.sh_addr, rel.sh_size))]
        _require(info[:3187] == [23] * 3187 and all(value & 255 == 21 for value in info[3187:]),
                 "Achievement DT_RELCOUNT does not delimit the RELATIVE prefix")


def absolute_pair(elf, name, address, size, info):
    symbols = [s for s in elf.symbols if s.name == name]
    _require(len(symbols) == 2 and {s.table for s in symbols} == {'.symtab', '.dynsym'} and
             all((s.st_shndx, s.st_value, s.st_size, s.st_info, s.st_other) == (SHN_ABS, address, size, info, 0)
                 for s in symbols), f'LoadMetatypes typed absolute dependency differs: {name}')


def validate_live_input(retail, path, hashes):
    _require(retail_blob(path) == retail.data, 'LoadMetatypes retail input changed')
    _unchanged(hashes)


def _integer_fields(obj, names):
    _require(all(type(getattr(obj, name)) is int for name in names),
             "OnSpawn context requires exact integer metadata")


def _section_bytes(elf, section):
    _integer_fields(section, ("index", "sh_type", "sh_flags", "sh_addr", "sh_offset",
                              "sh_size", "sh_link", "sh_info", "sh_addralign", "sh_entsize"))
    _require(section.sh_type != 8 and section.sh_size > 0
             and 0 <= section.sh_addr < section.sh_addr + section.sh_size <= 0x100000000
             and 0 <= section.sh_offset <= section.sh_offset + section.sh_size <= len(elf.data)
             and section.sh_addralign > 0
             and section.sh_addralign & (section.sh_addralign - 1) == 0,
             "OnSpawn context section bounds/storage/alignment differ")
    return elf.data[section.sh_offset:section.sh_offset + section.sh_size]


def measure_seed_objects(global_object, import_object):
    """Record real seed objects for later review; do not accept guessed pins."""
    measurements = {}
    for stem, value, public_name in (("global-seed", global_object, "seed_globals"),
                                     ("import-seed", import_object, "seed_imports")):
        elf = value if isinstance(value, ElfFile) else ElfFile.load(str(value))
        _integer_fields(elf, ("e_type", "e_machine", "e_flags"))
        _require(type(elf.data) is bytes
                 and (elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000),
                 "OnSpawn experimental seed ARM header differs")
        allocated = [s for s in elf.sections if s.is_alloc and s.sh_size]
        _require(len(allocated) == 1 and allocated[0].name == ".text",
                 "OnSpawn experimental seed contains extra allocated payload")
        text, = allocated
        raw = _section_bytes(elf, text)
        _require((text.sh_type, text.sh_flags, text.sh_addr, text.sh_link,
                  text.sh_info, text.sh_entsize) == (1, 6, 0, 0, 0, 0),
                 "OnSpawn experimental seed text role differs")
        public = [s for s in elf.defined_symbols(".symtab") if s.st_bind > 0]
        for symbol in public:
            _integer_fields(symbol, ("st_value", "st_size", "st_info", "st_other", "st_shndx"))
        _require(len(public) == 1 and public[0].name == public_name
                 and (public[0].st_value, public[0].st_size, public[0].st_info,
                      public[0].st_other, public[0].st_shndx) == (1, text.sh_size, 0x12, 0, text.index),
                 "OnSpawn experimental seed public definition differs")
        _require(not any(s.st_size and s.name != public_name and s.st_type in (1, 2)
                         for s in elf.defined_symbols(".symtab")),
                 "OnSpawn experimental seed has hidden definitions")
        rows = []
        for site in relocations(elf):
            table = [s for s in elf.symbols if s.table == site.symbol_table]
            _integer_fields(site, ("location", "type_id", "symbol_index", "overlap_width"))
            _require(site.symbol_table == ".symtab" and site.target_section == text.index
                     and site.addend is None and site.overlap_width == 4
                     and 0 <= site.location <= text.sh_size - 4
                     and 0 <= site.symbol_index < len(table),
                     "OnSpawn experimental seed relocation framing differs")
            symbol = table[site.symbol_index]
            _integer_fields(symbol, ("st_value", "st_size", "st_info", "st_other", "st_shndx"))
            rows.append([site.location, site.type_id, symbol.name, symbol.st_value, symbol.st_size,
                         symbol.st_info, symbol.st_other, symbol.st_shndx, text.name,
                         raw[site.location:site.location + 4].hex()])
        measurements[stem] = {"size": text.sh_size, "sha256": digest(raw),
                              "roles": len(rows), "role_sha256": digest(json.dumps(
                                  rows, separators=(",", ":")).encode()),
                              "public": dict(vars(public[0]))}
    return measurements


def validate_seed_objects(global_object, import_object):
    """Require both original seed bodies/public metadata/all relocation roles."""
    _require(_same_typed(measure_seed_objects(global_object, import_object), SEEDS),
             "OnSpawn complete measured seed pins differ")
