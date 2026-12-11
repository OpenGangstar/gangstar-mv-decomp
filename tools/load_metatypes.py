"""Closed normal-link verification for Miami GameObjectManager::LoadMetatypes."""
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
from .character_onspawn_context import validate_seed_objects
from .elf import ElfFile, EM_ARM, ET_REL, SHN_ABS
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .load_spawn_points import BASE, BASE_SHA, COMMON, ZERO
from .nobits_globals import _same_typed
from .project import ROOT, assert_relocation_free, digest, relocations, retail_blob, select, symbol_bytes
from .statistics_constructor_context import canonical_sha
from .statistics_constructor_link import map_proof, retail_branch, typed
from .statistics_constructor_seeds import verify_linked_seeds
from .thumb_calls import retail_bindings, validate_plt

MODE = 'miami_load_metatypes_v1'
PROFILE = 'miami-load-metatypes-v1'
UNIT = 'game-object-manager-load-metatypes'
SELECTED = '_ZN17GameObjectManager13LoadMetatypesEv'
SOURCE = 'src/game/world/GameObjectManagerLoadMetatypes.cpp'
CONTEXT = 'config/android-arm-load-metatypes-context.json'
SOURCE_SHA = 'fc1dfa03bd5101c96d615c994714a3191d4c65a5cdaf731ddfb5680d6f1f3b21'
CONTEXT_SHA = 'a2dac18f2a8d7770f687fb6ef2d8639e61a6cca68f05cbb600d71dd864807bfb'
ORIGINAL_SHA = 'fae18801fe7e43d9762272c918964648f3786c3d647031f8fd22f32e82c6ecd3'
LINKED_SHA = '317b1be0605abd226c5b2ccdb3d1578db54a93ab9b3f5f3b1c8b797e0e10698d'
OBJECT_BODY_SHA = '3f2cce3a2e61bcd15b272fc241b5e0d44f79be806b3f0a5fe7373f60b5eb055e'
RETAIL_BODY_SHA = '3ab874a393b5f2afff0e67ebd6fd0fed47f727f8db6e36af7c38d2f9a3271930'
START, SIZE, LITERAL_START = 0x29E3A8, 316, 276
GOT, STRINGS, STRING_SIZE = 0x673B88, 0x5B925C, 88
INPUT, OUTPUT, OBJECT = '.text.' + SELECTED, '.load_metatypes', '../' + UNIT + '.o'
POOL_INPUT, POOL_OUTPUT = '.rodata.str1.4', '.metatypes_strings'
VTABLE, GUARD, FAILURE = '_ZTV6Stream', '__stack_chk_guard', '__stack_chk_fail'
MAPPING = [('$t', 0, 0, 0, 0), ('$d', LITERAL_START, 0, 0, 0)]
FLAGS = ['-O2', '-march=armv5te', '-mthumb', '-fpic', '-ffunction-sections', '-fdata-sections',
         '-fno-rtti', '-fno-exceptions', '-fno-unwind-tables', '-fno-asynchronous-unwind-tables',
         '-mtune=xscale', '-fno-strict-aliasing', '-fstack-protector']
GOT_PROFILE = {**got_context.PROFILE, 'name': PROFILE,
               'selected': {SELECTED: {'address': START | 1, 'size': SIZE, 'sha256': RETAIL_BODY_SHA}}}


def require(ok, message):
    if not ok:
        raise ValueError(message)


def validate_spec(spec, root=None):
    root = ROOT if root is None else root
    raw = (root / CONTEXT).read_bytes()
    require(digest(raw) == CONTEXT_SHA, 'LoadMetatypes context manifest hash differs')
    record = json.loads(raw)
    expected = {'source': SOURCE, 'flags': FLAGS, 'symbols': {SELECTED: {'kind': 'code', 'address': hex(START | 1)}},
                'external_functions': record['external_functions'], 'external_globals': record['external_globals'],
                'verification_mode': MODE, 'context': CONTEXT, 'context_sha256': CONTEXT_SHA}
    require(_same_typed(spec, expected) and record['profile'] == PROFILE and record['credit'] == ZERO,
            'LoadMetatypes closed verification specification differs')
    require(digest((root / SOURCE).read_bytes()) == SOURCE_SHA, 'LoadMetatypes candidate source differs')
    return record


