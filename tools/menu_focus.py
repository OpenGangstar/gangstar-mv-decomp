"""Closed original-address verification for the three Miami menu focus methods."""
from collections import Counter
import json
import os
from pathlib import Path
import re
import shutil
import struct
from tempfile import mkdtemp

from . import got_context, retail_got
from .achievement_update_rule import exact_file_load, program_headers, validate_dynamic
from .branch_fingerprint import direct_branch
from .character_onspawn_context import validate_seed_objects
from .elf import ElfFile, EM_ARM, ET_DYN, ET_REL, SHN_ABS
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .load_spawn_points import BASE, BASE_SHA, COMMON, ZERO
from .nobits_globals import _same_typed
from .project import ROOT, assert_relocation_free, digest, relocations, retail_blob, select, symbol_bytes
from .statistics_constructor_context import canonical_sha
from .statistics_constructor_link import map_proof, typed
from .statistics_constructor_seeds import verify_linked_seeds
from .thumb_calls import retail_bindings

MODE = 'miami_menu_focus_v1'
PROFILE = 'miami-menu-focus-v1'
UNIT = 'menu-focus-family'
SOURCE = 'src/game/ui/MenuFocusFamily.cpp'
CONTEXT = 'config/android-arm-menu-focus-context.json'
SOURCE_SHA = '2fa96713e1823b380535153a80ed3883d70136861f07e94389c7b82a9f393cc9'
CONTEXT_SHA = 'ac978e38e2ea18668554509e6d2e49a10968f9eafce10b54e4fb949f243d38ae'
SELECTED = ('_ZN5Menus8Services8GotFocusEv', '_ZN5Menus5Infos8GotFocusEv', '_ZN5Menus7Options8GotFocusEv')
FLAGS = ['-O2', '-march=armv5te', '-mthumb', '-fPIC', '-ffunction-sections', '-fdata-sections',
         '-fno-exceptions', '-fno-unwind-tables', '-fno-asynchronous-unwind-tables', '-mtune=xscale']
OBJECT = '../menu-focus-family.o'
GOT_ORIGIN = 0x673B88
GOT_NAME = '_GLOBAL_OFFSET_TABLE_'
FRAME_HELPER = '_ZN7Widgets6IGMenu9GoToFrameEPKc'
IDENT = b'\x7fELF\x01\x01\x01' + bytes(9)
GNU_TRAILER = {'.comment': (1, 1, 0), '.ARM.attributes': (0x70000003, 1, 0),
               '.shstrtab': (3, 1, 0), '.symtab': (2, 4, 16), '.strtab': (3, 1, 0)}
GNU_STACK = (0x6474E551, 0, 0, 0, 0, 0, 7, 4)
LOAD_GROUPS = {
    ('.plt',): 5, ('.infos_focus', '.options_focus', '.services_focus'): 5,
    ('.focus_map',): 4, ('.focus_show5', '.focus_show4'): 4, ('.dynamic', '.got'): 6,
    ('.seeds',): 5, ('.hash', '.dynsym', '.dynstr', '.rel.dyn', '.rel.plt'): 4,
}


def require(ok, message):
    if not ok:
        raise ValueError(message)


def validate_spec(spec, root=ROOT):
    raw = (root / CONTEXT).read_bytes()
    require(digest(raw) == CONTEXT_SHA, 'MenuFocus context manifest differs')
    record = json.loads(raw)
    symbols = {name: {'kind': 'code', 'address': hex(row['start'] | 1)} for name, row in record['selected'].items()}
    expected = {'source': SOURCE, 'flags': FLAGS, 'symbols': symbols, 'verification_mode': MODE,
                'context': CONTEXT, 'context_sha256': CONTEXT_SHA, 'external_globals': {},
                'external_functions': record['external_functions']}
    require(_same_typed(spec, expected) and tuple(spec['symbols']) == SELECTED
            and record['profile'] == PROFILE and _same_typed(record['credit'], ZERO),
            'MenuFocus closed verification specification differs')
    require(digest((root / SOURCE).read_bytes()) == SOURCE_SHA, 'MenuFocus canonical source differs')
    return record


