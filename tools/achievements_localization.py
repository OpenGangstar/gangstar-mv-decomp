"""Closed normal-link verification for Miami achievement list localization."""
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
from .elf import ElfFile, EM_ARM, ET_DYN, ET_REL
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .load_metatypes import absolute_pair, validate_live_input
from .load_spawn_points import BASE, BASE_SHA, COMMON, ZERO
from .nobits_globals import _same_typed
from .project import ROOT, assert_relocation_free, digest, relocations, select, symbol_bytes
from .statistics_constructor_context import canonical_sha
from .statistics_constructor_link import map_proof, retail_branch, typed
from .statistics_constructor_seeds import verify_linked_seeds
from .thumb_calls import retail_bindings, validate_plt

MODE = 'miami_achievements_localization_v1'
PROFILE = 'miami-achievements-localization-v1'
UNIT = 'achievements-localization'
SELECTED = '_ZN7Widgets12Achievements18UpdateLocalizationEv'
SOURCE = 'src/game/ui/AchievementsUpdateLocalization.cpp'
CONTEXT = 'config/android-arm-achievements-localization-context.json'
SOURCE_SHA = 'a07590a5da410ef5febc12e9532a46971eafc5b56add52c68762d5af7b572627'
CONTEXT_SHA = 'fa4f0a01fd270c479fdaef544b4b10f19717e517dc781dc5d3cdce3deb424eb4'
RETAIL_BODY_SHA = '385c93eb1d8aed6938ec18695b456980cb4c2975846c79e3f49033307bb76a5b'
START, SIZE, LITERALS = 0x36045c, 540, 484
GOT = 0x673b88
SINGLETON = '_ZN18AchievementManager20s_achievementManagerE'
INPUT, OUTPUT, OBJECT = '.text.' + SELECTED, '.achievements_localization', '../' + UNIT + '.o'
DISPLAY = 'Widgets::Achievements::UpdateLocalization()'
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
    require(digest(raw) == CONTEXT_SHA, 'Achievements localization context hash differs')
    record = json.loads(raw)
    expected = {'source': SOURCE, 'flags': FLAGS, 'symbols': {SELECTED: {'kind': 'code', 'address': hex(START | 1)}},
                'external_functions': record['external_functions'], 'external_globals': record['external_globals'],
                'verification_mode': MODE, 'context': CONTEXT, 'context_sha256': CONTEXT_SHA}
    require(_same_typed(spec, expected) and record['profile'] == PROFILE and _same_typed(record['credit'], ZERO),
            'Achievements localization closed verification specification differs')
    require(digest((root / SOURCE).read_bytes()) == SOURCE_SHA == record['source_sha256'],
            'Achievements localization source differs')
    return record


def validate_unit_record(spec, runtime, record):
    expected = {'origin': 'game', 'section': '.text', 'size': SIZE, 'sha256': RETAIL_BODY_SHA,
                'verification': 'got_linked_code', 'external_functions': record['external_functions'],
                'external_globals': record['external_globals'], 'context_profile': PROFILE,
                'context_sha256': spec['context_sha256']}
    require(_same_typed(runtime, expected), 'Achievements localization verification record differs')
    return record['external_functions']


def expand(record, root=None):
    root = ROOT if root is None else root
    raw = (root / BASE).read_bytes()
    require(digest(raw) == BASE_SHA, 'Achievements localization common GOT context differs')
    base = json.loads(raw)
    require(base['retail'] == record['retail'] and base['dsos'] == record['dsos'] and
            base['context_symbol_fields'] == retail_got.SYMBOL_FIELDS and _same_typed(record['credit'], ZERO),
            'Achievements localization closed GOT identity differs')
    declarations = [row for row in base['context_symbols'] if row[0] != SELECTED]
    require(len(declarations) + 1 == len(base['context_symbols']), 'Expected one removed Achievements declaration')
    for index, row in record['counterparts']:
        declarations.insert(index, row)
    require(canonical_sha(declarations) == record['declarations_sha256'],
            'Achievements localization context declaration order differs')
    return {**{key: base[key] for key in COMMON}, 'context_symbols': declarations,
            'context_symbol_fields': retail_got.SYMBOL_FIELDS, 'schema_version': 1, 'profile': PROFILE,
            'credit': ZERO, 'retail': record['retail']}