def validate_unit_record(spec, runtime, record):
    expected = {'origin': 'game', 'section': '.text', 'size': SIZE, 'sha256': RETAIL_BODY_SHA,
                'verification': 'got_linked_code', 'external_functions': record['external_functions'],
                'external_globals': record['external_globals'], 'context_profile': PROFILE,
                'context_sha256': spec['context_sha256']}
    require(_same_typed(runtime, expected), 'LoadMetatypes verification record differs')
    return record['external_functions']


def expand(record, root=None):
    root = ROOT if root is None else root
    raw = (root / BASE).read_bytes()
    require(digest(raw) == BASE_SHA, 'LoadMetatypes base GOT context differs')
    base = json.loads(raw)
    require(base['retail'] == record['retail'] and base['dsos'] == record['dsos'] and
            base['context_symbol_fields'] == retail_got.SYMBOL_FIELDS, 'LoadMetatypes shared GOT identity differs')
    declarations = [row for row in base['context_symbols'] if row[0] != SELECTED]
    require(len(declarations) == len(base['context_symbols']) - 1, 'Expected one removed LoadMetatypes declaration')
    for index, row in record['counterparts']:
        declarations.insert(index, row)
    require(canonical_sha(declarations) == record['declarations_sha256'], 'LoadMetatypes context declaration order differs')
    return {**{key: base[key] for key in COMMON}, 'context_symbols': declarations,
            'context_symbol_fields': retail_got.SYMBOL_FIELDS, 'schema_version': 1, 'profile': PROFILE,
            'credit': ZERO, 'retail': record['retail']}


def validate_mapping(elf, section, start):
    values = [(s.name, s.st_value - start, s.st_info, s.st_other, s.st_size)
              for s in elf.defined_symbols('.symtab') if s.st_shndx == section.index
              and start <= s.st_value < start + SIZE and s.name.startswith(('$a', '$t', '$d'))]
    require(values == MAPPING, 'LoadMetatypes instruction/data mapping differs')


def validate_strings(raw, record):
    pool = record['local_strings']
    require(len(raw) == STRING_SIZE and raw[17:20] == bytes(3), 'LoadMetatypes string extent or padding differs')
    for label, offset, size, sha in pool['labels']:
        value = raw[offset:offset + size]
        require(value.endswith(b'\0') and b'\0' not in value[:-1] and digest(value) == sha,
                f'LoadMetatypes compiler string differs: {label}')
    require(digest(raw) == pool['sha256'], 'LoadMetatypes complete compiler string pool differs')


