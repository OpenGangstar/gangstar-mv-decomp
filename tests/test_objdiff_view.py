import copy
from dataclasses import replace
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from tools.elf import ElfFile, Section, Symbol
from tools.objdiff_view import linked_symbol_view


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

    def invoke(self, callback=None):
        def tool(name, *args):
            self.assertEqual(name, 'objcopy')
            self.assertIn('--only-section=.ctor', args)
            self.assertIn('--keep-symbol=constructor', args)
            self.assertIn('--rename-section=.ctor=.text.constructor', args)
            self.assertIn('--change-section-address=.ctor=0', args)
            self.output.write_bytes(self.view.data)
            if callback:
                callback()
        with patch('tools.objdiff_view.ElfFile.load', return_value=self.view):
            return linked_symbol_view(self.image, self.output, ['constructor'], tool=tool)

    def test_diagnostic_preserves_original_and_complete_selected_bytes(self):
        self.assertEqual(self.invoke().data[:4], b'abcd')
        self.assertEqual(self.source.read_bytes(), self.image.data)
        self.assertIn('diagnostic_only_no_credit', self.output.with_suffix('.json').read_text())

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
            self.assertIn('--change-section-address=.table=0', args)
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

    def test_unknown_view_kind_rejected_before_command(self):
        for kind in ('object', True, None):
            with self.assertRaisesRegex(ValueError, 'code or data'):
                linked_symbol_view(self.image, self.output, ['constructor'],
                                   tool=lambda *args: self.fail('unexpected command'), kind=kind)