def validate_mapping(elf, section, start):
    markers = [(s.name, s.st_value - start, s.st_size, s.st_info, s.st_other)
               for s in elf.defined_symbols('.symtab') if s.st_shndx == section.index
               and start <= s.st_value < start + SIZE and s.name.startswith(('$a', '$d', '$t'))]
    require(markers == [('$t', 0, 0, 0, 0), ('$d', LITERALS, 0, 0, 0)],
            'Achievements localization Thumb and literal mappings differ')


def validate_readonly(raw, row):
    size = row['string_size']
    text = raw[:size]
    require(len(raw) == row['size'] == ((size + 3) & ~3) and text.endswith(b'\0') and b'\0' not in text[:-1]
            and digest(text) == row['string_sha256'] and raw[size:] == bytes((-size) % 4)
            and digest(raw) == row['section_sha256'], f'Achievements readonly string or padding differs: {row["symbol"]}')


def validate_object(elf, record):
    original = record['first_object']
    require((elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000),
            'Achievements localization original must be ARM EABI5 ET_REL')
    symbol = select(elf, SELECTED, 1, kind='code')
    section = elf.sections[symbol.st_shndx]
    require((symbol.st_size, symbol.st_info, symbol.st_other) == (SIZE, 0x12, 0) and
            (section.name, section.sh_addr, section.sh_size, section.sh_type, section.sh_flags,
             section.sh_addralign, section.sh_entsize) == (INPUT, 0, SIZE, 1, 6, 4, 0),
            'Achievements localization selected original extent differs')
    validate_mapping(elf, section, 0)
    symbols = [s for s in elf.symbols if s.table == '.symtab']
    readonly = {}
    for row in record['readonly_strings']:
        ro = elf.section(row['input'])
        require(ro is not None and (ro.sh_type, ro.sh_addr, ro.sh_size, ro.sh_flags, ro.sh_addralign,
                                   ro.sh_entsize) == (1, 0, row['size'], 2, 4, 0),
                'Achievements localization readonly ownership differs')
        validate_readonly(elf.data[ro.sh_offset:ro.sh_offset + ro.sh_size], row)
        locals_ = [s for s in symbols if s.name == row['symbol']]
        require(len(locals_) == 1 and
                (locals_[0].st_shndx, locals_[0].st_value, locals_[0].st_size, locals_[0].st_info,
                 locals_[0].st_other) == (ro.index, 0, row['string_size'], 1, 0),
                'Achievements localization readonly symbol identity differs')
        readonly[row['anchor']] = ro
    require({s.index for s in elf.sections if s.is_alloc and s.sh_size} == {section.index, *(r.index for r in readonly.values())}
            and [s for s in symbols if s.st_bind and not s.is_undefined] == [symbol]
            and [s.name for s in symbols if s.st_type == 4] == [Path(SOURCE).name],
            'Achievements localization original allocates another owner')
    roles = original['relocations']
    imports = [s for s in symbols if s.st_bind and s.is_undefined]
    require(Counter(s.name for s in imports) == Counter({row[2]: 1 for row in roles if row[1] != 24}) and
            all((s.st_shndx, s.st_value, s.st_info, s.st_size, s.st_other) == (0, 0, 0x10, 0, 0) for s in imports),
            'Achievements localization original imports differ')
    rel_sections = [s for s in elf.sections if s.sh_type in (4, 9)]
    require(len(rel_sections) == 1 and
            (rel_sections[0].name, rel_sections[0].sh_type, rel_sections[0].sh_flags, rel_sections[0].sh_addr,
             rel_sections[0].sh_size, rel_sections[0].sh_info, rel_sections[0].sh_addralign, rel_sections[0].sh_entsize,
             elf.sections[rel_sections[0].sh_link].name) == ('.rel' + INPUT, 9, 0, 0, 37 * 8, section.index, 4, 8, '.symtab'),
            'Achievements localization original REL table differs')
    body = symbol_bytes(elf, symbol)
    for rel, (off, kind, name, word) in zip(relocations(elf), roles, strict=True):
        target = symbols[rel.symbol_index]
        require((rel.location, rel.type_id, rel.target_section, rel.symbol_table, rel.addend, rel.overlap_width)
                == (off, kind, section.index, '.symtab', None, 4) and target.name == name
                and body[off:off + 4].hex() == word, 'Achievements localization canonical REL site differs')
        if kind == 24:
            require((target.st_shndx, target.st_value, target.st_size, target.st_info, target.st_other)
                    == (readonly[name].index, 0, 0, 0, 0), 'Achievements localization GOTOFF anchor differs')
        else:
            require(target in imports, 'Achievements localization external REL lacks its import')
    require(len(elf.data) == original['size'] and digest(elf.data) == original['sha256']
            and digest(body) == original['selected_sha256'], 'Achievements localization original compiler bytes differ')
    return body