def validate_object(elf, record):
    require((elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000),
            'LoadMetatypes requires an original ARM EABI5 ET_REL object')
    symbol = select(elf, SELECTED, 1, kind='code')
    section = elf.sections[symbol.st_shndx]
    pool = elf.section(POOL_INPUT)
    require((symbol.st_info, symbol.st_other, symbol.st_size) == (0x12, 0, SIZE) and
            (section.name, section.sh_type, section.sh_flags, section.sh_addr, section.sh_size,
             section.sh_addralign, section.sh_entsize) == (INPUT, 1, 6, 0, SIZE, 4, 0) and
            pool is not None and
            (pool.sh_type, pool.sh_flags, pool.sh_addr, pool.sh_size, pool.sh_addralign, pool.sh_entsize) ==
            (1, 0x32, 0, STRING_SIZE, 4, 1) and
            [s for s in elf.sections if s.is_alloc and s.sh_size] == [section, pool],
            'LoadMetatypes original code or literal allocation differs')
    validate_mapping(elf, section, 0)
    validate_strings(elf.data[pool.sh_offset:pool.sh_offset + pool.sh_size], record)
    symbols = [s for s in elf.symbols if s.table == '.symtab']
    labels = {label: offset for label, offset, _, _ in record['local_strings']['labels']}
    imports = [s for s in symbols if s.st_bind and s.is_undefined]
    allowed = {name for _, kind, name, _ in record['roles'] if kind != 24}
    require([s for s in symbols if s.st_bind and not s.is_undefined] == [symbol] and
            [s.name for s in symbols if s.st_type == 4] == [Path(SOURCE).name] and
            Counter(s.name for s in imports) == Counter(dict.fromkeys(allowed, 1)) and
            all((s.st_info, s.st_other, s.st_value, s.st_size) == (0x10, 0, 0, 0) for s in imports),
            'LoadMetatypes original symbol ownership or dependency metadata differs')
    rels = [s for s in elf.sections if s.sh_type in (4, 9)]
    require(len(rels) == 1 and
            (rels[0].name, rels[0].sh_type, rels[0].sh_flags, rels[0].sh_addr, rels[0].sh_size,
             rels[0].sh_info, rels[0].sh_addralign, rels[0].sh_entsize, elf.sections[rels[0].sh_link].name) ==
            ('.rel' + INPUT, 9, 0, 0, 15 * 8, section.index, 4, 8, '.symtab'),
            'LoadMetatypes has an unexpected original REL table')
    body = symbol_bytes(elf, symbol)
    for site, (off, kind, name, word) in zip(relocations(elf), record['roles'], strict=True):
        target = symbols[site.symbol_index]
        require(target.name == name and
                (site.location, site.type_id, site.symbol_table, site.target_section, site.addend, site.overlap_width) ==
                (off, kind, '.symtab', section.index, None, 4) and body[off:off + 4].hex() == word,
                'LoadMetatypes canonical original REL role differs')
        if kind == 24:
            require((target.st_value, target.st_size, target.st_info, target.st_other, target.st_shndx) ==
                    (labels[name], 0, 0, 0, pool.index), 'LoadMetatypes GOTOFF label identity differs')
        else:
            require(target in imports, 'LoadMetatypes nonlocal REL target is not an import')
    require(digest(body) == OBJECT_BODY_SHA and digest(elf.data) == ORIGINAL_SHA,
            'LoadMetatypes complete original compiler object differs')


def consumers(elf, body, record):
    words = struct.unpack_from('<10I', body, LITERAL_START)
    require(body[18:20] == b'\x79\x44' and START + 22 + words[0] == GOT == elf.section('.got').sh_addr
            and words[1:4] == (0x2ec8, 0xfffffbb4, 0x444) and words[6:] == (419, 0x40c, 0x2348, 0x44c),
            'LoadMetatypes GOT, stack guard or manager field operands differ')
    for opcode, literal, reg in ((12,276,1), (14,280,2), (38,292,1), (78,296,3), (224,308,3)):
        op, = struct.unpack_from('<H', body, opcode)
        require(op & 0xff00 == 0x4800 | reg << 8
                and ((START + opcode + 4) & ~3) + (op & 255) * 4 == START + literal,
                'LoadMetatypes literal operand differs')
    for word, offset in zip(words[4:6], (0, 20), strict=True):
        require((GOT + word) & 0xffffffff == STRINGS + offset, 'LoadMetatypes local GOTOFF target differs')
    guard_rows = retail_got.normalize_relocations(elf, GOT + words[1], 4)
    guard = {'offset':0, 'type':21, 'width':4, 'addend':None, 'section':'.rel.dyn', 'symbol_table':'.dynsym',
             'symbol':GUARD, 'symbol_value':'0x0', 'symbol_size':0, 'symbol_binding':1, 'symbol_type':1,
             'symbol_visibility':0, 'symbol_undefined':True, 'raw_value':'0x0'}
    require(_same_typed(guard_rows, [guard]), 'LoadMetatypes undefined stack guard identity differs')
    vtable_rows = retail_got.normalize_relocations(elf, GOT + words[8], 4)
    require(len(vtable_rows) == 1 and retail_got._anonymous_relative(vtable_rows[0])
            and vtable_rows[0]['raw_value'] == '0x651610', 'LoadMetatypes Stream GOT role differs')
    calls = record['external_functions']
    for off, kind, name, _ in record['roles']:
        if kind == 10:
            target = int(calls[name]['address'], 16)
            require(retail_branch(body, off, START + off, 'blx' if name == FAILURE else 'bl') == target & ~1,
                    f'LoadMetatypes branch destination differs: {name}')
    validate_plt(elf, FAILURE, calls[FAILURE])


