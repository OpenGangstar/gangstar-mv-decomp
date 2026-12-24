# Moto::playDriveSfx near miss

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