def validate_unit_record(spec, runtime, record, *, symbol=None):
    if symbol is not None:
        require(symbol in SELECTED, 'MenuFocus unknown game identity')
    rows = (record['selected'][symbol],) if symbol is not None else record['selected'].values()
    require(any(_same_typed(runtime, {
        'origin': 'game', 'section': '.text', 'size': row['size'], 'sha256': row['retail_sha256'],
        'verification': 'got_linked_code', 'context_profile': PROFILE, 'context_sha256': spec['context_sha256'],
        'external_functions': record['external_functions'], 'external_globals': {},
    }) for row in rows), 'MenuFocus verification record differs')
    return record['external_functions']


def expand(record, root=ROOT):
    raw = (root / BASE).read_bytes()
    require(digest(raw) == BASE_SHA == record['anchor_sha256'], 'MenuFocus shared GOT context differs')
    base = json.loads(raw)
    require(base['retail'] == record['retail'] and base['dsos'] == record['dsos']
            and base['context_symbol_fields'] == retail_got.SYMBOL_FIELDS, 'MenuFocus anchor metadata differs')
    declarations = [row for row in base['context_symbols'] if row[0] not in SELECTED]
    require(len(declarations) == len(base['context_symbols']) - len(SELECTED), 'MenuFocus declaration inventory differs')
    for index, row in record['counterparts']:
        declarations.insert(index, row)
    require(canonical_sha(declarations) == record['declarations_sha256'], 'MenuFocus declaration ordering differs')
    return {**{k: base[k] for k in COMMON}, 'context_symbols': declarations,
            'context_symbol_fields': retail_got.SYMBOL_FIELDS, 'schema_version': 1, 'profile': PROFILE,
            'credit': ZERO, 'retail': record['retail']}


def placements(record, owner=OBJECT):
    return sorted([
        *[{'kind': 'code', 'input': row['input'], 'output': row['output'], 'owner': owner,
           'address': row['start'], 'size': row['size'], 'display': row['display']}
          for row in record['selected'].values()],
        *[{'kind': 'data', 'input': row['input'], 'output': row['output'], 'owner': owner,
           'address': row['address'], 'size': row['size'], 'display': None}
          for row in record['string_pools'].values()],
    ], key=lambda row: row['address'])


def mapping(elf, section, start, row):
    actual = [(s.st_value - start, s.name, s.st_info, s.st_size, s.st_other)
              for s in elf.defined_symbols('.symtab') if s.st_shndx == section.index
              and start <= s.st_value < start + row['size'] and s.name.startswith(('$a', '$t', '$d'))]
    require(actual == [(0, '$t', 0, 0, 0), (row['pool_start'], '$d', 0, 0, 0)], 'MenuFocus code/data mapping differs')


def section_bytes(elf, section):
    return elf.data[section.sh_offset:section.sh_offset + section.sh_size]


def validate_pool(elf, row, *, linked):
    start = row['address'] if linked else 0
    name = row['output'] if linked else row['input']
    section = elf.section(name)
    require(section is not None and (section.sh_type, section.sh_flags, section.sh_addr, section.sh_size,
                                    section.sh_addralign, section.sh_entsize) == (1, 2, start, row['size'], 4, 0)
            and section_bytes(elf, section).hex() == row['bytes'], f'MenuFocus string bytes or padding differ: {name}')
    symbols = [(s.name, s.st_value, s.st_size, s.st_info, s.st_other)
               for s in elf.symbols if s.table == '.symtab' and s.st_shndx == section.index]
    expected = [(row['symbol'], start, len(bytes.fromhex(row['bytes']).rstrip(b'\0')) + 1, 1, 0),
                (row['anchor'], start, 0, 0, 0), ('', start, 0, 3, 0)]
    require(Counter(symbols) == Counter(expected), f'MenuFocus compiler string owner/anchor differs: {name}')
    return section


