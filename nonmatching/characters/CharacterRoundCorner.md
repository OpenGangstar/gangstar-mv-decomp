# Character::roundCorner (0x30c770, 224 B) - nonmatching

Source: `CharacterRoundCorner.cpp`. Externals: setDestination, __aeabi_fcmpeq (PLT 0x27e580),
__aeabi_fadd, __aeabi_fmul.
Same size and instruction stream apart from register allocation. Retail keeps cornerOffset.X
in r7 and the 0x544 offset in r8 or sl. Ours keeps X in r8 and 0x544 in r7.
Attempts (4): explicit member adds plus implicit copy (also wrong copy code), member-wise
operator= and operator+= (current file), and a nested zero test.

Fifth attempt, in the merged unit: an inline `operator==` against `vector3df()` plus the shared vector
operators. The bytes are the same as for the current file (224 / 224, 116 differing).

Allocation, read from the IRA dump of the current file (no new form): the offsets 0x540 and 0x544 of the
main path are coloured in order of memory cost divided by remaining conflicts. Ours gives 0x540 34440 / 9
and 0x544 27552 / 11, so 0x540 takes r7 and 0x544 takes r8. Retail needs the opposite order. Then
cornerOffset.X and the Y sum fall into r7 and the first 0x544 into r8, as in retail. One attempt is left.
