"""Closed normal-link verification for Miami GameObjectManager::CreateGameObjectFromMetatype."""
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
from .project import ROOT, assert_relocation_free, digest, relocations, retail_blob, select, symbol_bytes
from .statistics_constructor_context import canonical_sha
from .statistics_constructor_link import map_proof, retail_branch, typed
from .statistics_constructor_seeds import verify_linked_seeds
from .thumb_calls import retail_bindings, validate_plt

MODE = 'miami_metatype_factory_v1'
PROFILE = 'miami-metatype-factory-v1'
UNIT = 'game-object-manager-create-from-metatype'
SELECTED = '_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi'
SOURCE = 'src/game/world/CreateGameObjectFromMetatype.cpp'
CONTEXT = 'config/android-arm-metatype-factory-context.json'
BASE = 'config/android-arm-got-context.json'
BASE_SHA = 'baab7b462d46aa05c8fc2a81a9ea1c1a290045db199c8d177d6d806ac5672a80'
SOURCE_SHA = '70c78ab70465dc90fe5ef3d813021026dd2550ece1da05a64d2a209cdb84bf5a'
CONTEXT_SHA = '71228e8e2b5903383cf8484486921cf176a2cb118ab958c8d95b23fc293703d3'
ORIGINAL_SHA = 'e64fb71005faad06254b33bacf76ea36cd70fc09e607ceaa610a3c2d44e57ee6'
LINKED_SHA = '411788c54314a51e6be7ba3182c616a061eac2a79fc9cf7835f2bf8421661f09'
OBJECT_BODY_SHA = '2336e269b8a46ada18970bf58219affc20e49dce6fbc2349ffe35e619b4db49c'
RETAIL_BODY_SHA = 'fa3e78aee0dbb958f5b245b392c94f09969e6fc8bc5aef5a1eab092d4f05b6ad'
START, SIZE = 0x29EDB0, 160
INPUT, OUTPUT, OBJECT = '.text.' + SELECTED, '.metatype_factory', '../' + UNIT + '.o'
VTABLE, GUARD, FAILURE = '_ZTV6Stream', '__stack_chk_guard', '__stack_chk_fail'
MAPPING = [('$t', 0, 0, 0, 0), ('$d', 132, 0, 0, 0)]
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
    require(digest(raw) == CONTEXT_SHA, 'Metatype factory context manifest hash differs')
    record = json.loads(raw)
    expected = {'source': SOURCE, 'flags': FLAGS, 'symbols': {SELECTED: {'kind': 'code', 'address': hex(START | 1)}},
                'external_functions': record['external_functions'], 'external_globals': record['external_globals'],
                'verification_mode': MODE, 'context': CONTEXT, 'context_sha256': CONTEXT_SHA}
    require(_same_typed(spec, expected) and record['profile'] == PROFILE and record['credit'] == ZERO,
            'Metatype factory closed verification specification differs')
    require(digest((root / SOURCE).read_bytes()) == SOURCE_SHA, 'Metatype factory candidate source differs')
    return record


def validate_unit_record(spec, runtime, record):
    expected = {'origin': 'game', 'section': '.text', 'size': SIZE, 'sha256': RETAIL_BODY_SHA,
                'verification': 'got_linked_code', 'external_functions': record['external_functions'],
                'external_globals': record['external_globals'], 'context_profile': PROFILE,
                'context_sha256': spec['context_sha256']}
    require(_same_typed(runtime, expected), 'Metatype factory verification record differs')
    return record['external_functions']


