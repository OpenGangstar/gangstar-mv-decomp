# Character::parkVehicle (0x310784, 200 B) - nonmatching

The saved form (10 differing bytes) is not in this tree. It is in branch history as
`nonmatching/characters/Character-parkVehicle-00310784/CharacterParkVehicle.cpp` (worker legacy-b). Attempts: 6 (limit reached).

## Round 21 diagnosis (r21-d1; no new form compiled, attempts unchanged)

Recompiled unchanged: `this` in r6, position and spawn point in r5; retail has the reverse. The allocator colours the pseudo with the higher total
block frequency first. The spawn pointer has about 6 references in the main path, `this` has one at the entry and 2 in the main path. With
f the frequency of the main path relative to the entry, `this` comes first only if 1 + 2f > 6f, so f must be below about 25%. The
saved form has 45%, because of its two `__builtin_expect` hints. The missing form is therefore one without hints, with a colder main path.
No complete form was found.
