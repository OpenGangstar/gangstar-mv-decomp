"""Closed normal-link verification for Miami GameObjectManager::LoadSpawnPoints."""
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
from .elf import ElfFile, EM_ARM, ET_DYN, ET_REL, SHN_ABS
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .nobits_globals import _same_typed
from .project import ROOT, assert_relocation_free, digest, relocations, select, symbol_bytes
from .statistics_constructor_context import canonical_sha
from .statistics_constructor_link import map_proof, retail_branch, typed
from .statistics_constructor_seeds import verify_linked_seeds
from .thumb_calls import retail_bindings, validate_plt

MODE = 'miami_load_spawn_points_v1'
PROFILE = 'miami-load-spawn-points-v1'
UNIT = 'game-object-manager-load-spawn-points'
SELECTED = '_ZN17GameObjectManager15LoadSpawnPointsEPKc'
SOURCE = 'src/game/world/GameObjectManagerLoadSpawnPoints.cpp'
CONTEXT = 'config/android-arm-load-spawn-points-context.json'
BASE = 'config/android-arm-got-context.json'
BASE_SHA = 'baab7b462d46aa05c8fc2a81a9ea1c1a290045db199c8d177d6d806ac5672a80'
SOURCE_SHA = '96ee1d18602516e3d29163d567b69941912910d08be36996543607e9d9d10c60'
CONTEXT_SHA = '04f730b5b428aab953e0900ffebbc07484b7596da68f1a08b360d3da3b91152d'
OBJECT_BODY_SHA = '3d60545d82716becb8823c82267794b65d5637b9a7675f24826a642c016efc94'
RETAIL_BODY_SHA = '861d5abb579c89a570434dd3cb0b61b429c5a9b8d0b8d80625f97646db6bec59'
START, SIZE = 0x29F028, 224
INPUT, OUTPUT, OBJECT = '.text.' + SELECTED, '.load_spawn_points', '../' + UNIT + '.o'
VTABLE, GUARD, FAILURE = '_ZTV6Stream', '__stack_chk_guard', '__stack_chk_fail'
MAPPING = [('$t', 0, 0, 0, 0), ('$d', 200, 0, 0, 0)]
FLAGS = ['-O2', '-march=armv5te', '-mthumb', '-fpic', '-ffunction-sections', '-fdata-sections',
         '-fno-rtti', '-fno-exceptions', '-fno-unwind-tables', '-fno-asynchronous-unwind-tables',
         '-mtune=xscale', '-fno-strict-aliasing', '-fstack-protector']
ZERO = {'code_bytes': 0, 'data_bytes': 0, 'complete_units': 0}
COMMON = ('got', 'plt', 'global_references', 'plt_imports', 'imports')
GOT_PROFILE = {**got_context.PROFILE, 'name': PROFILE,
               'selected': {SELECTED: {'address': START | 1, 'size': SIZE, 'sha256': RETAIL_BODY_SHA}}}


def require(ok, message):
    if not ok:
        raise ValueError(message)


def validate_spec(spec, root=None):
    root = ROOT if root is None else root
    raw = (root / CONTEXT).read_bytes()
    require(digest(raw) == CONTEXT_SHA, 'SpawnPoints context manifest hash differs')
    record = json.loads(raw)
    expected = {'source': SOURCE, 'flags': FLAGS, 'symbols': {SELECTED: {'kind': 'code', 'address': hex(START | 1)}},
                'external_functions': record['external_functions'], 'external_globals': record['external_globals'],
                'verification_mode': MODE, 'context': CONTEXT, 'context_sha256': CONTEXT_SHA}
    require(_same_typed(spec, expected) and record['profile'] == PROFILE and record['credit'] == ZERO,
            'SpawnPoints closed verification specification differs')
    require(digest((root / SOURCE).read_bytes()) == SOURCE_SHA, 'SpawnPoints candidate source differs')
    return record