def validate_retail(elf, spec, record):
    context = expand(record)
    require(digest(elf.data) == record['retail']['sha256'] and
            elf.needed_libraries() == [r['name'] for r in record['dsos']] and
            retail_bindings(elf, spec) == record['external_functions'] and
            retail_got._inventory_tables(elf) == tuple(context[key] for key in COMMON),
            'LoadMetatypes live retail context or native dependencies differ')
    symbol = select(elf, SELECTED, START | 1, kind='code')
    text = elf.sections[symbol.st_shndx]
    body = symbol_bytes(elf, symbol)
    assert_relocation_free(elf, symbol)
    require((text.name, text.sh_type, text.sh_flags, symbol.st_size, symbol.st_info, symbol.st_other) ==
            ('.text', 1, 6, SIZE, 0x12, 0) and digest(body) == RETAIL_BODY_SHA,
            'LoadMetatypes live retail selected extent differs')
    validate_mapping(elf, text, START)
    exact_file_load(elf, text, 5)
    consumers(elf, body, record)
    expected = record['external_globals'][VTABLE]
    table = select(elf, VTABLE, int(expected['address'], 0), kind='data')
    section = elf.sections[table.st_shndx]
    require((section.name, section.sh_type, section.sh_flags, table.st_size, table.st_info, table.st_other) ==
            ('.data.rel.ro', 1, 3, 44, 0x11, 0) and
            digest(symbol_bytes(elf, table)) == expected['sha256'] and
            _same_typed(retail_got.normalize_relocations(elf, table.st_value, table.st_size), expected['relocations']),
            'LoadMetatypes retail Stream table or relocation inventory differs')
    pool = elf.section_for_address(STRINGS)
    require(pool is not None and pool.name == '.rodata' and pool.contains(STRINGS + STRING_SIZE - 1)
            and not retail_got.normalize_relocations(elf, STRINGS, STRING_SIZE),
            'LoadMetatypes retail pool is outside readonly data or has relocations')
    validate_strings(elf.read_at(STRINGS, STRING_SIZE), record)
    return record


def absolute_pair(elf, name, address, size, info):
    symbols = [s for s in elf.symbols if s.name == name]
    require(len(symbols) == 2 and {s.table for s in symbols} == {'.symtab', '.dynsym'} and
            all((s.st_shndx, s.st_value, s.st_size, s.st_info, s.st_other) == (SHN_ABS, address, size, info, 0)
                for s in symbols), f'LoadMetatypes typed absolute dependency differs: {name}')


def linked_loads(elf, record):
    headers = program_headers(elf)
    require([list(header) for header in headers] == record['linked_program_headers'],
            'LoadMetatypes complete linked program headers differ')
    load_hashes = [[i, digest(elf.data[ph[1]:ph[1] + ph[4]])] for i, ph in enumerate(headers) if ph[0] == 1]
    require(load_hashes == record['linked_full_load_sha256'], 'LoadMetatypes complete file-backed LOAD bytes differ')
    return load_hashes


