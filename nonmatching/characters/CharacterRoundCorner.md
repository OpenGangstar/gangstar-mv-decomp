# Character::roundCorner (0x30c770, 224 B) - nonmatching

Source: `CharacterRoundCorner.cpp`. Externals: setDestination, __aeabi_fcmpeq (PLT 0x27e580),
__aeabi_fadd, __aeabi_fmul.
Same size and instruction stream apart from register allocation. Retail keeps cornerOffset.X
in r7 and the 0x544 offset in r8 or sl. Ours keeps X in r8 and 0x544 in r7.
Attempts (4): explicit member adds plus implicit copy (also wrong copy code), member-wise
operator= and operator+= (current file), and a nested zero test.

Fifth attempt, in the merged unit: an inline `operator==` against `vector3df()` plus the shared vector
operators. The bytes are the same as for the current file (224 / 224, 116 differing).
