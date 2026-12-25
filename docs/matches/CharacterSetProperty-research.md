# Character::setProperty (0x31d630) research

## Update 2026-12-25: matched

Unit `tu-character`, 1420 bytes, exact (round 31, r31-w2, 2 attempts in this visit, 12 in total).

- Attempt 11: the saved form with a scoped object (empty inline destructor) in case 8. Same bytes as the saved form (91 differing). In a function without a return value
  the empty join behind the arms is removed before the estimates, so the early return estimate stays.
- Attempt 12, matched: the passenger test `(movementFlags & 0x2000000) && getVehicle()` is an inline member, `isPassenger()`, which `moveOutOfVehicle` and `clean` use too. The name is ours
  and the helper is inferred; retail has no symbol for it.

Why it works: with three callers the early inliner leaves `isPassenger()` a call, so the test for `doorIndex = 1` has a call on its false side and gets 61% and not 39%. That lowers the
`aiGetVehicle()` test from frequency 36 to 23, below the 26 of the `value == 1` group, which is therefore placed first, as in retail. The two other calls are hot and
are inlined first. The call here is cold, but it is then the last one left, so inlining it makes the unit smaller and it is inlined as well. `isDriving()` has the same shape and stays a call in
cold places because it has more cold callers.

In case 0x2d the value is tested twice. That leaves no code, but it gives the place of `resetCollisions()`.

## Earlier notes (from the near-miss README)

| `setProperty(int, int)` | 0x31d630 | 1420 / 1420 | 91, one block group | 10, three forms identical |
- `setProperty`: in case 8 retail falls through to `doorIndex = 1` when `isDriving()` is true and
  places the remaining tests directly after the switch dispatch. Ours does the opposite, which moves
  the shared blocks. Marking `isDriving()` likely gives 1404 bytes and another wrong order.
- `setProperty`, case 8: `isDriving()` gives 39% to `doorIndex = 1` and 61% to the other tests. Retail needs the first at 50% or more. Why the
  other tests follow the switch dispatch directly in retail is open.
- Free recheck 2026-12-25 (not counted): `setProperty`: `CharacterTuNearMisses.cpp` in today's `tu-character`: 1412/1420, 1237 differing bytes.
- `setProperty` (0x31d630), attempt 6 of 6, now the saved form: 1416 / 1420, 171 differing bytes (before: 1412, 1237). It compiles in today's
  `Character.cpp` without any of the patches. In case 8 the conditions are one flat chain: `value == 1 && !isDriving() && ...`, then
  `value == 1 || isDriving()` for `doorIndex = 1`, then the other tests. The shared `doorIndex = 1` block then no longer gets the early return
  heuristic (39%), and all blocks before +0x4c4 are where retail has them. Three things are left, all after that offset:
  - The `resetCollisions()` block of case 0x2d has 29% (call heuristic) and frequency 56. Retail places it with the blocks of frequency 96, that is 50%.
    `if (value) stoppedDriving = true; else stoppedDriving = false; if (!value) resetCollisions();` would give that after jump threading (not compiled).
  - `fallDown()` comes before the `rand()` block in retail, ours is the reverse. Both have frequency 56.
  - Retail does not merge the `doorIndex = 0` block with the end of the `getClosestEntryPoint` block, and has it directly after the last
    `aiGetVehicle()` test. The older nested form kept that block apart, the new one merges it (4 bytes).
### Round 30: `setProperty` (r30-w2, 4 attempts, total 10, parked)

The saved form is now attempt 7: **1420 / 1420, 91 differing bytes**. Every block has retail's bytes; the only difference is that the four blocks of `value == 1` in case 8
(0x4ee to 0x525 in retail) come after the `aiGetVehicle()` and `getVehicle()` groups and not before them.

- 7: case 0x2d as `if (value) ... = true; else ... = false; if (!value) resetCollisions();`. This is confirmed: it gives retail's place for `resetCollisions()`. Case 8 has the
  driver's test nested in `if (value == 1) { if (...) { ...; break; } }`, followed by `if (value == 1 || isDriving())` as before. The `doorIndex = 0` block is separate again.
- 8: `if (value == 1) { ... else doorIndex = 1; } else if (isDriving()) doorIndex = 1; else chooseDoor(value);` with an inline member. 1412, 1208 differing. The member is
  inlined early, so `isDriving()` keeps 39%. The end of the function is in retail's order.
- 9: as 8 without the member and with `isDriving() || value == 1`. 1408, 1222 differing. 10: with `isDriving() && value != 1`. 1412, 1267 differing. `isDriving()` has 50% in both, but the
  merged `doorIndex = 1` block is hotter than the other side, so it is not placed next.

What retail needs in one form: `value == 1` taken with 28% (block frequency 54; form 7 has 13.7% and 26, against 36 for the `aiGetVehicle()` test), `isDriving()` at 50%, and one shared
`doorIndex = 1` block in the source. The 28% needs a block with a call directly behind the other side of `value == 1`, or an `aiGetVehicle()` test below 26.