def validate_unit_record(spec, runtime, record):
    expected = {'origin': 'game', 'section': '.text', 'size': SIZE, 'sha256': RETAIL_BODY_SHA,
                'verification': 'got_linked_code', 'external_functions': record['external_functions'],
                'external_globals': record['external_globals'], 'context_profile': PROFILE,
                'context_sha256': spec['context_sha256']}
    require(_same_typed(runtime, expected), 'SpawnPoints verification record differs')
    return record['external_functions']


def expand(record, root=None):
    root = ROOT if root is None else root
    raw = (root / BASE).read_bytes()
    require(digest(raw) == BASE_SHA, 'SpawnPoints base GOT context differs')
    base = json.loads(raw)
    require(base['retail'] == record['retail'] and base['dsos'] == record['dsos'] and
            base['context_symbol_fields'] == retail_got.SYMBOL_FIELDS, 'SpawnPoints shared GOT identity differs')
    declarations = [row for row in base['context_symbols'] if row[0] != SELECTED]
    require(len(declarations) == len(base['context_symbols']) - 1, 'expected exactly one removed SpawnPoints declaration')
    for index, row in record['counterparts']:
        declarations.insert(index, row)
    require(canonical_sha(declarations) == record['declarations_sha256'], 'SpawnPoints context declaration order differs')
    return {**{key: base[key] for key in COMMON}, 'context_symbols': declarations,
            'context_symbol_fields': retail_got.SYMBOL_FIELDS, 'schema_version': 1, 'profile': PROFILE,
            'credit': ZERO, 'retail': record['retail']}


def validate_mapping(elf, section, start):
    values = [(s.name, s.st_value - start, s.st_info, s.st_other, s.st_size)
              for s in elf.defined_symbols('.symtab') if s.st_shndx == section.index
              and start <= s.st_value < start + SIZE and s.name.startswith(('$a', '$t', '$d'))]
    require(values == MAPPING, 'SpawnPoints instruction/data mapping differs')


def validate_object(elf, record):
    require((elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000),
            'SpawnPoints requires an original ARM EABI5 ET_REL object')
    symbol = select(elf, SELECTED, 1, kind='code')
    section = elf.sections[symbol.st_shndx]
    require((symbol.st_info, symbol.st_other, symbol.st_size) == (0x12, 0, SIZE) and
            (section.name, section.sh_type, section.sh_flags, section.sh_addr, section.sh_size,
             section.sh_addralign, section.sh_entsize, section.sh_info, section.sh_link) == (INPUT, 1, 6, 0, SIZE, 4, 0, 0, 0) and
            [s for s in elf.sections if s.is_alloc and s.sh_size] == [section],
            'SpawnPoints original extent or allocation differs')
    validate_mapping(elf, section, 0)
    symbols = [s for s in elf.symbols if s.table == '.symtab']
    allowed = {row[2] for row in record['roles']}
    imports = [s for s in symbols if s.st_bind and s.is_undefined]
    require([s for s in symbols if s.st_bind and not s.is_undefined] == [symbol] and
            [s.name for s in symbols if s.st_type == 4] == [Path(SOURCE).name] and
            Counter(s.name for s in imports) == Counter({name: 1 for name in allowed}) and
            all((s.st_info, s.st_other, s.st_value, s.st_size) == (0x10, 0, 0, 0) for s in imports),
            'SpawnPoints original symbol ownership or dependency metadata differs')
    rel = [s for s in elf.sections if s.sh_type in (4, 9)]
    symtabs = [s for s in elf.sections if s.name == '.symtab' or s.sh_type == 2]
    require(len(rel) == len(symtabs) == 1 and symtabs[0].sh_type == 2 and
            (rel[0].name, rel[0].sh_type, rel[0].sh_flags, rel[0].sh_addr, rel[0].sh_size,
             rel[0].sh_link, rel[0].sh_info, rel[0].sh_addralign, rel[0].sh_entsize) ==
            ('.rel' + INPUT, 9, 0, 0, 14 * 8, symtabs[0].index, section.index, 4, 8),
            'SpawnPoints has an unexpected original REL table')
    body = symbol_bytes(elf, symbol)
    for site, (off, kind, name, word) in zip(relocations(elf), record['roles'], strict=True):
        require(symbols[site.symbol_index] in imports and symbols[site.symbol_index].name == name and
                (site.location, site.type_id, site.symbol_table, site.target_section, site.addend, site.overlap_width) ==
                (off, kind, '.symtab', section.index, None, 4) and body[off:off + 4].hex() == word,
                'SpawnPoints canonical call, GOT or stack guard REL role differs')
    require(digest(body) == OBJECT_BODY_SHA, 'SpawnPoints original function bytes differ')