def validate_object(elf, record):
    require((elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000),
            'MenuFocus requires an original ARM EABI5 ET_REL object')
    syms = [s for s in elf.symbols if s.table == '.symtab']
    imports = [s for s in syms if s.st_bind and s.is_undefined]
    require(Counter(s.name for s in imports) == Counter(set(record['external_functions']) | {GOT_NAME})
            and all((s.st_value, s.st_size, s.st_info, s.st_other, s.st_shndx) == (0, 0, 16, 0, 0) for s in imports)
            and Counter(s.name for s in syms if s.st_bind and not s.is_undefined) == Counter(SELECTED)
            and [s.name for s in syms if s.st_type == 4] == [Path(SOURCE).name],
            'MenuFocus original defined or undefined symbols differ')
    sites = list(relocations(elf))
    pool_sections = {row['anchor']: validate_pool(elf, row, linked=False).index
                     for row in record['string_pools'].values()}
    allocations = set(pool_sections.values())
    rel_sections = set()
    total_fixed = 0
    for name, row in record['selected'].items():
        s = select(elf, name, 1, kind='code')
        code = elf.sections[s.st_shndx]
        allocations.add(code.index)
        require((s.st_size, s.st_info, s.st_other) == (row['size'], 18, 0) and
                (code.name, code.sh_type, code.sh_flags, code.sh_addr, code.sh_size, code.sh_addralign, code.sh_entsize)
                == (row['input'], 1, 6, 0, row['size'], 4, 0), 'MenuFocus original selected allocation differs')
        mapping(elf, code, 0, row)
        rel = elf.section('.rel' + code.name)
        require(rel is not None and (rel.sh_type, rel.sh_flags, rel.sh_addr, rel.sh_size, rel.sh_info,
                rel.sh_addralign, rel.sh_entsize, elf.sections[rel.sh_link].name)
                == (9, 0, 0, 8 * len(row['roles']), code.index, 4, 8, '.symtab'),
                'MenuFocus original REL framing differs')
        rel_sections.add(rel.index)
        body = symbol_bytes(elf, s)
        own_sites = [r for r in sites if r.target_section == code.index]
        for site, (offset, kind, target, word) in zip(own_sites, row['roles'], strict=True):
            entry = syms[site.symbol_index]
            require((site.location, site.type_id, site.section, site.symbol_table, site.addend, site.overlap_width,
                     entry.name, body[offset:offset + 4].hex()) ==
                    (offset, kind, rel.name, '.symtab', None, 4, target, word), 'MenuFocus original REL role differs')
            if kind == 24:
                require((entry.st_shndx, entry.st_info, entry.st_other, entry.st_value, entry.st_size)
                        == (pool_sections[target], 0, 0, 0, 0), 'MenuFocus original local GOTOFF anchor differs')
            else:
                require(entry in imports, 'MenuFocus original external REL owner differs')
        skip = {i for offset, _, _, _ in row['roles'] for i in range(offset, offset + 4)}
        fixed = bytes(value for i, value in enumerate(body) if i not in skip)
        require(len(fixed) == row['fixed_bytes'] and digest(fixed) == row['fixed_sha256']
                and digest(body) == row['object_sha256'], 'MenuFocus original fixed or complete bytes differ')
        total_fixed += len(fixed)
    require(total_fixed == 376 and len(sites) == 39 and len(allocations) == 6
            and allocations == {s.index for s in elf.sections if s.is_alloc and s.sh_size}
            and rel_sections == {s.index for s in elf.sections if s.sh_type in (4, 9)}
            and digest(elf.data) == record['original_sha256'], 'MenuFocus whole original or allocation inventory differs')


