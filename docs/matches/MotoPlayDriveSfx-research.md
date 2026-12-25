# Moto::playDriveSfx

**Update 2026-12-25 (r29-w8): matched.** `Moto::playDriveSfx` (0x341a1c, 516 bytes) is exact in `tu-moto`, after 4 more attempts (10 in
total). There is no `__builtin_expect` in the matching form.

What the simulator of the block reordering and the dumps showed:

- Retail's order of the blocks follows from ordinary predictions when the code behind the early exit has about a quarter of the frequency and
  the "not active" arm of each loop sound is written first. The frequency needs an even test of the driver: a pointer comparison directly
  in the `if` gets 15%. A `const bool enabled = (flags & 0x10) && ...` that is tested afterwards gives 50%.
- The two loop sounds are one inline helper with the active state as a parameter. Written in place, GCC inverts the flag.
- The stop code is a helper of its own. It is still a call when the branches are predicted, so the test in front of it gets the 29% of the call heuristic.
  It has to be inlined later, and that happens only when the call has at least about 10% of the frequency of the caller. Behind the pointer comparison it had 6 to 9% and stayed out of line.
- With these frequencies the playing result gets r5 and `gear` r6 without anything else.
- The comparison has to be in the function and not in an inline helper. In a helper its operands are exchanged, because the PHI of the converted `s_player` then has a higher SSA version than the driver.

| Attempt | Form | Result |
| --- | --- | --- |
| 7 | stop helper, loop sounds in place, driver test in an inline helper | 480 bytes, layout and registers right, stop helper not inlined |
| 8 | loop-sound helper, both early tests in an inline helper | 516 bytes, start of the function and one compare differ |
| 9 | the same with `getDriver() == Player::s_player` | operands of one compare exchanged |
| 10 | the test in a local `bool` | exact |

The names `stopSfx` and `updateLoopSfx` are not from the game.

The rest of this file is the earlier research.

## Moto::playDriveSfx near miss

- Symbol: `_ZN4Moto12playDriveSfxEj`, retail 0x341a1c, 516 bytes.
- Source: `MotoDriveSfx.patch`, which applies to `src/game/vehicles/Moto.cpp` (unit `tu-moto`,
  unchanged flags). The 37 selected functions of the unit stay the same at object level.
- Attempts: 6 of 6 (5 earlier, 1 by r8-weapon). At the limit.
- Best result: 516 bytes against 516, 163 differing bytes outside relocations. The instruction
  diff against retail fell from 118 to 68 lines.

## Decoded behaviour

The same as `Boat::playDriveSfx`, with two loop-sound updates in front:

- Skid sound 299 with stop flag +0x390. Active when +0x264 is above 0 and
  `isCompletelyGrounded()`.
- Wheelie sound 282 with stop flag +0x391. Active when flag bit 1 is set, either wheel is
  skidding (+0x34) and the control mode (+0x64) is 1.
- The stop flag is cleared when the sound is not playing. An active sound that is not playing is
  started. A playing sound is stopped once when it is no longer active or the bike was airborne.

`isSoundPlaying` must return `int`; a `bool` adds an `eors` normalisation. Expecting the active
and the still-playing cases to be false puts the start and stop blocks out of line as in retail.

## Remaining differences

1. Registers: retail keeps `gear` in r6 and the playing result in r5; the compiled code swaps
   them. Most of the remaining lines come from this.
2. The second wheel test. Retail falls through to it from the first; the compiled code moves it
   out of line. `Car::playDriveSfx` has the same two differences.
3. The `wasAirborne` test after `isAirborne()` is out of line in retail and inline here.

Earlier helper forms (nested if/else, combined condition, ternary stop selector, merged `stop`
bool, early returns) were worse.

## Round 21 (saved form recompiled unchanged, no new attempt)

The allocator serves `gear` directly after `this`, before the playing result, and so gives it r5. Retail serves the playing result
first. The cause of the order was not established.

Free recheck 2026-12-25 (not counted): `MotoDriveSfx.patch` in today's `Moto.cpp`: 516/516, 163 differing bytes.