def stack_roles(elf, body):
    pool = struct.unpack_from('<6I', body, 200)
    origin = START + 24 + pool[0]
    require(origin == 0x673B88 == elf.section('.got').sh_addr and pool[1:] == (0x2EC8, 0xFFFFFBC4, 0x434, 0x2348, 0x43C),
            'SpawnPoints GOT, frame or canary consumer differs')
    guard, vtable = origin + pool[1], origin + pool[4]
    guard_rows = retail_got.normalize_relocations(elf, guard, 4)
    require(len(guard_rows) == 1, 'SpawnPoints stack guard must have one GLOB_DAT relocation')
    entry, = guard_rows
    require((entry['type'], entry['section'], entry['symbol'], entry['symbol_type'], entry['symbol_binding'],
             entry['symbol_undefined'], entry['symbol_visibility'], entry['symbol_size'], entry['symbol_value'],
             entry['symbol_table'], entry['width'], entry['raw_value'], entry['addend'], entry['offset']) ==
            (21, '.rel.dyn', GUARD, 1, 1, True, 0, 0, '0x0', '.dynsym', 4, '0x0', None, 0),
            'SpawnPoints stack guard must retain the undefined runtime GLOB_DAT')
    vtable_rows = retail_got.normalize_relocations(elf, vtable, 4)
    require(len(vtable_rows) == 1 and retail_got._anonymous_relative(vtable_rows[0]) and
            vtable_rows[0]['raw_value'] == '0x651610', 'SpawnPoints Stream vtable GOT role differs')
    require(retail_branch(body, 194, START + 194, 'blx') == 0x27E850,
            'SpawnPoints stack failure must use its ARM PLT entry')


def validate_retail(elf, spec, record):
    context = expand(record)
    require(digest(elf.data) == record['retail']['sha256'] and
            elf.needed_libraries() == [r['name'] for r in record['dsos']] and
            retail_bindings(elf, spec) == record['external_functions'] and
            retail_got._inventory_tables(elf) == tuple(context[key] for key in COMMON),
            'SpawnPoints live retail context or native dependencies differ')
    symbol = select(elf, SELECTED, START | 1, kind='code')
    text = elf.sections[symbol.st_shndx]
    body = symbol_bytes(elf, symbol)
    assert_relocation_free(elf, symbol)
    require((text.name, text.sh_type, text.sh_flags, symbol.st_size, symbol.st_info, symbol.st_other) ==
            ('.text', 1, 6, SIZE, 0x12, 0) and digest(body) == RETAIL_BODY_SHA,
            'SpawnPoints live retail selected extent differs')
    validate_mapping(elf, text, START)
    exact_file_load(elf, text, 5)
    stack_roles(elf, body)
    expected = record['external_globals'][VTABLE]
    table = select(elf, VTABLE, int(expected['address'], 0), kind='data')
    section = elf.sections[table.st_shndx]
    require((section.name, section.sh_type, section.sh_flags, table.st_size, table.st_info, table.st_other) ==
            ('.data.rel.ro', 1, 3, 44, 0x11, 0) and
            digest(symbol_bytes(elf, table)) == expected['sha256'] and
            _same_typed(retail_got.normalize_relocations(elf, table.st_value, table.st_size), expected['relocations']),
            'SpawnPoints original Stream vtable or its loader relocation inventory differs')
    return record