def literal(body, start, load, pool):
    word, = struct.unpack_from('<H', body, load)
    require(word & 0xF800 == 0x4800 and ((start + load + 4) & ~3) + (word & 255) * 4 == start + pool,
            'MenuFocus aligned literal consumer differs')
    return struct.unpack_from('<I', body, pool)[0]


def consumers(body, name, row, record):
    start = row['start']
    expected = record['got_consumers'][name]
    delta = literal(body, start, expected['load'], row['pool_start'])
    add = expected['add']
    require(start + add + 4 + delta == GOT_ORIGIN and body[add:add + 2] == b'\x7d\x44',
            'MenuFocus GOT origin consumer differs')
    references = {}
    for string, role in expected['strings'].items():
        value = literal(body, start, role['load'], role['offset'])
        add = role['add']
        address = record['string_pools'][string]['address']
        require(body[add:add + 2] == b'\x69\x18' and (GOT_ORIGIN + value) & 0xFFFFFFFF == address,
                f'MenuFocus GOTOFF consumer differs: {string}')
        references[string] = hex(address)
    for off, kind, helper, _ in row['roles']:
        if kind == 10:
            at = int(record['external_functions'][helper]['address'], 16)
            require(direct_branch(body, off, start + off, 'thumb') == (4, 0xF000D000, at & ~1),
                    f'MenuFocus direct Thumb helper differs: {helper}')
    return references

def validate_external_show4(elf, record):
    reader = record['external_show4']
    at = int(reader['thumb'], 16)
    start = at & ~1
    body = symbol_bytes(elf, select(elf, reader['symbol'], at, kind='code'))
    pool = record['string_pools']['Show4']['address']
    require(len(body) == reader['size'] and digest(body) == reader['sha256']
            and int(reader['target'], 16) == pool
            and start + 0x28 == 0x35AF9C
            and 0x35AF9C + literal(body, start, 0x1E, 0x104) == GOT_ORIGIN
            and (GOT_ORIGIN + literal(body, start, 0x74, 0x120)) & 0xFFFFFFFF == pool
            and body[0x78:0x7A] == b'\x71\x18'
            and direct_branch(body, 0x7A, start + 0x7A, 'thumb')
            == (4, 0xF000D000, int(record['external_functions'][FRAME_HELPER]['address'], 16) & ~1),
            'MenuFocus independent Map Show4 consumer differs')


def validate_retail(elf, spec, record):
    context = expand(record)
    require(digest(elf.data) == record['retail']['sha256']
            and elf.needed_libraries() == [r['name'] for r in record['dsos']]
            and retail_bindings(elf, spec) == record['external_functions']
            and retail_got._inventory_tables(elf) == tuple(context[k] for k in COMMON),
            'MenuFocus retail context or helper SHA differs')
    for name, row in record['selected'].items():
        symbol = select(elf, name, row['start'] | 1, kind='code')
        section = elf.sections[symbol.st_shndx]
        body = symbol_bytes(elf, symbol)
        assert_relocation_free(elf, symbol)
        require((symbol.st_size, symbol.st_info, symbol.st_other, section.name, section.sh_flags)
                == (row['size'], 18, 0, '.text', 6) and digest(body) == row['retail_sha256'],
                'MenuFocus retail selected extent or bytes differ')
        exact_file_load(elf, section, 5)
        mapping(elf, section, row['start'], row)
        consumers(body, name, row, record)
    for label, pool in record['string_pools'].items():
        start, size = pool['address'], pool['size']
        ro = elf.section_for_address(start)
        require(ro.name == '.rodata' and ro.contains(start + size - 1)
                and not retail_got.normalize_relocations(elf, start, size)
                and elf.read_at(start, size).hex() == pool['bytes'], f'MenuFocus retail {label} pool differs')
    validate_external_show4(elf, record)
    return record


