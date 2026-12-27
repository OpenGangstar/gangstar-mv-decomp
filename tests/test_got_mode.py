"""Verification modes are explicit; a unit cannot bring context fields into the default mode."""

import unittest

from tools import build


class GotModeTests(unittest.TestCase):
    def test_mode_is_explicit_and_existing_default_preserved(self):
        self.assertEqual(build.verification_mode({}), 'default')
        self.assertEqual(build.GENERIC_MODES, ('miami_got_generic_v1', 'miami_tu_v1'))
        fields = {'context': 'config/android-arm-got-context.json', 'context_sha256': '0' * 64,
                  'external_globals': {'test_vtable': {'address': '0x1234'}}}
        for field, value in fields.items():
            with self.subTest(field=field), self.assertRaisesRegex(ValueError, 'explicit'):
                build.verification_mode({field: value})

    def test_unknown_and_retired_modes_reject(self):
        for mode in ('accept_any_relocation', 'miami_got_v1', 'miami_local_string_v1', 'miami_menu_focus_v1',
                     'miami_application_instance_v1', 'miami_file_manager_ctors_v1',
                     'miami_statistics_constructors_v1', 'miami_objective_localization_v1',
                     'miami_achievements_localization_v1'):
            with self.subTest(mode=mode), self.assertRaisesRegex(ValueError, 'unknown'):
                build.verification_mode({'verification_mode': mode})


if __name__ == '__main__':
    unittest.main()