def validate_linked(elf, record, context, seeds, map_raw, *, owner=OBJECT, retail=None):
    selected = select(elf, SELECTED, START | 1, kind='code')
    got_context._validate_linked_context(elf, context, [selected], profile=GOT_PROFILE)
    allocated = sorted((s for s in elf.sections if s.is_alloc and s.sh_size), key=lambda s: s.sh_addr)
    require(elf.needed_libraries() == [r['name'] for r in record['dsos']] and
            Counter(s.name for s in allocated) == Counter(record['linked_sections']) and
            all(left.sh_addr + left.sh_size <= right.sh_addr for left, right in zip(allocated, allocated[1:])),
            'LoadMetatypes loader imports or closed output allocation differs')
    loads = {s.name: exact_file_load(elf, s, 5 if s.is_exec else 6 if s.sh_flags & 1 else 4) for s in allocated}
    section = elf.sections[selected.st_shndx]
    pool = elf.section(POOL_OUTPUT)
    public = [s for s in elf.symbols if s.name == SELECTED and s.table == '.dynsym']
    unnamed = [(s.st_value, s.st_size, s.st_info, s.st_other, s.st_shndx)
               for s in elf.symbols if s.table == '.dynsym' and not s.name]
    require((section.name, section.sh_addr, section.sh_type, section.sh_flags, section.sh_size, section.sh_addralign) ==
            (OUTPUT, START, 1, 6, SIZE, 4) and len(public) == 1 and public[0].st_shndx == section.index
            and typed(public[0]) == typed(selected) and unnamed == [(0, 0, 0, 0, 0), (START, 0, 3, 0, section.index)],
            'LoadMetatypes selected export or anonymous section row differs')
    require(pool is not None and (pool.sh_addr, pool.sh_type, pool.sh_flags, pool.sh_size,
            pool.sh_addralign, pool.sh_entsize) == (STRINGS, 1, 0x32, STRING_SIZE, 4, 1)
            and loads[POOL_OUTPUT]['index'] == 2, 'LoadMetatypes standalone read-only pool differs')
    validate_strings(elf.read_at(STRINGS, STRING_SIZE), record)
    validate_mapping(elf, section, START)
    assert_relocation_free(elf, selected)
    sites = list(relocations(elf))
    require(len(sites) == GOT_PROFILE['relocations'] and all(GOT <= r.location < GOT+14000 for r in sites),
            'LoadMetatypes unexpected runtime relocation scope')
    validate_dynamic(elf)
    body = symbol_bytes(elf, selected)
    consumers(elf, body, record)
    for name, binding in record['external_functions'].items():
        if name != FAILURE:
            absolute_pair(elf, name, int(binding['address'], 16), binding['size'], 0x12)
    absolute_pair(elf, VTABLE, 0x651610, 44, 0x11)
    if retail is not None:
        for name in ('.got', '.plt', POOL_OUTPUT):
            linked = elf.section(name)
            require(elf.read_at(linked.sh_addr, linked.sh_size) == retail.read_at(linked.sh_addr, linked.sh_size),
                    'LoadMetatypes live linked data bytes differ')
    full_load_hashes = linked_loads(elf, record)
    require(len(elf.data) == 4419625 and digest(elf.data) == LINKED_SHA,
            'LoadMetatypes complete linked ELF bytes differ')
    placements = [
        {'output': OUTPUT, 'input': INPUT, 'owner': owner, 'address': START, 'size': SIZE,
         'display': 'GameObjectManager::LoadMetatypes()', 'kind': 'code'},
        {'output': POOL_OUTPUT, 'input': POOL_INPUT, 'owner': owner, 'address': STRINGS, 'size': STRING_SIZE,
         'display': None, 'kind': 'data'},
    ]
    return {'elf_sha256': digest(elf.data), 'loads': loads, 'full_load_sha256': full_load_hashes,
            'seed_proof': verify_linked_seeds(elf, seeds, context),
            'map': map_proof(map_raw, placements, seeds, elf), 'credit': ZERO}


def render(context):
    sources = retail_got._render_sources(context)
    lines = ['SECTIONS {', ' .plt 0x27e3c8 : { *(.plt) }',
             f' {OUTPUT} 0x{START:x} : {{ "{OBJECT}"({INPUT}) }}',
             f' {POOL_OUTPUT} 0x{STRINGS:x} : {{ "{OBJECT}"({POOL_INPUT}) }}',
             ' .dynamic 0x673aa0 : { *(.dynamic) }', ' .got 0x673b88 : { *(.got.plt) *(.got) }',
             ' .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }',
             ' .hash 0xc00000 : { *(.hash) }', ' .dynsym : { *(.dynsym) }', ' .dynstr : { *(.dynstr) }',
             ' .rel.dyn : { *(.rel.dyn) *(.rel.got) }', ' .rel.plt : { *(.rel.plt) }', '}', '']
    return {**sources, 'script': ('context.ld', '\n'.join(lines))}


def validate_live_input(retail, path, hashes):
    require(retail_blob(path) == retail.data, 'LoadMetatypes retail input changed')
    _unchanged(hashes)