def raw_header(raw):
    require(len(raw) >= 52 and raw[:16] == IDENT, 'MenuFocus linked ELF identification differs')
    values = struct.unpack_from('<HHIIIIIHHHHHH', raw, 16)
    typ, machine, version, entry, phoff, shoff, flags, ehsize, phsize, phnum, shsize, shnum, shstr = values
    require((typ, machine, version, entry, flags) == (ET_DYN, EM_ARM, 1, 0xB094C0, 0x05000002),
            'MenuFocus linked ELF header or entry differs')
    phend, shend = phoff + phsize * phnum, shoff + shsize * shnum
    require((ehsize, phoff, phsize, phnum, shsize, shnum, shstr) == (52, 52, 32, 9, 40, 21, 18)
            and phend <= shoff and shoff % 4 == 0 and shend <= len(raw), 'MenuFocus PHT/SHT framing differs')
    rows = [struct.unpack_from('<10I', raw, shoff + 40 * i) for i in range(shnum)]
    require(rows[0] == (0,) * 10, 'MenuFocus non-null section zero')
    start, length = rows[shstr][4:6]
    require(rows[shstr][1:4] == (3, 0, 0) and 0 < start < start + length <= len(raw),
            'MenuFocus malformed section-name table')
    names = raw[start:start + length]
    require(names[:1] == names[-1:] == b'\0', 'MenuFocus malformed section-name strings')
    ranges = [(0, phend, 'ELF header/PHT'), (shoff, shend, 'SHT')]
    for no, kind, _, addr, off, size, _, _, align, _ in rows[1:]:
        end = names.find(b'\0', no)
        require(end > no and kind not in (0, 8) and 0 < off <= len(raw) - size and size > 0
                and align > 0 and align & (align - 1) == 0 and off % align == addr % align == 0,
                'MenuFocus malformed raw section interval')
        ranges.append((off, off + size, names[no:end].decode('ascii')))
    ordered = sorted(ranges)
    require(all(left[1] <= right[0] for left, right in zip(ordered, ordered[1:])), 'MenuFocus overlapping file intervals')
    require(ordered[-1][1] == len(raw) and
            all(not any(raw[left[1]:right[0]]) for left, right in zip(ordered, ordered[1:])),
            'MenuFocus unowned file gap or trailer differs')
    return phend, shoff, shend


