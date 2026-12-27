import copy
from dataclasses import replace
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from tools.elf import ElfFile, Section, Symbol
import struct

from tools.objdiff_view import INLINE_ARGUMENT_LIMIT, linked_symbol_view, objcopy, zero_section_addresses


class ObjdiffViewTests(unittest.TestCase):
    def setUp(self):
        self.directory = tempfile.TemporaryDirectory()
        self.addCleanup(self.directory.cleanup)
        root = Path(self.directory.name)
        self.source = root / 'original.elf'
        self.output = root / 'diagnostic.elf'
        self.source.write_bytes(b'abcdoriginal-metadata')
        self.image = ElfFile(str(self.source), self.source.read_bytes(), 3, 40, 0, 0x5000002)
        self.image.sections = [Section(0, '', 0, 0, 0, 0, 0, 0, 0, 0, 0),
                               Section(1, '.ctor', 1, 6, 0x1000, 0, 4, 0, 0, 4, 0)]
        self.image.symbols = [Symbol('constructor', 0x1001, 4, 0x12, 0, 1)]
        self.view = copy.deepcopy(self.image)
        self.view.path = str(self.output)
        self.view.data = b'abcdselected-metadata'
        self.view.sections[1] = replace(self.view.sections[1], name='.text.constructor', sh_addr=0)
        self.view.symbols[0] = replace(self.view.symbols[0], st_value=1)
        self.zeroed = []
        zeroing = patch('tools.objdiff_view.zero_section_addresses',
                        side_effect=lambda path, names: self.zeroed.append((Path(path), set(names))))
        zeroing.start()
        self.addCleanup(zeroing.stop)

    def invoke(self, callback=None):
        def tool(name, *args):
            self.assertEqual(name, 'objcopy')
            self.assertIn('--only-section=.ctor', args)
            self.assertIn('--keep-symbol=constructor', args)
            self.assertIn('--rename-section=.ctor=.text.constructor', args)
            self.assertFalse([arg for arg in args if str(arg).startswith('--change-section')])
            self.output.write_bytes(self.view.data)
            if callback:
                callback()
        with patch('tools.objdiff_view.ElfFile.load', return_value=self.view):
            return linked_symbol_view(self.image, self.output, ['constructor'], tool=tool)

    def test_diagnostic_preserves_original_and_complete_selected_bytes(self):
        self.assertEqual(self.invoke().data[:4], b'abcd')
        self.assertEqual(self.source.read_bytes(), self.image.data)
        self.assertIn('diagnostic_only_no_credit', self.output.with_suffix('.json').read_text())

    def test_a_linked_name_that_differs_is_shown_under_the_configured_name(self):
        # got-tools-v3.7.11: a credited static initializer carries our input path in the linked image.
        self.image.symbols = [Symbol('_GLOBAL__I_ours', 0x1001, 4, 0x02, 0, 1)]
        self.view.symbols[0] = replace(self.view.symbols[0], st_info=0x02)
        calls = []

        def tool(name, *args):
            calls.extend(args)
            self.output.write_bytes(self.view.data)
        with patch('tools.objdiff_view.ElfFile.load', return_value=self.view):
            linked_symbol_view(self.image, self.output, ['constructor'], tool=tool,
                               linked_names={'constructor': '_GLOBAL__I_ours'})
        self.assertIn('--redefine-sym=_GLOBAL__I_ours=constructor', calls)
        self.assertIn('--rename-section=.ctor=.text.constructor', calls)
        self.assertEqual(self.source.read_bytes(), self.image.data)

    def test_rejects_input_mutation_code_changes_abi_and_unrelated_payload(self):
        with self.assertRaisesRegex(ValueError, 'original linked image'):
            self.invoke(lambda: self.source.write_bytes(b'tampered'))
        self.source.write_bytes(self.image.data)
        self.view.data = b'xbcdselected-metadata'
        with self.assertRaisesRegex(ValueError, 'selected linked code'):
            self.invoke()
        self.view.data = b'abcdselected-metadata'
        self.view.e_flags = 0x4000002
        with self.assertRaisesRegex(ValueError, 'ABI header'):
            self.invoke()
        self.view.e_flags = self.image.e_flags
        self.view.sections.append(Section(2, '.extra', 1, 3, 0x2000, 4, 4, 0, 0, 4, 0))
        with self.assertRaisesRegex(ValueError, 'unrelated allocated'):
            self.invoke()

    def test_rejects_overwriting_verified_image_and_ambiguous_selection(self):
        for output, names in [(self.source, ['constructor']), (self.output, []),
                              (self.output, ['constructor', 'constructor'])]:
            with self.assertRaises(ValueError):
                linked_symbol_view(self.image, output, names, tool=lambda *args: None)

    def test_rejects_extra_bytes_inside_selected_section(self):
        self.view.sections[1] = replace(self.view.sections[1], sh_size=8)
        with self.assertRaisesRegex(ValueError, 'unrelated bytes'):
            self.invoke()

    def test_rejects_provenance_collision_before_writing(self):
        for output in (self.source.with_suffix('.elf'), self.source.with_suffix('.json')):
            # A JSON output aliases its own sidecar; the ELF case aliases input.
            with self.assertRaisesRegex(ValueError, 'distinct'):
                linked_symbol_view(self.image, output, ['constructor'], tool=lambda *args: None)
        renamed = self.source.with_suffix('.json')
        self.source.rename(renamed)
        self.image.path = str(renamed)
        with self.assertRaisesRegex(ValueError, 'distinct'):
            linked_symbol_view(self.image, renamed.with_suffix('.elf'), ['constructor'], tool=lambda *args: None)
        self.assertEqual(renamed.read_bytes(), self.image.data)

    def data_view(self):
        self.image.sections[1] = replace(self.image.sections[1], name='.table', sh_flags=3)
        self.image.symbols[0] = replace(self.image.symbols[0], name='table',
                                        st_value=0x1000, st_info=0x11)
        self.view.sections[1] = replace(self.image.sections[1], name='.data.table', sh_addr=0)
        self.view.symbols[0] = replace(self.image.symbols[0], st_value=0)

        def tool(name, *args):
            self.assertEqual(name, 'objcopy')
            self.assertIn('--rename-section=.table=.data.table', args)
            self.assertFalse([arg for arg in args if str(arg).startswith('--change-section')])
            self.assertIn('--keep-symbol=$d', args)
            self.assertNotIn('--keep-symbol=$t', args)
            self.output.write_bytes(self.view.data)

        with patch('tools.objdiff_view.ElfFile.load', return_value=self.view):
            return linked_symbol_view(self.image, self.output, ['table'], tool=tool, kind='data')

    def test_data_view_preserves_complete_object_and_original(self):
        self.assertEqual(self.data_view().data[:4], b'abcd')
        self.assertEqual(self.source.read_bytes(), self.image.data)
        self.assertIn('"kind": "data"', self.output.with_suffix('.json').read_text())

    def test_data_view_rejects_changed_initializer(self):
        self.view.data = b'xbcdselected-metadata'
        with self.assertRaisesRegex(ValueError, 'selected linked data'):
            self.data_view()

    def test_data_view_allows_zero_padding_up_to_the_section_alignment(self):
        self.image.sections[1] = replace(self.image.sections[1], sh_size=6)
        self.view.data = b'abcd\x00\x00selected-metadata'
        self.assertEqual(self.data_view().data[:6], b'abcd\x00\x00')
        for tail in (b'\x00\x01', b'\xc0\x46', bytes(4)):
            self.view.data = b'abcd' + tail + b'selected-metadata'
            self.image.sections[1] = replace(self.image.sections[1], sh_size=4 + len(tail))
            with self.subTest(tail=tail), self.assertRaisesRegex(ValueError, 'unrelated bytes'):
                self.data_view()

    def test_unknown_view_kind_rejected_before_command(self):
        for kind in ('object', True, None):
            with self.assertRaisesRegex(ValueError, 'code or data'):
                linked_symbol_view(self.image, self.output, ['constructor'],
                                   tool=lambda *args: self.fail('unexpected command'), kind=kind)

    def test_allows_only_one_trailing_thumb_nop_as_alignment_padding(self):
        self.view.sections[1] = replace(self.view.sections[1], sh_size=6)
        self.view.data = b'abcd\xc0\x46selected-metadata'
        self.assertEqual(self.invoke().data[:6], b'abcd\xc0\x46')
        for tail in (b'\x00\x00', b'\x46\xc0'):
            self.view.data = b'abcd' + tail + b'selected-metadata'
            with self.subTest(tail=tail), self.assertRaisesRegex(ValueError, 'unrelated bytes'):
                self.invoke()
        self.view.data = b'abcd\xc0\x46\xc0\x46selected-metadata'
        self.view.sections[1] = replace(self.view.sections[1], sh_size=8)
        with self.assertRaisesRegex(ValueError, 'unrelated bytes'):
            self.invoke()

    def test_comdat_section_with_two_selected_functions_is_named_after_its_leader(self):
        self.source.write_bytes(b'abcdefghoriginal-metadata')
        self.image.data = self.source.read_bytes()
        self.image.sections[1] = replace(self.image.sections[1], sh_size=8)
        self.image.symbols.append(Symbol('body', 0x1005, 4, 0x22, 0, 1))
        self.view.data = b'abcdefghselected-metadata'
        self.view.sections[1] = replace(self.view.sections[1], sh_size=8)
        self.view.symbols.append(Symbol('body', 5, 4, 0x22, 0, 1))

        def tool(name, *args):
            self.assertIn('--rename-section=.ctor=.text.constructor', args)
            self.assertNotIn('--rename-section=.ctor=.text.body', args)
            self.output.write_bytes(self.view.data)
        with patch('tools.objdiff_view.ElfFile.load', return_value=self.view):
            linked_symbol_view(self.image, self.output, ['constructor', 'body'], tool=tool)
        self.view.symbols[1] = replace(self.view.symbols[1], st_value=1)
        with patch('tools.objdiff_view.ElfFile.load', return_value=self.view), self.assertRaises(ValueError):
            linked_symbol_view(self.image, self.output, ['constructor', 'body'], tool=tool)

    def test_view_addresses_are_zeroed_after_objcopy_for_each_view_section(self):
        self.invoke()
        self.assertEqual(self.zeroed, [(self.output.resolve(), {'.text.constructor'})])