def expand(record, root=None):
    root = ROOT if root is None else root
    raw = (root / BASE).read_bytes()
    require(digest(raw) == BASE_SHA, 'Metatype factory base GOT context differs')
    base = json.loads(raw)
    require(base['retail'] == record['retail'] and base['dsos'] == record['dsos'] and
            base['context_symbol_fields'] == retail_got.SYMBOL_FIELDS, 'Metatype factory shared GOT identity differs')
    declarations = [row for row in base['context_symbols'] if row[0] != SELECTED]
    require(len(declarations) == len(base['context_symbols']) - 1, 'expected exactly one removed Metatype factory declaration')
    for index, row in record['counterparts']:
        declarations.insert(index, row)
    require(canonical_sha(declarations) == record['declarations_sha256'], 'Metatype factory context declaration order differs')
    return {**{key: base[key] for key in COMMON}, 'context_symbols': declarations,
            'context_symbol_fields': retail_got.SYMBOL_FIELDS, 'schema_version': 1, 'profile': PROFILE,
            'credit': ZERO, 'retail': record['retail']}


def validate_mapping(elf, section, start):
    values = [(s.name, s.st_value - start, s.st_info, s.st_other, s.st_size)
              for s in elf.defined_symbols('.symtab') if s.st_shndx == section.index
              and start <= s.st_value < start + SIZE and s.name.startswith(('$a', '$t', '$d'))]
    require(values == MAPPING, 'Metatype factory instruction/data mapping differs')


def validate_object(elf, record):
    require((elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000),
            'Metatype factory requires an original ARM EABI5 ET_REL object')
    symbol = select(elf, SELECTED, 1, kind='code')
    section = elf.sections[symbol.st_shndx]
    require((symbol.st_info, symbol.st_other, symbol.st_size) == (0x12, 0, SIZE) and
            (section.name, section.sh_type, section.sh_flags, section.sh_addr, section.sh_size,
             section.sh_addralign, section.sh_entsize, section.sh_info, section.sh_link) == (INPUT, 1, 6, 0, SIZE, 4, 0, 0, 0) and
            [s for s in elf.sections if s.is_alloc and s.sh_size] == [section],
            'Metatype factory original extent or allocation differs')
    validate_mapping(elf, section, 0)
    symbols = [s for s in elf.symbols if s.table == '.symtab']
    allowed = {row[2] for row in record['roles']}
    imports = [s for s in symbols if s.st_bind and s.is_undefined]
    require([s for s in symbols if s.st_bind and not s.is_undefined] == [symbol] and
            [s.name for s in symbols if s.st_type == 4] == [Path(SOURCE).name] and
            Counter(s.name for s in imports) == Counter({name: 1 for name in allowed}) and
            all((s.st_info, s.st_other, s.st_value, s.st_size) == (0x10, 0, 0, 0) for s in imports),
            'Metatype factory original symbol ownership or dependency metadata differs')
    rel = [s for s in elf.sections if s.sh_type in (4, 9)]
    symtabs = [s for s in elf.sections if s.name == '.symtab' or s.sh_type == 2]
    require(len(rel) == len(symtabs) == 1 and symtabs[0].sh_type == 2 and
            (rel[0].name, rel[0].sh_type, rel[0].sh_flags, rel[0].sh_addr, rel[0].sh_size,
             rel[0].sh_link, rel[0].sh_info, rel[0].sh_addralign, rel[0].sh_entsize) ==
            ('.rel' + INPUT, 9, 0, 0, 8 * 8, symtabs[0].index, section.index, 4, 8),
            'Metatype factory has an unexpected original REL table')
    body = symbol_bytes(elf, symbol)
    for site, (off, kind, name, word) in zip(relocations(elf), record['roles'], strict=True):
        require(symbols[site.symbol_index] in imports and symbols[site.symbol_index].name == name and
                (site.location, site.type_id, site.symbol_table, site.target_section, site.addend, site.overlap_width) ==
                (off, kind, '.symtab', section.index, None, 4) and body[off:off + 4].hex() == word,
                'Metatype factory canonical call, GOT or stack guard REL role differs')
    require(digest(body) == OBJECT_BODY_SHA, 'Metatype factory original function bytes differ')
    require(len(elf.data) == 1608 and digest(elf.data) == ORIGINAL_SHA,
            'Metatype factory complete original compiler object bytes differ')