def validate_linked(elf, record, context, seeds, map_raw, *, owner=OBJECT):
    selected = select(elf, SELECTED, START | 1, kind='code')
    got_context._validate_linked_context(elf, context, [selected], profile=GOT_PROFILE)
    allocated = sorted((s for s in elf.sections if s.is_alloc and s.sh_size), key=lambda s: s.sh_addr)
    require(elf.needed_libraries() == [r['name'] for r in record['dsos']] and
            Counter(s.name for s in allocated) == Counter((OUTPUT, '.plt', '.dynamic', '.got', '.seeds', '.hash',
                                                            '.dynsym', '.dynstr', '.rel.dyn', '.rel.plt')) and
            all(left.sh_addr + left.sh_size <= right.sh_addr for left, right in zip(allocated, allocated[1:])),
            'SpawnPoints loader imports or closed output allocation differs')
    loads = {s.name: exact_file_load(elf, s, 5 if s.is_exec else 6 if s.sh_flags & 1 else 4) for s in allocated}
    section = elf.sections[selected.st_shndx]
    public = [s for s in elf.symbols if s.name == SELECTED and s.table == '.dynsym']
    require((section.name, section.sh_addr, section.sh_type, section.sh_flags, section.sh_size, section.sh_addralign) ==
            (OUTPUT, START, 1, 6, SIZE, 4) and len(public) == 1 and public[0].st_shndx == section.index and
            typed(public[0]) == typed(selected) and len(list(relocations(elf))) == GOT_PROFILE['relocations'],
            'SpawnPoints export, selected extent, or relocation scope differs')
    validate_mapping(elf, section, START)
    validate_dynamic(elf)  # Same fixed complete Miami loader context as the Achievement verifier.
    body = symbol_bytes(elf, selected)
    stack_roles(elf, body)
    calls = record['external_functions']
    validate_plt(elf, FAILURE, calls[FAILURE])
    for offset, kind, name, _ in record['roles']:
        if kind != 10 or name == FAILURE:
            continue
        entry = calls[name]
        target = int(entry['address'], 0)
        helper = [s for s in elf.defined_symbols('.symtab') if s.name == name]
        require(len(helper) == 1 and (helper[0].st_shndx, helper[0].st_value, helper[0].st_size,
                helper[0].st_info, helper[0].st_other) == (SHN_ABS, target, entry['size'], 0x12, 0) and
                retail_branch(body, offset, START + offset, 'bl') == target & ~1,
                'SpawnPoints direct Thumb helper differs: ' + name)
    require(not any(p[0] == 1 and p[2] < 0x65163C and 0x651610 < p[2] + p[5] for p in program_headers(elf)),
            'SpawnPoints isolated image must not allocate the retail Stream vtable')
    placement = {'output': OUTPUT, 'input': INPUT, 'owner': owner, 'address': START, 'size': SIZE,
                 'display': 'GameObjectManager::LoadSpawnPoints(char const*)', 'kind': 'code'}
    return {'elf_sha256': digest(elf.data), 'loads': loads, 'seed_proof': verify_linked_seeds(elf, seeds, context),
            'map': map_proof(map_raw, [placement], seeds, elf), 'credit': ZERO}


def render(context):
    sources = retail_got._render_sources(context)
    lines = ['SECTIONS {', ' .plt 0x27e3c8 : { *(.plt) }',
             f' {OUTPUT} 0x{START:x} : {{ "{OBJECT}"({INPUT}) }}', ' .dynamic 0x673aa0 : { *(.dynamic) }',
             ' .got 0x673b88 : { *(.got.plt) *(.got) }', ' .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }',
             ' .hash 0xc00000 : { *(.hash) }', ' .dynsym : { *(.dynsym) }', ' .dynstr : { *(.dynstr) }',
             ' .rel.dyn : { *(.rel.dyn) *(.rel.got) }', ' .rel.plt : { *(.rel.plt) }', '}', '']
    return {**sources, 'script': ('context.ld', '\n'.join(lines))}


