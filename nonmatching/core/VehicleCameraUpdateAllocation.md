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
