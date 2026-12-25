# Moto::UpdateCarSounds

Update 2026-12-25 (round 29, r29-w8): matched. `Moto::UpdateCarSounds` (0x34169c, 464 bytes) is in
`src/game/vehicles/Moto.cpp`, unit `tu-moto`, which is exact with 40 functions. Four attempts in this visit, 36 in all
(6, 26 test functions, 4).

The condition is written as in the iPad branch of West Coast Hustle's `Vehicle::UpdateCarSounds`: the failing case first, joined
with `||`, and then `else if`:

```
if (previousSoundGear != gear || !(flags & 1u) || rpm == 0 || trigger)
    load = 0;
else if (flags & 1u)
    load = mode;
else
    load = previousSoundLoad;
```

1. The repeated test. `!(flags & 1u)` converts the masked bit to `bool` first, the second test compares the masked word itself.
   The value range pass knows the range of the `bool` only, so it keeps the second test. In RTL both share one `and`, and the first
   common subexpression pass knows only that the zero-extended `bool` is not zero, so the test stays there too. The combiner then drops
   the extension, and what is left is retail's `ands r0, r2` with `beq` and, later, `cmp r0, #0`. With `&&` both tests
   are the same expression and the second one is removed.
2. The layout. The compiler does not predict a comparison of two `float` values, so both ways have 50% and the block order takes the
   true edge. With `!=` that is the block that stores 0; the rest of the condition goes to the end of the function, as in retail.

Forms compiled in this visit:

| Form | Size | Result |
|---|---|---|
| `&&` order, signed `throttle` with `!= 0` and then `> 0` | 452 | second test removed by the value range pass |
| `&&` order, `throttle` as a bit-field, `> 0` inside | 468 | second test kept, but byte loads |
| `\|\|` order, second read as `unsigned char` | 452 | layout right, second test removed in RTL |
| `\|\|` order, `else if (flags & 1u)` | 464 | exact |

The rest of this file is the earlier research.

## Moto::UpdateCarSounds research

Inactive source for `_ZN4Moto15UpdateCarSoundsEv` (0x34169d, 464 bytes).
No credit. Adapted from WCH Vehicle::UpdateCarSounds and from the matched Miami
Vehicle::UpdateCarSounds field view (worker vehicles).
Flags: default Miami set. Externals: `CarSounds::Update`, PLT `__aeabi_fdiv`,
`__aeabi_i2f`, `__aeabi_fmul`, `__aeabi_f2iz`, `__aeabi_fcmpeq`.

## Field map (proved by retail)

0x180 flags (bit 0 = throttle), 0x194 gear (-1 = held rpm), 0x1d0 CarSounds*,
0x1d4 params, 0x1d8 idle rpm, 0x1e0 previous rpm, 0x1e4 mode, 0x1e8 trigger,
0x1ec/0x1f0 min/range, 0x1f8/0x1fc pitch/max speed, 0x200 previous load,
0x204 load duration, 0x208 countdown, 0x20c previous gear (float),
0x450 idle-sound byte.

## Attempts (6)

1. Vehicle-style `bool throttle` computed before the condition: 215/223.
2. Inline `(flags180 & 1)` in the condition: 215/223.
3. `load = (flags & 1) ? 1 : previousSoundLoad`: folded, 215/223.
4. WCH-style `if (throttle) load = mode; else load = previousSoundLoad`: folded.
5. `load = 0` first, then a nested `if (prevGear == gear)` (the kept source): 211/223. This variant is the only one that puts the throttle block out of line as retail does.
6. Nested if/else with `bool throttle`: the layout regressed.

## Remaining difference

Retail keeps `r0 = flags & 1` as a value and re-tests it inside the block (`cmp r0, #0` / else `load = previousSoundLoad`). This is a dead test that GCC did not fold, so the original source has an inner `throttle ? mode : previousSoundLoad` form whose condition VRP could not prove. In ours the inner test is always folded away.
Retail also stores `load = 0` only on the false paths, not up front.

## Next hypothesis

Throttle may come from a bitfield, or from an inlined helper that returns bool through a cast, which would hide the range from VRP. Alternatively, a switch with a single case (Vehicle uses `switch (driveState)`) may have been reduced after VRP.

## Test functions (round 21, counted as 26 attempts, 32 in total)

26 spellings of a repeated test of a bit were compiled in small functions with other names. They repeat this function's
throttle condition with fewer fields, so they count as attempts and the limit of 6 is exceeded. The spellings: `bool`, `int`, `unsigned char` and `float`
locals, inline getters, `switch`, inverted copies, a value chosen before the condition, and signed and unsigned masks. GCC
removes the second test in all of them except two. It stays if the bit is read once as a bit-field and once through a
mask, but then the word is loaded twice, which retail does not do. It also stays if the choice is made before the
condition, but then its block is not inside the condition. None of these explains retail's single load with two tests.

Free recheck 2026-12-25 (not counted): `MotoCarSounds.cpp` in today's `Moto.cpp`: 438/464, 247 differing bytes.
