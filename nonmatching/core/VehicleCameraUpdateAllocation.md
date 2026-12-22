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

Attempts: 2. 4 remain.
1. if/else on `velocityDirection`. This is the form kept here.
2. `switch (velocityDirection)` with cases BACKWARD and FORWARD. Same allocation:
   `velocityDirection` in fp, with `acceleration` and `frontDot` spilled.

The earlier committed research for this function is in VehicleCameraUpdate.cpp. It is a
separate specimen and is left unchanged.