class ObjcopyArgumentTests(unittest.TestCase):
    def run_objcopy(self, options):
        calls = []
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)

            def tool(*args):
                text = Path(args[1][1:]).read_text() if str(args[1]).startswith("@") else None
                calls.append((args, text))
            objcopy(tool, options, root / "in.elf", root / "out.elf")
            self.assertEqual(list(root.iterdir()), [])
        (args, text), = calls
        self.assertEqual((args[0], args[-2].name, args[-1].name), ("objcopy", "in.elf", "out.elf"))
        return args, text

    def test_short_options_stay_on_the_command_line(self):
        args, text = self.run_objcopy(["--strip-all", "--keep-symbol=$t"])
        self.assertEqual((args[1:-2], text), (("--strip-all", "--keep-symbol=$t"), None))

    def test_long_options_go_through_a_response_file_unchanged(self):
        options = [f"--keep-symbol=_ZN9Character{index}fooEv" for index in range(3000)]
        self.assertGreater(sum(map(len, options)), 32767)
        args, text = self.run_objcopy(options)
        self.assertEqual((len(args), text.splitlines()), (4, options))

    def test_options_the_response_file_would_split_or_unescape_are_refused(self):
        padding = ["--strip-all" + "x" * INLINE_ARGUMENT_LIMIT]
        for bad in ("--keep-symbol=a b", "--keep-symbol=a\\b", "--keep-symbol='a'", "", "--keep-symbol=a*",
                    "--keep-symbol={a,b}", "--keep-symbol=\u00e9", "@other"):
            with self.subTest(option=bad), self.assertRaisesRegex(ValueError, "needs quoting"):
                self.run_objcopy([*padding, bad])


