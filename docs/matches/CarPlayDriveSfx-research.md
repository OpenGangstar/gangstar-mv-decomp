# Car::playDriveSfx (`_ZN3Car12playDriveSfxEj`, 0x33a06c, 520 B)

## Update 2026-12-25: matched (r30-w5, attempt 8, one in round 30)

EXACT in `tu-car` (520 bytes). The form is the one of the matched `Moto::playDriveSfx` (see `MotoPlayDriveSfx-research.md`): both early
tests in a local `bool`, one inline helper for a loop sound with the active state as a parameter, a second helper for the stop code, and no
`__builtin_expect`. The differences are the rear wheels (`wheels[2]` and `wheels[3]`) and the member names. The names of the two
helpers and of the stop flags are not from the game.

The text below is the history before the match. The saved source it names was removed.

Status: nonmatching after 6 attempts (round 8, worker audio). GOT generic mode (got-tools-v2).
Census kinds: PLT and RELATIVE-named (`Player::s_player`).

The semantics are fully decoded. The kept source is the attempt-5 form: 516/520 B, 343 non-reloc diffs.
- The early-out, the GOT `s_player` compare and the sound-299 block line up with retail.
- `__builtin_expect(rolling, 0)` and the `playing` branches make the play/stop blocks out of line, as in retail.

Remaining differences:
- **Registers:** retail keeps `gear` in r6 and the sound-playing result in r5; ours swaps them.
- **Second-sound condition** `(flags & 2) && (pressed[196] || pressed[268]) && driveMode == 1`:
  - Retail falls through from the `pressed[196]` test to the `pressed[268]` test.
  - The false case (`r7 = 0`) is out of line.
  - Retail forms the byte addresses with `adds rX, #0xc4` and `ldrb [rX]`; ours uses `movs` and `ldrb [r3, r2]`.
- **Landing/gear tail:** differs mostly by registers.

Tried:
- `!rolling || wasAirborne` combined form: 572 B.
- Explicit nested `if (rolling) / else if (playing)`: 516 B.
- `&&`-form locals: 524 B.
- Expect hints on rolling/playing: 516 B, 343 diffs. This is the kept source.
- A bool array for the controls: no change.
- Expect on `pressed[196]`: 524 B.

## Diagnosis, worker r21-d24 (no attempt used)

The saved form was rebuilt unchanged (516 bytes against 520). Findings:

1. Offsets 196 and 268 from the pointer at +0x88 are not entries of a control table. `Car.cpp` has `WheelInfo` with a size of
   0x48 and `skidding` at +0x34, so they are `wheels[2].skidding` and `wheels[3].skidding`, the rear wheels. The exact
   `Helicopter::respondToCollision` stores to the same members with the `adds rX, #196` form that this function has in retail
   for its loads. This probably also explains the `movs` and `ldrb [r3, r2]` difference.
2. Retail loads `driver` before `s_player`. The exact `Boat::playDriveSfx` does this with
   `Character* current = driver; if (Player::s_player != current) return;`.
3. Block order. A search with the block reordering simulator reproduces the first 32 of 39 blocks when the code after the two early
   tests has a frequency from 2000 to 2600 out of 10000. Here it has 1319 (0.61 * 0.216). The first wheel test must also go
   to its true side with about 21% to 29%, and the second wheel test with 50% or more. The last seven blocks differ only in the
   position of the block that starts sound 299. A frequency of 2500 would be two even tests; 2163 would be a first test
   without loss. Which source form gives these numbers is open. Both `__builtin_expect` calls are also a guess.
4. `gear` in r6 and the playing result in r5: not explained; the frequencies above may decide this too.

`Moto::playDriveSfx` has the same second-wheel and landing-block differences, so points 3 and 4 apply there as well.
The function is at its limit of 6 attempts. Because points 3 and 4 are open there is no proposal.

Free recheck 2026-12-25 (not counted): `CarPlayDriveSfx.cpp` in today's `Car.cpp`: 516/520, 343 differing bytes.

## Hint from `Moto::playDriveSfx` (2026-12-25, r29-w8, nothing compiled for this function)

The Moto version is exact now, see `docs/matches/MotoPlayDriveSfx-research.md`. Its form should carry over: an inline helper for a loop sound with the
active state as a parameter, a second helper for the stop code, a local `bool` for the two early tests, and no `__builtin_expect`.

## Round 29 (r29-w6): one new attempt, 7 in total

The block reordering simulator (`rollout/bbro-sim`) now gives the complete retail order, all 37 blocks, from the graph of the saved form. It needs
these probabilities, and no `__builtin_expect`:

| Test | Needed | What gives it |
| --- | --- | --- |
| `flags & 0x10` | 61% to continue | early return |
| driver is the player | 39% to continue; only about 39% works with the 61% above | early return and call heuristic together, but **no** pointer heuristic. The plain compare always gets the pointer heuristic (22%) |
| sound active, both loops | 16% to 20.7% | early return and call heuristic together: 20.7%. The active arm must begin with a call that is still a call at profile time, and it must end at the return of its function |
| sound playing, inactive arm | up to 39% | early return, call, or both |
| brake flag, wheel 2, wheel 3, to the mode test | 61 / 39 / 61% or 50 / 29 / 71% | the first set is a function with two `return false` tests and `return controlMode == 1` |
| `wasAirborne`, then `hasAWheelDown()` | 50% and 50%, or 39% and 61% | open. The present form has 29% and 50% |

So each loop sound is updated by an inlined function with its own profile. The active arm calls a second function that has at least two callers, because
GCC inlines a function with one caller before it makes the profile.

Attempt 7: inline helpers `isPlayer`, `isBurningOut` (two `return false` tests), `startLoopSound`, `stopLoopSound` and `updateLoopSound`, no hints.
528 bytes. GCC inlined `isPlayer`, `isBurningOut` and `startLoopSound` (one caller each) before the profile, so the active test kept 50% and the player test
kept the pointer heuristic. The start arm did get 20.7% and the stop arm 39%.

The member at +0x34 of the wheels is `onGround` in `Car.cpp` (`VehicleWheel`), so the second sound plays when a rear wheel is on the ground.

Next: find why the player test has no pointer heuristic, and why the call to `hasAWheelDown()` does not lower the landing test. Both must be right before
the block order can match. The saved source stays the best form. `Moto::playDriveSfx` has the same code.