def validate_fixed_bytes(original, retail, record):
    fixed = record['first_object']['nonrelocated_equal']
    masked = {i for off, _, _, _ in record['first_object']['relocations'] for i in range(off, off + 4)}
    require(len(original) == len(retail) == SIZE and SIZE - len(masked) == fixed == 392 and
            all(a == b for i, (a, b) in enumerate(zip(original, retail)) if i not in masked),
            'Achievements localization original fixed bytes differ')


def validate_consumers(elf, body, record):
    words = dict(zip(range(LITERALS, SIZE, 4), struct.unpack_from('<14I', body, LITERALS)))
    require(words == dict(record['literal_words']) and body[20:22] == b'\xf8\x44'
            and START + 24 + words[LITERALS] == GOT == elf.section('.got').sh_addr,
            'Achievements localization GOT origin or fixed literal words differ')
    for row in record['got_slots']:
        address = GOT + words[row['literal_offset']]
        require(address == row['slot'] and
                _same_typed(retail_got.normalize_relocations(elf, address, 4), row['rows']),
                'Achievements localization guard or singleton GOT join differs')
    for row in record['readonly_strings']:
        require((GOT + words[row['relocation_offset']]) & 0xffffffff == row['address'],
                'Achievements localization readonly GOTOFF join differs')
    bindings = record['external_functions']
    for offset, name, opcode in record['call_sites']:
        target = int(bindings[name]['address'], 16) & ~1
        require(retail_branch(body, offset, START + offset, opcode) == target,
                f'Achievements localization branch destination differs: {name}')
    for name, binding in bindings.items():
        if 'plt_got' in binding:
            validate_plt(elf, name, binding)


def validate_retail(elf, spec, record):
    context = expand(record)
    require(digest(elf.data) == record['retail']['sha256']
            and elf.needed_libraries() == [row['name'] for row in record['dsos']]
            and retail_bindings(elf, spec) == record['external_functions']
            and retail_got._inventory_tables(elf) == tuple(context[key] for key in COMMON),
            'Achievements localization retail or native context differs')
    symbol = select(elf, SELECTED, START | 1, kind='code')
    code = elf.sections[symbol.st_shndx]
    body = symbol_bytes(elf, symbol)
    require((code.name, code.sh_type, code.sh_flags, symbol.st_size, symbol.st_info, symbol.st_other)
            == ('.text', 1, 6, SIZE, 0x12, 0) and digest(body) == RETAIL_BODY_SHA,
            'Achievements localization retail Thumb selection differs')
    exact_file_load(elf, code, 5)
    assert_relocation_free(elf, symbol)
    validate_mapping(elf, code, START)
    validate_consumers(elf, body, record)
    for row in record['readonly_strings']:
        address, size = row['address'], row['size']
        ro = elf.section_for_address(address)
        require(ro is not None and ro.name == '.rodata' and ro.sh_flags == 2 and ro.contains(address + size - 1)
                and not retail_got.normalize_relocations(elf, address, size),
                'Achievements localization live readonly string extent differs')
        validate_readonly(elf.read_at(address, size), row)
    storage = record['external_globals'][SINGLETON]
    address = int(storage['address'], 16)
    singleton = select(elf, SINGLETON, address, kind='data')
    bss = elf.sections[singleton.st_shndx]
    tail = [row for row in program_headers(elf) if row[0] == 1 and row[2] < address + 4 and address < row[2] + row[5]]
    require((singleton.st_size, singleton.st_info, singleton.st_other) == (4, 0x11, 0)
            and bss.name == storage['section'] == '.bss' and bss.sh_type == 8 and bss.sh_flags == 3
            and bss.contains(address + 3) and len(tail) == 1 and tail[0][6] == 6
            and tail[0][2] + tail[0][4] <= address < address + 4 <= tail[0][2] + tail[0][5]
            and digest(struct.pack('<8I', *tail[0])) == storage['storage_load_sha256']
            and not retail_got.normalize_relocations(elf, address, 4), 'Achievements singleton NOBITS storage differs')
    return record


