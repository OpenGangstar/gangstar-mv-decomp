# Application::UpdateKeys (0x288654, 932 B): bytes match, blocked by the unit rules

`ApplicationUpdateKeys.patch` applies to `src/game/app/Application.cpp` at commit d3c298c
(`git apply`). It also needs `-fsigned-char` in the flags of unit `tu-application`.

`tryunit --measure` reports these three functions as identical and no regression in the other
100 functions of the unit:

- `Application::UpdateKeys` (0x288654, 932 B);
- `glitch::core::fast_atof_move` (0x2843c4, 352 B, weak, library code);
- `glf::InputDevice::InputPrimitiveArray<glf::Cursor>::operator[]` (0x285088, 108 B, weak, library code).

The full `tryunit` fails, so the unit does not contain them:

- UpdateKeys addresses the `__FUNCTION__` name of `operator[]` as the `.rodata` anchor plus 0x40.
  glitch's `fast_atof_table` (64 bytes) comes first in that section. GCC places it first only when a
  function that is expanded earlier reads it, and in retail that is `fast_atof_move`.
- `fast_atof_move` cannot be a selected symbol: `kept_weak needs a tu.tsv row of this TU anchored at the
  function's own start`, and `config/tu.tsv` has no rows for library functions.
- It cannot be an extra definition: `extra-only bindings are allowed only on legacy units`, for
  `__aeabi_fadd`, `__aeabi_fmul`, `__aeabi_ui2f` and `powf`.

A rule that accepts a weak library function whose retail copy lies in the unit's own TU as a verified,
uncredited extra would unblock it. Its retail callers are the inline `setString` and `getFloat`
functions of glitch's attribute classes.

What gave the match: `ButtonState` holds two one-bit fields read through bool accessors, and
`operator[]` clamps with `if (index > count) index = count;`.