def validate_header_layout(elf, record):
    phend, shoff, shend = raw_header(elf.data)
    sections = {s.name: s for s in elf.sections[1:]}
    alloc = {name for group in LOAD_GROUPS for name in group}
    require(len(sections) == 20 and set(sections) == alloc | set(GNU_TRAILER),
            'MenuFocus allocated section or GNU trailer inventory differs')
    for name, (kind, align, stride) in GNU_TRAILER.items():
        s = sections[name]
        require((s.sh_type, s.sh_flags, s.sh_addr, s.sh_addralign, s.sh_entsize) == (kind, 0, 0, align, stride)
                and (name == '.symtab' or (s.sh_link, s.sh_info) == (0, 0)), 'MenuFocus GNU trailer section differs')
    comment, attrs, shstr, sym, strings = (sections[name] for name in GNU_TRAILER)
    require((shstr.index, sym.index, strings.index, sym.sh_link) == (18, 19, 20, 20)
            and section_bytes(elf, comment) == b'\0GCC: (GNU) 4.4.0\0' * 3
            and section_bytes(elf, attrs).hex() == '4128000000616561626900011e0000000535544500060409011204140115011703180119011a011e02'
            and comment.sh_offset + comment.sh_size == attrs.sh_offset
            and attrs.sh_offset + attrs.sh_size == shstr.sh_offset
            and 0 <= shoff - (shstr.sh_offset + shstr.sh_size) < 4 and shend == sym.sh_offset
            and sym.sh_offset + sym.sh_size == strings.sh_offset and strings.sh_offset + strings.sh_size == len(elf.data),
            'MenuFocus GNU trailer framing differs')
    headers = program_headers(elf)
    dynamic = sections['.dynamic']
    require(headers[-2:] == [(2, dynamic.sh_offset, dynamic.sh_addr, dynamic.sh_addr,
                              dynamic.sh_size, dynamic.sh_size, 6, 4), GNU_STACK]
            and [list(header) for header in headers] == record['linked_program_headers'],
            'MenuFocus complete LOAD/PT_DYNAMIC/GNU_STACK inventory differs')
    loads = []
    for i, ((names, flags), ph) in enumerate(zip(LOAD_GROUPS.items(), headers[:-2], strict=True)):
        kind, off, address, physical, fsize, msize, actual_flags, align = ph
        first, last = sections[names[0]], sections[names[-1]]
        head = first.sh_addr & ~4095 if i == 0 else first.sh_addr
        require((kind, address, physical, fsize, msize, actual_flags, align) ==
                (1, head, head, last.sh_addr + last.sh_size - head, fsize, flags, 4096),
                'MenuFocus LOAD extent or permissions differ')
        cursor = phend if i == 0 else off
        for name in names:
            section = sections[name]
            require(exact_file_load(elf, section, flags)['index'] == i
                    and cursor <= section.sh_offset and not any(elf.data[cursor:section.sh_offset]),
                    'MenuFocus unowned loaded gap or section owner differs')
            cursor = section.sh_offset + section.sh_size
        require(cursor == off + fsize, 'MenuFocus unowned LOAD tail differs')
        loads.append([i, digest(elf.data[off:off + fsize])])
    require(loads == record['linked_full_load_sha256'], 'MenuFocus complete LOAD bytes differ')
    validate_dynamic(elf)
    return loads


def absolute_helper(elf, name, row):
    address = int(row['address'], 16)
    found = [s for s in elf.symbols if s.name == name and s.table in ('.symtab', '.dynsym')]
    require(len(found) == 2 and {s.table for s in found} == {'.symtab', '.dynsym'}
            and all((s.st_value, s.st_size, s.st_info, s.st_other, s.st_shndx)
                    == (address, row['size'], 18, 0, SHN_ABS) for s in found),
            f'MenuFocus typed absolute helper differs: {name}')
    require(not any(p[0] == 1 and p[2] < (address & ~1) + row['size'] and (address & ~1) < p[2] + p[5]
                    for p in program_headers(elf)), 'MenuFocus helper is accidentally loaded')


def validate_linked(elf, record, context, seeds, map_raw, *, owner=OBJECT, retail=None):
    loads = validate_header_layout(elf, record)
    selected = [select(elf, name, row['start'] | 1, kind='code') for name, row in record['selected'].items()]
    profile = {**got_context.PROFILE, 'name': PROFILE,
               'selected': {name: {'address': row['start'] | 1, 'size': row['size'], 'sha256': row['retail_sha256']}
                            for name, row in record['selected'].items()}}
    got_context._validate_linked_context(elf, context, selected, profile=profile)
    sites = list(relocations(elf))
    require(len(sites) == 3497 and all(GOT_ORIGIN <= r.location < GOT_ORIGIN + 14000 for r in sites)
            and elf.needed_libraries() == [r['name'] for r in record['dsos']], 'MenuFocus loader context differs')
    references = []
    for s in selected:
        row = record['selected'][s.name]
        section = elf.sections[s.st_shndx]
        public = [x for x in elf.defined_symbols('.dynsym') if x.name == s.name]
        require((section.name, section.sh_addr, section.sh_size, section.sh_type, section.sh_flags, section.sh_addralign)
                == (row['output'], row['start'], row['size'], 1, 6, 4) and len(public) == 1
                and public[0].st_shndx == section.index and typed(public[0]) == typed(s),
                'MenuFocus selected output/export differs')
        mapping(elf, section, row['start'], row)
        references.append(consumers(symbol_bytes(elf, s), s.name, row, record))
    require(sum(len(r) for r in references) == 4 and [r['Show4'] for r in references if 'Show4' in r]
            == [record['external_show4']['target']] * 2, 'MenuFocus shared Show4 identity differs')
    for name, row in record['external_functions'].items():
        absolute_helper(elf, name, row)
    for pool in record['string_pools'].values():
        validate_pool(elf, pool, linked=True)
    if retail is not None:
        validate_external_show4(retail, record)
        for name in ('.got', '.plt', *(p['output'] for p in record['string_pools'].values())):
            section = elf.section(name)
            require(elf.read_at(section.sh_addr, section.sh_size) == retail.read_at(section.sh_addr, section.sh_size),
                    f'MenuFocus live linked {name} bytes differ')
    require(len(elf.data) == record['linked_size'] and digest(elf.data) == record['linked_sha256'],
            'MenuFocus whole original-address ELF differs')
    require(sum(line.strip() == b'LOAD ' + owner.encode('ascii') for line in map_raw.splitlines()) == 1,
            'MenuFocus sole compiler original LOAD differs')
    return {'elf_sha256': digest(elf.data), 'load_sha256': loads, 'references': references,
            'seed_proof': verify_linked_seeds(elf, seeds, context),
            'map': map_proof(map_raw, placements(record, owner), seeds, elf), 'credit': ZERO}