def stack_roles(elf, body):
    pool = struct.unpack_from('<7I', body, 132)
    _, guard_offset, _, got_delta, _, vtable_offset, _ = pool
    origin = START + 26 + got_delta
    require(origin == 0x673B88 == elf.section('.got').sh_addr
            and pool == (0xFFFFFBC4, 0x2EC8, 0x434, 0x3D4DBE, 0x40C, 0x2348, 0x43C)
            and body[22:24] == bytes.fromhex('7c44'), 'Metatype factory GOT, frame or field operands differ')
    for offset, literal, register in ((10, 136, 3), (16, 144, 4), (86, 152, 3)):
        op, = struct.unpack_from('<H', body, offset)
        require(op & 0xff00 == 0x4800 | register << 8
                and ((START + offset + 4) & ~3) + (op & 255) * 4 == START + literal,
                'Metatype factory literal operand no longer reaches its expected GOT word')
    guard, vtable = origin + guard_offset, origin + vtable_offset
    guard_rows = retail_got.normalize_relocations(elf, guard, 4)
    require(len(guard_rows) == 1, 'Metatype factory stack guard must have one GLOB_DAT relocation')
    entry, = guard_rows
    require((entry['type'], entry['section'], entry['symbol'], entry['symbol_type'], entry['symbol_binding'],
             entry['symbol_undefined'], entry['symbol_visibility'], entry['symbol_size'], entry['symbol_value'],
             entry['symbol_table'], entry['width'], entry['raw_value'], entry['addend'], entry['offset']) ==
            (21, '.rel.dyn', GUARD, 1, 1, True, 0, 0, '0x0', '.dynsym', 4, '0x0', None, 0),
            'Metatype factory stack guard must retain the undefined runtime GLOB_DAT')
    vtable_rows = retail_got.normalize_relocations(elf, vtable, 4)
    require(len(vtable_rows) == 1 and retail_got._anonymous_relative(vtable_rows[0]) and
            vtable_rows[0]['raw_value'] == '0x651610', 'Metatype factory Stream vtable GOT role differs')
    require(retail_branch(body, 128, START + 128, 'blx') == 0x27E850,
            'Metatype factory stack failure must use its ARM PLT entry')


def validate_retail(elf, spec, record):
    context = expand(record)
    require(digest(elf.data) == record['retail']['sha256'] and
            elf.needed_libraries() == [r['name'] for r in record['dsos']] and
            retail_bindings(elf, spec) == record['external_functions'] and
            retail_got._inventory_tables(elf) == tuple(context[key] for key in COMMON),
            'Metatype factory live retail context or native dependencies differ')
    symbol = select(elf, SELECTED, START | 1, kind='code')
    text = elf.sections[symbol.st_shndx]
    body = symbol_bytes(elf, symbol)
    assert_relocation_free(elf, symbol)
    require((text.name, text.sh_type, text.sh_flags, symbol.st_size, symbol.st_info, symbol.st_other) ==
            ('.text', 1, 6, SIZE, 0x12, 0) and digest(body) == RETAIL_BODY_SHA,
            'Metatype factory live retail selected extent differs')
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
            'Metatype factory original Stream vtable or its loader relocation inventory differs')
    return record


