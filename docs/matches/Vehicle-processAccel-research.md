# Vehicle::_processAccel (nonmatching)

## Update 2026-12-25: matched (attempt 8, r29-w6)

`src/game/vehicles/Vehicle.cpp`, unit `tu-vehicle`, 440 bytes at 0x345f1c. Two attempts in round 29:

1. One `progress = clamp(progress, 0.0f, 1.0f)` after all three gear branches, with the same `clamp` as the exact `_adjustEnginePitch`. The branch for a
   single gear sets the progress to 1, and GCC threads that constant through both tests. The threaded edge subtracts its frequency from the
   `t < 1` block (3600 - 1944 = 1656), which puts it below the limit of 2000 that the round 21 diagnosis asked for. 440 bytes, 4 bytes different.
2. `minBrakeSpeed += time / -100.0f` instead of `minBrakeSpeed = time / -100.0f + minBrakeSpeed`: exact.

The members have the names of `Vehicle.cpp`: the state is `driveState`, the throttle is `minBrakeSpeed`, the engine sound is `body`, and the last two stores are
`body->WakeUp()`. The array number of the compiler-generated constant in `grabSceneNode` changed from C.169 to C.173 in the unit's configuration.

The history below is unchanged.

- Symbol: `_ZN7Vehicle13_processAccelEi`, 0x345f1c, 440 B.
- Census kinds: GOTOFF-bss (gear_profiles::profiles) and PLT.
- Source: `VehicleProcessAccel.cpp`. It needs `-fno-data-sections` so the header statics form the
  retail .bss block 0xaa7d18..0xaa7e8c (profiles[7], vHalf, the three ai kinds, car0..bike2).
- These results come from the standalone probe only. No unit was created, so the .bss layout was not checked by `tryunit` either.

What the function does:
- In state 3, targetRpm (0x1ac) = idleRpm (0x94) * rpmScale (0x18c).
- Otherwise it lerps between engineScale (0x8c) * gearRatios[gear-1] and engineScale * gearRatios[gear].
- The lerp factor is the progress through the gear: speed (0x3d4) / 1000 * 3600 / maximumSpeed (0x1fc)
  against shiftSpeeds, clamped to 0..1. Profiles with one gear use low 0, factor 1.
- Then throttle (0x1b0) += accel / -100, floored at 0.
- Finally engineSound (0x250) clears flag 8 and zeroes +140.
- The profile entry adds `gearRatios` at +20, which audio's `_adjustEnginePitch` view lists as unobserved.

Instructions, registers and libcalls all match. The remaining difference is block order:
- Retail emits the out-of-line blocks as state-3, gear==1 (with its own duplicated `t < 0` test), then `t < 1`.
- GCC puts the `t < 1` block before the gear==1 block. The `beq.n` to that block then goes out of range,
  which turns it into `bne.n` plus `b.n` (+2 bytes).
- There are also two scheduling differences: `movs r5, #216` and `movs r7, #0`.

Six forms were tried and none moved the block:
1. `irr::core::clamp` by reference (worse: it spills to the stack)
2. if / else-if
3. a ternary
4. two separate ifs
5. swapping the gear test
6. a clamp inside each gear branch

Measured again without a source change inside `tu-vehicle`, where the static initializer fills the profiles
(still 6 forms): 432 bytes against 440. The registers and the order of the calls stay as they were. The block for gear 1 still
comes after the `t < 1` block, and ours now shares one `t < 0` test with it, where retail has a copy. The layout of
the statics is therefore not the cause of this difference.

## Round 21 (r21-d3): cause of the remaining difference

No changed form was compiled. The attempt count stays at 6.

The `t < 1` block has a frequency of 2628 and is placed in round 2, before the block for gear 1 (1472). Retail needs it below 2000. It would then follow the block for gear 1, and GCC would copy the `t < 0` test there, as in retail. No source form is known.

Free recheck 2026-12-25 (not counted): `VehicleProcessAccel.cpp` in today's `Vehicle.cpp`: 432/440, 222 differing bytes.