def linked_loads(elf, record, allocations):
    raw = elf.data
    header = struct.unpack_from('<16sHHIIIIIHHHHHH', raw)
    linked = record['linked']
    require([header[0].hex(), *header[1:]] == linked['header'], 'Achievements localization exact ELF32 header differs')
    headers = program_headers(elf)
    require([list(row) for row in headers] == linked['program_headers'], 'Achievements localization program headers differ')
    ph_end, sh_start = header[5] + header[9] * header[10], header[6]
    sh_end = sh_start + header[11] * header[12]
    plt = elf.section('.plt')
    require(0 < ph_end <= plt.sh_offset and sh_start % 4 == 0 and sh_end <= len(raw)
            and headers[0][1] == 0 and plt.sh_offset + plt.sh_size == headers[0][4]
            and headers[0][6] == 5, 'Achievements localization first RX LOAD header coverage differs')
    require([s.name for s in elf.sections] == linked['section_names']
            and elf.sections[header[13]].name == '.shstrtab' and raw[sh_start:sh_start + 40] == bytes(40),
            'Achievements localization section header inventory differs')
    shstr, sym, strings = (elf.section(name) for name in ('.shstrtab', '.symtab', '.strtab'))
    require(shstr.sh_type == strings.sh_type == 3 and (sym.sh_type, sym.sh_entsize, sym.sh_link) == (2, 16, strings.index)
            and shstr.sh_offset + shstr.sh_size <= sh_start
            and not any(raw[shstr.sh_offset + shstr.sh_size:sh_start])
            and sym.sh_offset == sh_end and sym.sh_offset + sym.sh_size == strings.sh_offset
            and strings.sh_offset + strings.sh_size == len(raw),
            'Achievements localization trailing section tables differ')
    digests = []
    previous = 0
    for kind, offset, address, _, size, memory, flags, align in headers:
        if kind != 1:
            continue
        require(size == memory and previous <= offset and offset + size <= sh_start
                and flags in (4, 5, 6) and align == 4096 and address % align == offset % align
                and not any(raw[previous:offset]), 'Achievements localization LOAD extent or file gap differs')
        cursor = offset or ph_end
        members = sorted((s for s in allocations if address <= s.sh_addr < address + size),
                         key=lambda s: s.sh_offset)
        require(members, 'Achievements localization LOAD lacks owned allocations')
        for section in members:
            require(cursor <= section.sh_offset and not any(raw[cursor:section.sh_offset]),
                    'Achievements localization LOAD contains mapped padding bytes')
            cursor = section.sh_offset + section.sh_size
        require(cursor == offset + size, 'Achievements localization LOAD has an unowned tail')
        digests.append(digest(raw[offset:offset + size]))
        previous = cursor
    require(digests == linked['load_sha256'], 'Achievements localization complete LOAD bytes differ')
    return digests


def placements(record, owner):
    return [dict(output=OUTPUT, input=INPUT, owner=owner, address=START, size=SIZE, display=DISPLAY, kind='code'),
            *(dict(output=row['output'], input=row['input'], owner=owner, address=row['address'], size=row['size'],
                   display=None, kind='data') for row in record['readonly_strings'])]


