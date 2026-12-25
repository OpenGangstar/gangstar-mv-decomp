# VehicleCamera::update (nonmatching, structural match)

| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_ZN13VehicleCamera6updateEf` | 0x354221 | 1004 | [VehicleCameraUpdateAllocation.cpp](VehicleCameraUpdateAllocation.cpp) |

Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. Zero match credit.

Externals:
- `Vehicle::getVelDirec`
- `vector3d<float>::normalize`
- `vector3d<float>::rotateXYBy(double, const vector3d&)`
- `Camera::setPosition` and `Camera::setLookAt`
- PLT: i2f, fmul, fadd, fsub, fdiv, fcmplt, fcmpgt, f2d, dcmplt, dcmpgt

The blocks, calls, constants and branch layout follow retail. The compiled size is 1000
bytes against retail's 1004.

The difference is register and stack allocation of the long-lived locals:
- Retail spills `velocityDirection` to sp+16 and keeps `acceleration` in sl.
- This build keeps `velocityDirection` in fp and spills `acceleration`.
Every block after that point shifts registers.

The other recovered semantics are recorded in the source:
- `distance` (+44) changes with acceleration while the view looks along the vehicle's
  up axis.
- `distance` is clamped to the target's [+944, +948].
- When reversing or driving forward, the camera swings around the vehicle with
  `rotateXYBy(±speed * 1.5 * dt * sign(frontDot))`.

Attempts: 2 here and 3 for `VehicleCameraUpdate.cpp`, so 5 of 6 in total. One remains.
1. if/else on `velocityDirection`. This is the form kept here.
2. `switch (velocityDirection)` with cases BACKWARD and FORWARD. Same allocation:
   `velocityDirection` in fp, with `acceleration` and `frontDot` spilled.

The earlier committed research for this function is in VehicleCameraUpdate.cpp. It is a
separate specimen and is left unchanged.

## Allocation analysis (worker r13-regs, nothing new compiled)

Read from the dumps of `VehicleCameraUpdate.cpp`, the best form. GCC spills the values with the lowest cost
per conflict first:

| Value | Cost | Per conflict | Ours | Retail |
| --- | ---: | ---: | --- | --- |
| `sideDot` | 9,856 | 428 | spilled | fp |
| `elapsed` | 14,688 | 473 | spilled | sp+12 |
| `velocityDirection` | 14,080 | 502 | fp | sp+16 |
| `speed` | 21,120 | 782 | r9 | r9 |
| `frontDot` | 18,640 | 847 | sl | r8 |

Retail needs `velocityDirection` below `sideDot`. Its cost is its definition and first test (7,041 each) plus the
second test (3,521), times 0.8. With 28 conflicts it must drop below about 11,980, but the definition and the first test
alone cost 11,266, so the second test would have to run almost never. The other way is for `sideDot`
to exceed about 11,550, which means that its two uses run about 7,390 times in 10,000 together, not 5,281. That
would need the rotation blocks to be more likely, although retail has both out of line. Retail tests
`velocityDirection == 3`, then `== 1`, and only then `frontDot`. Even switch
probabilities make the `sideDot` uses rarer, so they do not help either. No form that predicts retail was found.

## Second reading of the dumps (worker r18-world, no new attempt)

The unchanged `VehicleCameraUpdate.cpp` was compiled again with dumps. Five of six attempts
remain used.

- The frame is 8 bytes larger because the double copy of `frontDot` is spilled. Retail holds it
  in r6:r7. Here the pointer to `direction` gets r6 and the reloaded target pointer r5, so no
  adjacent pair is free. Retail has them the other way round, which leaves r6:r7 free.
- Both pointers are coloured straight after `this`, the target pointer first. Retail's registers
  suggest that `direction` comes first there.
- Retail places the block that stores the lower distance limit before the `frontDot < 1.0f`
  test. This source places it after the acceleration and rotation tests, so the block
  frequencies probably differ as well.

Next idea: look for a form that changes the block frequencies around the two distance limits.
That could change the block order, the order of the two pointers and the cost of `sideDot`
together. No source form that predicts all three was found, so the last attempt was not used.

## Round 21 (worker r21-d11)

The shared lead about a late-inlined `crossProduct` was checked by reading only. It does not apply directly: update calls
`getFacing` through the vtable (slot 5), and the cross product is in that function. A helper with a branch of its own,
such as a clamp for the two distance limits or a sign helper for `sideDot`, could change the block frequencies in the
same way. No form was worked out. Attempts so far: 5.

Free recheck 2026-12-25 (not counted): `VehicleCameraUpdate.cpp` in today's `tu-vehicle-camera`: 1004/1004 bytes, 151 differing bytes.

## Round 29 (r29-w1, dumps only, no attempt used; attempts so far: 5)

`VehicleCameraUpdate.cpp` rebuilt unchanged: 1004 bytes, 151 different. All tests after the two null checks are floating point or
combined conditions, so GCC gives every one of them 50 percent. With p for the first and q for the second rotation block, retail's choice
(`velocityDirection` spilled, `sideDot` in fp) needs `23 * (3 - p) < 28 * (1 + p + (1 - p) * q)`. With q = 0.5 that is p above 0.73,
although retail has the block out of line. Nested tests or a switch give p = 0.28, which is worse. The frequencies of the rotation blocks
are therefore not the cause. What is left is the number of conflicts: about 33 instead of 28 for `velocityDirection`, or
at most 19 instead of 23 for `sideDot`. Also open is why retail puts the block that stores the lower limit before the
`frontDot < 1.0f` test. No form predicts either, so the last attempt is still unused.

## Round 30 (r30-w6): attempt 6, parked

Attempt 6 is `VehicleCameraUpdate.cpp` with the two rotation conditions in inline bool helpers (`isBackingUp(direction, dot)` and
`isDrivingForward(direction, dot)`): 1004 bytes, 436 different, worse. The helper splits each condition into branches with 28% for the integer test,
so the rotation blocks fall to 986 and 493 and `sideDot` becomes cheaper still. In the saved form the condition stays one value
(`velocityDirection == 3 & frontDot < -0.5f`) and has 50%, which is closer to what retail needs.

The control flow of the saved form was compared with retail block by block. It is the same, except that retail puts the block that stores the
lower limit before the second acceleration block. Attempts so far: 6.