def validate_linked(elf, record, context, seeds, map_raw, *, owner=OBJECT, retail=None):
    selected = select(elf, SELECTED, START | 1, kind='code')
    got_context._validate_linked_context(elf, context, [selected], profile=GOT_PROFILE)
    allocated = sorted((s for s in elf.sections if s.is_alloc and s.sh_size), key=lambda s: s.sh_addr)
    require(elf.needed_libraries() == [r['name'] for r in record['dsos']] and
            Counter(s.name for s in allocated) == Counter((OUTPUT, '.plt', '.dynamic', '.got', '.seeds', '.hash',
                                                            '.dynsym', '.dynstr', '.rel.dyn', '.rel.plt')) and
            all(left.sh_addr + left.sh_size <= right.sh_addr for left, right in zip(allocated, allocated[1:])),
            'Metatype factory loader imports or closed output allocation differs')
    loads = {s.name: exact_file_load(elf, s, 5 if s.is_exec else 6 if s.sh_flags & 1 else 4) for s in allocated}
    section = elf.sections[selected.st_shndx]
    public = [s for s in elf.symbols if s.name == SELECTED and s.table == '.dynsym']
    require((section.name, section.sh_addr, section.sh_type, section.sh_flags, section.sh_size, section.sh_addralign) ==
            (OUTPUT, START, 1, 6, SIZE, 4) and len(public) == 1 and public[0].st_shndx == section.index and
            typed(public[0]) == typed(selected) and len(list(relocations(elf))) == GOT_PROFILE['relocations'],
            'Metatype factory export, selected extent, or relocation scope differs')
    validate_mapping(elf, section, START)
    validate_dynamic(elf)  # Same fixed complete Miami loader context as the Achievement verifier.
    body = symbol_bytes(elf, selected)
    stack_roles(elf, body)
    require(digest(body) == RETAIL_BODY_SHA, 'Metatype factory full linked selection differs')
    assert_relocation_free(elf, selected)
    tables = [s for s in elf.defined_symbols('.symtab') if s.name == VTABLE]
    require(len(tables) == 1 and tables[0].st_value == 0x651610,
            'Metatype factory Stream absolute address differs')
    table, = tables
    require((table.st_shndx, table.st_size, table.st_info, table.st_other) == (SHN_ABS, 44, 0x11, 0),
            'Metatype factory linked Stream storage identity differs')
    if retail is not None:
        for name in ('.got', '.plt'):
            linked_section = elf.section(name)
            require(elf.read_at(linked_section.sh_addr, linked_section.sh_size)
                    == retail.read_at(linked_section.sh_addr, linked_section.sh_size),
                    'Metatype factory live GOT or PLT bytes differ')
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
                'Metatype factory direct Thumb helper differs: ' + name)
    require(not any(p[0] == 1 and p[2] < 0x65163C and 0x651610 < p[2] + p[5] for p in program_headers(elf)),
            'Metatype factory isolated image must not allocate the retail Stream vtable')
    placement = {'output': OUTPUT, 'input': INPUT, 'owner': owner, 'address': START, 'size': SIZE,
                 'display': 'GameObjectManager::CreateGameObjectFromMetatype(int)', 'kind': 'code'}
    headers = program_headers(elf)
    require([list(header) for header in headers] == record['linked_program_headers'],
            'Metatype factory complete linked program headers differ')
    load_hashes = [[i, digest(elf.data[ph[1]:ph[1] + ph[4]])] for i, ph in enumerate(headers) if ph[0] == 1]
    require(load_hashes == record['linked_full_load_sha256'], 'Metatype factory complete file-backed LOAD bytes differ')
    require(len(elf.data) == 4419551 and digest(elf.data) == LINKED_SHA,
            'Metatype factory complete linked ELF bytes differ')
    return {'elf_sha256': digest(elf.data), 'loads': loads, 'full_load_sha256': load_hashes,
            'seed_proof': verify_linked_seeds(elf, seeds, context),
            'map': map_proof(map_raw, [placement], seeds, elf), 'credit': ZERO}


def render(context):
    sources = retail_got._render_sources(context)
    lines = ['SECTIONS {', ' .plt 0x27e3c8 : { *(.plt) }',
             f' {OUTPUT} 0x{START:x} : {{ "{OBJECT}"({INPUT}) }}', ' .dynamic 0x673aa0 : { *(.dynamic) }',
             ' .got 0x673b88 : { *(.got.plt) *(.got) }', ' .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }',
             ' .hash 0xc00000 : { *(.hash) }', ' .dynsym : { *(.dynsym) }', ' .dynstr : { *(.dynstr) }',
             ' .rel.dyn : { *(.rel.dyn) *(.rel.got) }', ' .rel.plt : { *(.rel.plt) }', '}', '']
    return {**sources, 'script': ('context.ld', '\n'.join(lines))}


def validate_live_input(retail, path, hashes):
    require(retail_blob(path) == retail.data, 'Metatype factory retail input changed')
    _unchanged(hashes)