def validate_linked(elf, record, context, seeds, map_raw, *, owner=OBJECT, retail=None):
    symbol = select(elf, SELECTED, START | 1, kind='code')
    code = elf.sections[symbol.st_shndx]
    body = symbol_bytes(elf, symbol)
    require((elf.e_type, elf.e_machine, elf.e_flags, symbol.st_size, symbol.st_info, symbol.st_other)
            == (ET_DYN, EM_ARM, 0x05000002, SIZE, 0x12, 0) and code.name == OUTPUT
            and digest(body) == RETAIL_BODY_SHA, 'Achievements localization exact linked code differs')
    assert_relocation_free(elf, symbol)
    validate_mapping(elf, code, START)
    expect = placements(record, owner)
    for row in expect:
        sec = elf.section(row['output'])
        require(sec is not None and
                (sec.sh_addr, sec.sh_size, sec.sh_type, sec.sh_flags, sec.sh_addralign, sec.sh_entsize)
                == (row['address'], row['size'], 1, 6 if row['kind'] == 'code' else 2, 4, 0),
                'Achievements localization linked selected section differs')
    for row in record['readonly_strings']:
        validate_readonly(elf.read_at(row['address'], row['size']), row)
    allocations = sorted((s for s in elf.sections if s.is_alloc and s.sh_size), key=lambda s: s.sh_addr)
    names = [row['output'] for row in expect] + [
        '.plt', '.dynamic', '.got', '.seeds', '.hash', '.dynsym', '.dynstr', '.rel.dyn', '.rel.plt']
    require(Counter(s.name for s in allocations) == Counter(names) and
            all(a.sh_addr + a.sh_size <= b.sh_addr for a, b in zip(allocations, allocations[1:])),
            'Achievements localization has unexpected or overlapping allocation')
    for sec in allocations:
        exact_file_load(elf, sec, 5 if sec.is_exec else 6 if sec.sh_flags & 1 else 4)
    load_hashes = linked_loads(elf, record, allocations)
    got_context._validate_linked_context(elf, context, [symbol], profile=GOT_PROFILE)
    validate_dynamic(elf)
    require(elf.needed_libraries() == [row['name'] for row in record['dsos']],
            'Achievements localization dynamic library order differs')
    rels = list(relocations(elf))
    require(Counter(s.name for s in elf.sections if s.sh_type in (4, 9)) == {'.rel.dyn': 1, '.rel.plt': 1}
            and Counter(row.section for row in rels) == {'.rel.dyn': 3194, '.rel.plt': 303}
            and all(GOT <= row.location < GOT + 14000 for row in rels),
            'Achievements localization runtime REL table scope differs')
    selected = [s for s in elf.symbols if s.name == SELECTED and s.table == '.dynsym']
    require(len(selected) == 1 and selected[0].st_shndx == code.index and typed(selected[0]) == typed(symbol),
            'Achievements localization dynamic export differs')
    wanted = Counter(tuple(row) for row in context['context_symbols'])
    wanted.update((typed(symbol), typed(select(elf, 'seed_globals', kind='code')),
                   typed(select(elf, 'seed_imports', kind='code')),
                   ('', '0x0', 0, 0, 0, 0, True), ('', hex(START), 0, 0, 3, 0, False)))
    require(Counter(typed(s) for s in elf.symbols if s.table == '.dynsym') == wanted,
            'Achievements localization complete typed dynamic inventory differs')
    validate_consumers(elf, body, record)
    for name, row in record['external_functions'].items():
        if 'plt_got' not in row:
            absolute_pair(elf, name, int(row['address'], 16), row['size'], 0x12)
    absolute_pair(elf, SINGLETON, int(record['external_globals'][SINGLETON]['address'], 16), 4, 0x11)
    if retail is not None:
        for sec in [elf.section('.got'), elf.section('.plt'), *(elf.section(row['output']) for row in expect)]:
            require(elf.read_at(sec.sh_addr, sec.sh_size) == retail.read_at(sec.sh_addr, sec.sh_size),
                    'Achievements localization linked extent differs from live retail')
    require(len(elf.data) == record['linked']['size'] and digest(elf.data) == record['linked']['sha256'],
            'Achievements localization complete linked ELF differs')
    return {'elf_sha256': digest(elf.data), 'load_sha256': load_hashes,
            'map': map_proof(map_raw, expect, seeds, elf), 'seeds': verify_linked_seeds(elf, seeds, context),
            'readonly_bytes': sum(row['size'] for row in record['readonly_strings']), 'credit': ZERO}


def render(context, record):
    sources = retail_got._render_sources(context)
    lines = ['SECTIONS {', ' .plt 0x27e3c8 : { *(.plt) }']
    lines.extend(f' {r["output"]} 0x{r["address"]:x} : {{ "{r["owner"]}"({r["input"]}) }}'
                 for r in placements(record, OBJECT))
    lines.extend([' .dynamic 0x673aa0 : { *(.dynamic) }', ' .got 0x673b88 : { *(.got.plt) *(.got) }',
                  ' .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }',
                  ' .hash 0xc00000 : { *(.hash) }', ' .dynsym : { *(.dynsym) }', ' .dynstr : { *(.dynstr) }',
                  ' .rel.dyn : { *(.rel.dyn) *(.rel.got) }', ' .rel.plt : { *(.rel.plt) }', '}', ''])
    return {**sources, 'script': ('context.ld', '\n'.join(lines))}