def render(context, record):
    lines = ['SECTIONS {', ' .plt 0x27e3c8 : { *(.plt) }']
    lines.extend(f' {r["output"]} {r["address"]:#x} : {{ "{OBJECT}"({r["input"]}) }}' for r in placements(record))
    lines.extend([' .dynamic 0x673aa0 : { *(.dynamic) }', ' .got 0x673b88 : { *(.got.plt) *(.got) }',
                  ' .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }',
                  ' .hash 0xc00000 : { *(.hash) }', ' .dynsym : { *(.dynsym) }', ' .dynstr : { *(.dynstr) }',
                  ' .rel.dyn : { *(.rel.dyn) *(.rel.got) }', ' .rel.plt : { *(.rel.plt) }', '}', ''])
    return {**retail_got._render_sources(context), 'script': ('context.ld', '\n'.join(lines))}


def validate_live_input(retail, path, hashes):
    require(retail_blob(path) == retail.data, 'MenuFocus retail input changed')
    _unchanged(hashes)


def build_context(obj, output, spec, *, tool, retail=None):
    record = validate_spec(spec)
    obj, output = Path(obj).absolute(), Path(output).absolute()
    require(obj.name == UNIT + '.o' and output.name == UNIT + '.elf' and obj.parent == output.parent and
            not obj.is_symlink() and not output.is_symlink(), 'MenuFocus compiler or linker paths differ')
    original = ElfFile.load(str(obj))
    validate_object(original, record)
    if retail is not None:
        validate_retail(retail, spec, record)
    context = expand(record)
    binaries = {name: _binary(name) for name in ('gcc', 'as', 'ld')}
    dsos = _dsos(binaries['gcc'])
    require([{'name': path.name, 'size': path.stat().st_size, 'sha256': digest(path.read_bytes())} for path in dsos] ==
            record['dsos'] and all(ElfFile.load(str(path)).soname() == path.name for path in dsos),
            'MenuFocus pinned NDK DSO identities or order differ')
    directory = Path(mkdtemp(prefix=UNIT + '.context-', dir=output.parent))
    require(directory.resolve() == directory and (directory / OBJECT).resolve() == obj,
            'MenuFocus context directory is not canonical')
    inputs = [obj, ROOT / SOURCE, ROOT / CONTEXT, ROOT / BASE, *binaries.values(), *dsos]
    retail_path = Path(retail.path).resolve() if retail is not None else None
    if retail_path is not None and retail_path.is_file():
        inputs.append(retail_path)
    require(not output.exists() or all(not output.samefile(path) for path in inputs), 'MenuFocus output aliases an input')
    hashes = _hashes(inputs)
    require(hashes[str(obj)] == digest(original.data) and hashes[str((ROOT / SOURCE).resolve())] == SOURCE_SHA and
            hashes[str((ROOT / CONTEXT).resolve())] == CONTEXT_SHA and hashes[str((ROOT / BASE).resolve())] == BASE_SHA,
            'MenuFocus validated input changed')
    if retail_path is not None and retail_path.is_file():
        validate_live_input(retail, retail_path, hashes)
    sources = {}
    for role, (name, text) in render(context, record).items():
        raw = text.encode('ascii')
        require(record['artifacts'][role] == {'name': name, 'size': len(raw), 'sha256': digest(raw)},
                'MenuFocus regenerated context input differs')
        sources[role] = path = directory / name
        with path.open('xb') as handle:
            handle.write(raw)
    hashes.update(_hashes(sources.values()))
    commands = []

    def run(name, *args, **kwargs):
        _unchanged(hashes)
        result = tool(name, *args, cwd=directory, **kwargs)
        require(result.returncode == 0 and list(map(str, result.args[1:])) == list(map(str, args)) and
                Path(shutil.which(result.args[0]) or result.args[0]).resolve() == binaries[name],
                'MenuFocus context native command differs')
        commands.append(list(map(str, result.args)))
        _unchanged(hashes)
        return result

    for name in ('as', 'ld'):
        version = run(name, '--version', capture_output=True, text=True).stdout.splitlines()
        require(version and re.search(r'\b2\.19(?:\D|$)', version[0]), 'MenuFocus requires GNU binutils 2.19')
    seeds = {}
    for role in ('global_source', 'import_source'):
        path = sources[role].with_suffix('.o')
        run('gcc', *retail_got.HARNESS_FLAGS, '-c', sources[role], '-o', path.name)
        hashes.update(_hashes([path]))
        seeds[path.name] = ElfFile.load(str(path))
    validate_seed_objects(*seeds.values())
    got_names = {row['name'] for row in context['global_references']}
    for role, late in (('early_metadata', False), ('late_metadata', True)):
        path = sources[role].with_suffix('.o')
        run('as', '-march=armv5te', '-meabi=5', '-o', path.name, sources[role])
        hashes.update(_hashes([path]))
        _metadata_object(path, [row for row in context['context_symbols'] if (row[0] in got_names) == late])
        require(not list(relocations(ElfFile.load(str(path)))), 'MenuFocus metadata unexpectedly allocates relocations')
    linked_path, map_path = directory / 'linked.elf', directory / 'context.map'
    run('ld', '-shared', '-Bsymbolic', '-L', dsos[0].parent, '-rpath-link', dsos[0].parent,
        '-T', sources['script'], '-Map', map_path.name, '-o', linked_path, 'early-context.o', *dsos,
        *seeds.keys(), OBJECT, 'late-context.o')
    linked_raw = linked_path.read_bytes()
    raw_header(linked_raw)
    linked = ElfFile.parse(str(linked_path), linked_raw)
    proof = validate_linked(linked, record, context, seeds, map_path.read_bytes(), retail=retail)
    _unchanged(hashes)
    require(digest(linked_path.read_bytes()) == proof['elf_sha256'] and digest(map_path.read_bytes()) == proof['map']['sha256'],
            'MenuFocus link proof inputs changed')
    (directory / 'provenance.json').write_text(json.dumps({'commands': commands, 'proof': proof, 'input_sha256': hashes,
        'retail_mode': 'live' if retail is not None else 'recorded_replay', 'credit': ZERO}, indent=2) + '\n', encoding='utf-8')
    os.replace(linked_path, output)
    published = ElfFile.load(str(output))
    require(published.data == linked.data, 'MenuFocus published image differs')
    return published