def tiny_elf(section_address=0x280fec, symbol_value=0x280fed, flags=6, shndx=1, phnum=1):
    """ET_DYN with one PT_LOAD, one code section, .symtab and .shstrtab."""
    shstr = b'\0.text.f\0.symtab\0.shstrtab\0'
    code = b'\x00\xbf' * 12
    symtab = bytes(16) + struct.pack('<IIIBBH', 0, symbol_value, 24, 0x12, 0, shndx)
    phoff, code_off = 52, 52 + 32 * phnum
    sym_off = code_off + len(code)
    str_off = sym_off + len(symtab)
    shoff = (str_off + len(shstr) + 3) & ~3
    header = bytearray(b'\x7fELF\x01\x01\x01' + bytes(9))
    header += struct.pack('<HHIIIIIHHHHHH', 3, 40, 1, 0, phoff, shoff, 0x5000002, 52, 32, phnum, 40, 4, 3)
    program = struct.pack('<8I', 1, 0, section_address & ~0xfff, section_address & ~0xfff,
                          code_off + len(code), code_off + len(code), 5, 0x8000) * phnum
    sections = [bytes(40),
                struct.pack('<10I', 1, 1, flags, section_address, code_off, len(code), 0, 0, 4, 0),
                struct.pack('<10I', 9, 2, 0, 0, sym_off, len(symtab), 3, 1, 4, 16),
                struct.pack('<10I', 17, 3, 0, 0, str_off, len(shstr), 0, 0, 1, 0)]
    body = bytes(header) + program + code + symtab + shstr
    return body + bytes(shoff - len(body)) + b''.join(sections), code