def build_context(obj, output, spec, *, tool, retail=None):
    record = validate_spec(spec)
    obj, output = Path(obj).absolute(), Path(output).absolute()
    require(obj.name == UNIT + '.o' and output.name == UNIT + '.elf' and obj.parent == output.parent and
            not obj.is_symlink() and not output.is_symlink(), 'Metatype factory compiler or linker paths differ')
    original = ElfFile.load(str(obj))
    validate_object(original, record)
    if retail is not None:
        validate_retail(retail, spec, record)
    context = expand(record)
    binaries = {name: _binary(name) for name in ('gcc', 'as', 'ld')}
    dsos = _dsos(binaries['gcc'])
    require([{'name': path.name, 'size': path.stat().st_size, 'sha256': digest(path.read_bytes())} for path in dsos] ==
            record['dsos'] and all(ElfFile.load(str(path)).soname() == path.name for path in dsos),
            'Metatype factory pinned NDK DSO identities or order differ')
    directory = Path(mkdtemp(prefix=UNIT + '.context-', dir=output.parent))
    require(directory.resolve() == directory and (directory / OBJECT).resolve() == obj,
            'Metatype factory context directory is not canonical')
    inputs = [obj, ROOT / SOURCE, ROOT / CONTEXT, ROOT / BASE, *binaries.values(), *dsos]
    retail_path = Path(retail.path).resolve() if retail is not None else None
    if retail_path is not None and retail_path.is_file():
        inputs.append(retail_path)
    require(not output.exists() or all(not output.samefile(path) for path in inputs), 'Metatype factory output aliases an input')
    hashes = _hashes(inputs)
    require(hashes[str(obj)] == digest(original.data) and hashes[str((ROOT / SOURCE).resolve())] == SOURCE_SHA and
            hashes[str((ROOT / CONTEXT).resolve())] == CONTEXT_SHA and hashes[str((ROOT / BASE).resolve())] == BASE_SHA,
            'Metatype factory validated input changed')
    if retail_path is not None and retail_path.is_file():
        validate_live_input(retail, retail_path, hashes)
    sources = {}
    for role, (name, text) in render(context).items():
        raw = text.encode('ascii')
        require(record['artifacts'][role] == {'name': name, 'size': len(raw), 'sha256': digest(raw)},
                'Metatype factory regenerated context input differs')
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
                'Metatype factory context native command differs')
        commands.append(list(map(str, result.args)))
        _unchanged(hashes)
        return result

    for name in ('as', 'ld'):
        version = run(name, '--version', capture_output=True, text=True).stdout.splitlines()
        require(version and re.search(r'\b2\.19(?:\D|$)', version[0]), 'Metatype factory requires GNU binutils 2.19')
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
        require(not list(relocations(ElfFile.load(str(path)))), 'Metatype factory metadata unexpectedly allocates relocations')
    linked_path, map_path = directory / 'linked.elf', directory / 'context.map'
    run('ld', '-shared', '-Bsymbolic', '-L', dsos[0].parent, '-rpath-link', dsos[0].parent,
        '-T', sources['script'], '-Map', map_path.name, '-o', linked_path, 'early-context.o', *dsos,
        *seeds.keys(), OBJECT, 'late-context.o')
    linked = ElfFile.load(str(linked_path))
    proof = validate_linked(linked, record, context, seeds, map_path.read_bytes(), retail=retail)
    _unchanged(hashes)
    require(digest(linked_path.read_bytes()) == proof['elf_sha256'] and digest(map_path.read_bytes()) == proof['map']['sha256'],
            'Metatype factory link proof inputs changed')
    (directory / 'provenance.json').write_text(json.dumps({'commands': commands, 'proof': proof, 'input_sha256': hashes,
        'retail_mode': 'live' if retail is not None else 'recorded_replay', 'credit': ZERO}, indent=2) + '\n', encoding='utf-8')
    os.replace(linked_path, output)
    published = ElfFile.load(str(output))
    require(published.data == linked.data, 'Metatype factory published image differs')
    return published
