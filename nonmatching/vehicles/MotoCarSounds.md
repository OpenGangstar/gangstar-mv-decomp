# Moto::UpdateCarSounds research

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