def build_context(obj, output, spec, *, tool, retail=None):
    record = validate_spec(spec)
    obj, output = Path(obj).absolute(), Path(output).absolute()
    require(obj.name == UNIT + '.o' and output.name == UNIT + '.elf' and obj.parent == output.parent and
            not obj.is_symlink() and not output.is_symlink(), 'LoadMetatypes compiler or linker paths differ')
    original = ElfFile.load(str(obj))
    validate_object(original, record)
    if retail is not None:
        validate_retail(retail, spec, record)
    context = expand(record)
    binaries = {name: _binary(name) for name in ('gcc', 'as', 'ld')}
    dsos = _dsos(binaries['gcc'])
    require([{'name': path.name, 'size': path.stat().st_size, 'sha256': digest(path.read_bytes())} for path in dsos] ==
            record['dsos'] and all(ElfFile.load(str(path)).soname() == path.name for path in dsos),
            'LoadMetatypes pinned NDK DSO identities or order differ')
    directory = Path(mkdtemp(prefix=UNIT + '.context-', dir=output.parent))
    require(directory.resolve() == directory and (directory / OBJECT).resolve() == obj,
            'LoadMetatypes context directory is not canonical')
    inputs = [obj, ROOT / SOURCE, ROOT / CONTEXT, ROOT / BASE, *binaries.values(), *dsos]
    retail_path = Path(retail.path).resolve() if retail is not None else None
    if retail_path is not None and retail_path.is_file():
        inputs.append(retail_path)
    require(not output.exists() or all(not output.samefile(path) for path in inputs), 'LoadMetatypes output aliases an input')
    hashes = _hashes(inputs)
    require(hashes[str(obj)] == digest(original.data) and hashes[str((ROOT / SOURCE).resolve())] == SOURCE_SHA and
            hashes[str((ROOT / CONTEXT).resolve())] == CONTEXT_SHA and hashes[str((ROOT / BASE).resolve())] == BASE_SHA,
            'LoadMetatypes validated input changed')
    if retail_path is not None and retail_path.is_file():
        validate_live_input(retail, retail_path, hashes)
    sources = {}
    for role, (name, text) in render(context).items():
        raw = text.encode('ascii')
        require(record['artifacts'][role] == {'name': name, 'size': len(raw), 'sha256': digest(raw)},
                'LoadMetatypes regenerated context input differs')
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
                'LoadMetatypes context native command differs')
        commands.append(list(map(str, result.args)))
        _unchanged(hashes)
        return result

    for name in ('as', 'ld'):
        version = run(name, '--version', capture_output=True, text=True).stdout.splitlines()
        require(version and re.search(r'\b2\.19(?:\D|$)', version[0]), 'LoadMetatypes requires GNU binutils 2.19')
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
        require(not list(relocations(ElfFile.load(str(path)))), 'LoadMetatypes metadata unexpectedly allocates relocations')
    linked_path, map_path = directory / 'linked.elf', directory / 'context.map'
    run('ld', '-shared', '-Bsymbolic', '-L', dsos[0].parent, '-rpath-link', dsos[0].parent,
        '-T', sources['script'], '-Map', map_path.name, '-o', linked_path, 'early-context.o', *dsos,
        *seeds.keys(), OBJECT, 'late-context.o')
    linked = ElfFile.load(str(linked_path))
    proof = validate_linked(linked, record, context, seeds, map_path.read_bytes(), retail=retail)
    _unchanged(hashes)
    require(digest(linked_path.read_bytes()) == proof['elf_sha256'] and digest(map_path.read_bytes()) == proof['map']['sha256'],
            'LoadMetatypes link proof inputs changed')
    (directory / 'provenance.json').write_text(json.dumps({'commands': commands, 'proof': proof, 'input_sha256': hashes,
        'retail_mode': 'live' if retail is not None else 'recorded_replay', 'credit': ZERO}, indent=2) + '\n', encoding='utf-8')
    os.replace(linked_path, output)
    published = ElfFile.load(str(output))
    require(published.data == linked.data, 'LoadMetatypes published image differs')
    return published