class ZeroSectionAddressTests(unittest.TestCase):
    def setUp(self):
        self.directory = tempfile.TemporaryDirectory()
        self.addCleanup(self.directory.cleanup)
        self.path = Path(self.directory.name) / 'view.elf'

    def test_zeroes_section_and_symbol_and_drops_program_headers(self):
        # mem-block-end-block: _Z8EndBlockP8MemBlock at 0x280fec shares the first
        # PT_LOAD with the file headers, so objcopy --change-section-address=0
        # failed with "Not enough room for program headers".
        raw, code = tiny_elf()
        self.path.write_bytes(raw)
        zero_section_addresses(self.path, {'.text.f'})
        view = ElfFile.load(str(self.path))
        section = view.section('.text.f')
        self.assertEqual(section.sh_addr, 0)
        self.assertEqual(view.data[section.sh_offset:section.sh_offset + section.sh_size], code)
        symbol = [s for s in view.symbols if s.name == 'f' or s.st_size == 24][0]
        self.assertEqual(symbol.st_value, 1)
        data = self.path.read_bytes()
        self.assertEqual(struct.unpack_from('<I', data, 28)[0], 0)
        self.assertEqual(struct.unpack_from('<H', data, 44)[0], 0)
        self.assertEqual(len(data), len(raw))

    def test_rejects_missing_unallocated_or_misplaced_input(self):
        cases = {'missing section': ({'.text.g'}, tiny_elf()[0]),
                 'not allocated': ({'.text.f'}, tiny_elf(flags=0)[0]),
                 'symbol before section': ({'.text.f'}, tiny_elf(symbol_value=0x280f00)[0]),
                 'not ELF32': ({'.text.f'}, b'\x7fELF\x02\x01' + tiny_elf()[0][6:])}
        for label, (names, raw) in cases.items():
            self.path.write_bytes(raw)
            with self.subTest(label), self.assertRaises(ValueError):
                zero_section_addresses(self.path, names)

    def test_only_header_section_address_and_symbol_value_bytes_change(self):
        raw, _ = tiny_elf()
        self.path.write_bytes(raw)
        before = ElfFile.load(str(self.path))
        zero_section_addresses(self.path, {'.text.f'})
        data = self.path.read_bytes()
        after = ElfFile.load(str(self.path))
        self.assertEqual(len(data), len(raw))
        for old, new in zip(before.sections, after.sections):
            # Every section except .symtab (whose st_value fields are checked below)
            # keeps its exact contents.
            if old.sh_type not in (2, 8):
                self.assertEqual(data[new.sh_offset:new.sh_offset + new.sh_size],
                                 raw[old.sh_offset:old.sh_offset + old.sh_size], old.name)
        shoff = struct.unpack_from('<I', raw, 32)[0]
        symtab = before.section('.symtab')
        allowed = set(range(28, 32)) | set(range(44, 46))
        allowed |= {shoff + 40 * index + 12 + k for index in range(len(before.sections)) for k in range(4)}
        allowed |= {symtab.sh_offset + entry + 4 + k
                    for entry in range(0, symtab.sh_size, 16) for k in range(4)}
        changed = {index for index, (a, b) in enumerate(zip(raw, data)) if a != b}
        self.assertTrue(changed)
        self.assertLessEqual(changed, allowed)
