# Character::parkVehicle research

Update 2026-12-25: matched in `tu-character`, 200 bytes, round 29, 4 attempts in that visit (10 in total). The source has no hints.

What made it match: the condition is written with small inline members, `car->isRented() || car->isActive()`, where `isActive()` is
`isVisible() && (!m_body || (objectFlags & 0x800))` and `isVisible()` is the usual scene node test. (These member names are ours; retail keeps no symbols for them.)
Each inline member that returns a `bool` with `&&` or `||` leaves its own value test. The tests are threaded away after the profile pass,
in more than one step, so the main path keeps a very low frequency (375 of 10000). That puts it directly behind the rented test and
gives `this` r5 and the spawn point r6.

Attempts of round 29: the condition written out in place (196 / 200, 133 differing); one inline member for the whole condition, with nested `if`s and with
early returns (both 196, 130 differing); the matched form.

The older history follows.

The saved form (10 differing bytes) is not in this tree. It is in branch history as
`nonmatching/characters/Character-parkVehicle-00310784/CharacterParkVehicle.cpp` (worker legacy-b). Attempts: 6 (limit reached).

## Round 21 diagnosis (r21-d1; no new form compiled, attempts unchanged)

Recompiled unchanged: `this` in r6, position and spawn point in r5; retail has the reverse. The allocator colours the pseudo with the higher total
block frequency first. The spawn pointer has about 6 references in the main path, `this` has one at the entry and 2 in the main path. With
f the frequency of the main path relative to the entry, `this` comes first only if 1 + 2f > 6f, so f must be below about 25%. The
saved form has 45%, because of its two `__builtin_expect` hints. The missing form is therefore one without hints, with a colder main path.
No complete form was found.
