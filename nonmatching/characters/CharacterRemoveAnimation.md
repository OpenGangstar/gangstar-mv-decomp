# Character::removeMainAnimation (0x30c8f0, 40 B) / removeSubAnimation (0x30c918, 40 B) - nonmatching

Source: `CharacterRemoveAnimation.cpp` (no externals). Both bodies call vtable +388
`setAnimation(-1 / -2, 1.0f, false, 6, blend, false)`. Size 40 matches; only the scheduling of
`movs r5,#6` vs `str r1,[sp,#4]` differs (retail materialises 6 before storing `blend`).
Attempts (3 forms, same diff): dispatch-struct call, unsigned blend parameter type with a
named animation constant, real placeholder virtual on a base class.