def build_context(obj, output, spec, *, tool, retail=None):
    record = validate_spec(spec)
    obj, output = Path(obj).absolute(), Path(output).absolute()
    require(obj.name == UNIT + '.o' and output.name == UNIT + '.elf' and obj.parent == output.parent and
            not obj.is_symlink() and not output.is_symlink(), 'SpawnPoints compiler or linker paths differ')
    original = ElfFile.load(str(obj))
    validate_object(original, record)
    if retail is not None:
        validate_retail(retail, spec, record)
    context = expand(record)
    binaries = {name: _binary(name) for name in ('gcc', 'as', 'ld')}
    dsos = _dsos(binaries['gcc'])
    require([{'name': path.name, 'size': path.stat().st_size, 'sha256': digest(path.read_bytes())} for path in dsos] ==
            record['dsos'] and all(ElfFile.load(str(path)).soname() == path.name for path in dsos),
            'SpawnPoints pinned NDK DSO identities or order differ')
    directory = Path(mkdtemp(prefix=UNIT + '.context-', dir=output.parent))
    require(directory.resolve() == directory and (directory / OBJECT).resolve() == obj,
            'SpawnPoints context directory is not canonical')
    inputs = [obj, ROOT / SOURCE, ROOT / CONTEXT, ROOT / BASE, *binaries.values(), *dsos]
    retail_path = Path(retail.path).resolve() if retail is not None else None
    if retail_path is not None and retail_path.is_file():
        inputs.append(retail_path)
    require(not output.exists() or all(not output.samefile(path) for path in inputs), 'SpawnPoints output aliases an input')
    hashes = _hashes(inputs)
    require(hashes[str(obj)] == digest(original.data) and hashes[str((ROOT / SOURCE).resolve())] == SOURCE_SHA and
            hashes[str((ROOT / CONTEXT).resolve())] == CONTEXT_SHA and hashes[str((ROOT / BASE).resolve())] == BASE_SHA,
            'SpawnPoints validated input changed')
    if retail_path is not None and retail_path.is_file():
        require(hashes[str(retail_path)] == record['retail']['sha256'], 'SpawnPoints retail input changed')
    sources = {}
    for role, (name, text) in render(context).items():
        raw = text.encode('ascii')
        require(record['artifacts'][role] == {'name': name, 'size': len(raw), 'sha256': digest(raw)},
                'SpawnPoints regenerated context input differs')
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
                'SpawnPoints context native command differs')
        commands.append(list(map(str, result.args)))
        _unchanged(hashes)
        return result

    for name in ('as', 'ld'):
        version = run(name, '--version', capture_output=True, text=True).stdout.splitlines()
        require(version and re.search(r'\b2\.19(?:\D|$)', version[0]), 'SpawnPoints requires GNU binutils 2.19')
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
        require(not list(relocations(ElfFile.load(str(path)))), 'SpawnPoints metadata unexpectedly allocates relocations')
    linked_path, map_path = directory / 'linked.elf', directory / 'context.map'
    run('ld', '-shared', '-Bsymbolic', '-L', dsos[0].parent, '-rpath-link', dsos[0].parent,
        '-T', sources['script'], '-Map', map_path.name, '-o', linked_path, 'early-context.o', *dsos,
        *seeds.keys(), OBJECT, 'late-context.o')
    linked = ElfFile.load(str(linked_path))
    proof = validate_linked(linked, record, context, seeds, map_path.read_bytes())
    _unchanged(hashes)
    require(digest(linked_path.read_bytes()) == proof['elf_sha256'] and digest(map_path.read_bytes()) == proof['map']['sha256'],
            'SpawnPoints link proof inputs changed')
    (directory / 'provenance.json').write_text(json.dumps({'commands': commands, 'proof': proof, 'input_sha256': hashes,
        'retail_mode': 'live' if retail is not None else 'recorded_replay', 'credit': ZERO}, indent=2) + '\n', encoding='utf-8')
    os.replace(linked_path, output)
    published = ElfFile.load(str(output))
    require(published.data == linked.data, 'SpawnPoints published image differs')
    return published