def build_context(obj, output, spec, *, tool, retail=None):
    record = validate_spec(spec)
    obj, output = Path(obj).absolute(), Path(output).absolute()
    require(obj.name == UNIT + '.o' and output.name == UNIT + '.elf' and obj.parent == output.parent and
            not obj.is_symlink() and not output.is_symlink(), 'Achievements localization compiler or linker paths differ')
    original = ElfFile.load(str(obj))
    original_body = validate_object(original, record)
    if retail is not None:
        validate_retail(retail, spec, record)
        validate_fixed_bytes(original_body, retail.read_at(START, SIZE), record)
    context = expand(record)
    binaries = {name: _binary(name) for name in ('gcc', 'as', 'ld')}
    dsos = _dsos(binaries['gcc'])
    require([{'name': path.name, 'size': path.stat().st_size, 'sha256': digest(path.read_bytes())} for path in dsos] ==
            record['dsos'] and all(ElfFile.load(str(path)).soname() == path.name for path in dsos),
            'Achievements localization pinned NDK DSO identities or order differ')
    directory = Path(mkdtemp(prefix=UNIT + '.context-', dir=output.parent))
    require(directory.resolve() == directory and (directory / OBJECT).resolve() == obj,
            'Achievements localization context directory is not canonical')
    inputs = [obj, ROOT / SOURCE, ROOT / CONTEXT, ROOT / BASE, *binaries.values(), *dsos]
    retail_path = Path(retail.path).resolve() if retail is not None else None
    if retail_path is not None and retail_path.is_file():
        inputs.append(retail_path)
    require(not output.exists() or all(not output.samefile(path) for path in inputs), 'Achievements localization output aliases an input')
    hashes = _hashes(inputs)
    require(hashes[str(obj)] == digest(original.data) and hashes[str((ROOT / SOURCE).resolve())] == SOURCE_SHA and
            hashes[str((ROOT / CONTEXT).resolve())] == CONTEXT_SHA and hashes[str((ROOT / BASE).resolve())] == BASE_SHA,
            'Achievements localization validated input changed')
    if retail_path is not None and retail_path.is_file():
        validate_live_input(retail, retail_path, hashes)
    sources = {}
    for role, (name, text) in render(context, record).items():
        raw = text.encode('ascii')
        require(record['artifacts'][role] == {'name': name, 'size': len(raw), 'sha256': digest(raw)},
                'Achievements localization regenerated context input differs')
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
                'Achievements localization context native command differs')
        commands.append(list(map(str, result.args)))
        _unchanged(hashes)
        return result

    for name in ('as', 'ld'):
        version = run(name, '--version', capture_output=True, text=True).stdout.splitlines()
        require(version and re.search(r'\b2\.19(?:\D|$)', version[0]), 'Achievements localization requires GNU binutils 2.19')
    seeds = {}
    for role in ('global_source', 'import_source'):
        path = sources[role].with_suffix('.o')
        run('gcc', *retail_got.HARNESS_FLAGS, '-c', sources[role], '-o', path.name)
        hashes.update(_hashes([path]))
        seeds[path.name] = ElfFile.load(str(path))
    validate_seed_objects(*seeds.values())
    require(all(digest(elf.data) == record['seed_objects'][name] for name, elf in seeds.items()),
            'Achievements localization complete seed objects differ')
    got_names = {row['name'] for row in context['global_references']}
    for role, late in (('early_metadata', False), ('late_metadata', True)):
        path = sources[role].with_suffix('.o')
        run('as', '-march=armv5te', '-meabi=5', '-o', path.name, sources[role])
        hashes.update(_hashes([path]))
        _metadata_object(path, [row for row in context['context_symbols'] if (row[0] in got_names) == late])
        require(not list(relocations(ElfFile.load(str(path)))) and
                digest(path.read_bytes()) == record['seed_objects'][path.name],
                'Achievements localization metadata object or relocation scope differs')
    linked_path, map_path = directory / 'linked.elf', directory / 'context.map'
    run('ld', '-shared', '-Bsymbolic', '-L', dsos[0].parent, '-rpath-link', dsos[0].parent,
        '-T', sources['script'], '-Map', map_path.name, '-o', linked_path, 'early-context.o', *dsos,
        *seeds.keys(), OBJECT, 'late-context.o')
    linked = ElfFile.load(str(linked_path))
    proof = validate_linked(linked, record, context, seeds, map_path.read_bytes(), retail=retail)
    _unchanged(hashes)
    require(digest(linked_path.read_bytes()) == proof['elf_sha256'] and digest(map_path.read_bytes()) == proof['map']['sha256'],
            'Achievements localization link proof inputs changed')
    (directory / 'provenance.json').write_text(json.dumps({'commands': commands, 'proof': proof, 'input_sha256': hashes,
        'retail_mode': 'live' if retail is not None else 'recorded_replay', 'credit': ZERO}, indent=2) + '\n', encoding='utf-8')
    os.replace(linked_path, output)
    published = ElfFile.load(str(output))
    require(published.data == linked.data, 'Achievements localization published image differs')
    return published
