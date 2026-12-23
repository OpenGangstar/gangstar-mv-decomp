# Vehicle::_shiftGears near miss

- Symbol: `_ZN7Vehicle11_shiftGearsEj`, retail 0x34d134, 236 bytes.
- Source: `VehicleShiftGears.cpp`, adapted from WCH Vehicle.cpp:299. In Miami the profile is 24 bytes with float shift speeds, the gear is an int, and the shift speed is multiplied by a scale at +0x1fc.
- Compiled size 236/236. Only difference: one spill store (`str r0,[sp,#12]`) is scheduled 4 instructions later than in retail.
- Cause: `profiles` (local .bss array `_ZN8gameloft7vehicle13gear_profilesL8profilesE`, 168 B) is never written in this translation unit. GCC therefore treats it as read-only, and sched2 moves the profile load ahead of the spill store.
  - Retail fills the array in `_GLOBAL__I_` of Vehicle.cpp.
  - A hidden-visibility global array produces exact code, but its symbol binding differs from retail's local one. The real fix needs the dynamic initializer, and its gear data is not known yet.
- Variants tried: unsigned gear, a non-const local, split branches, `!(a < b)`, a pointer to the profile, a non-const `shiftSpeeds`.

## Gear data and static initializer (decoded later from the listing, not compiled)

The cause above can be removed, because the data that the initializer writes is now known. No form was
compiled for this: the variants above already exceed the limit of six forms, so it needs a ruling.
`_adjustEnginePitch` and `_processAccel` index the same array and are at their limits too.

`_GLOBAL__I_` of Vehicle.cpp (0x3492cc, 392 bytes) fills one `.bss` block, 0xaa7d18 to 0xaa7e8c, through section
anchors at +0x80 and +0x100. The unit would have to be compiled with `-fno-data-sections` for this. The block holds, in address order,
`profiles[7]`, `glitch::ps::vHalf`, `gameloft::ai::civ_vehicle`, `cop_vehicle`, `scripted_vehicle` (as in
`src/game/app/GSFade.cpp`), then `car0`, `car1`, `car2`, `truck1`, `boat1`, `boat2`, `bike2`.

```cpp
struct GearProfile {
    GearProfile(int gears, float minimum, float maximum, const float* speeds, const float* powers)
        : gearCount(gears), minPitch(minimum), maxPitch(maximum),
          shiftDrop(minimum + (maximum - minimum) * 0.2f), shiftSpeeds(speeds), gearPowers(powers) {}
    int gearCount;             // +0x00
    float minPitch;            // +0x04
    float maxPitch;            // +0x08
    float shiftDrop;           // +0x0c
    const float* shiftSpeeds;  // +0x10
    const float* gearPowers;   // +0x14
};
```

| Profile | Gears | Minimum | Maximum | `<name>_gearChangeSpeeds` | `<name>_gearPowers` |
|---|---:|---:|---:|---|---|
| car0 | 5 | 0.28 | 1.2 | 0.35, 0.55, 0.8, 0.91, 1 | 2.2, 1.35, 0.9, 0.3, 0.15 |
| car1 | 5 | 0.28 | 1 | 0.4, 0.6, 0.8, 0.92, 1 | 1.5, 1.2, 0.8, 0.6, 0.1 |
| car2 | 6 | 0.28 | 1 | 0.5, 0.6, 0.74, 0.84, 0.95, 1 | 1.5, 1.2, 0.7, 0.5, 0.2, 0.01 |
| truck1 | 5 | 0.28 | 1 | 0.34, 0.47, 0.65, 0.85, 1 | 1.5, 1.3, 0.9, 0.5, 0.15 |
| boat1 | 1 | 0.28 | 2 | null | 1 |
| boat2 | 3 | 0.28 | 2 | 0.34, 0.65, 1 | 1.5, 1.3, 0.9 |
| bike2 | 4 | 0.28 | 1 | 0.5, 0.75, 0.88, 1 | 1.3, 0.8, 0.5, 0.2 |

The formula of `shiftDrop` gives the bits of the three retail constants (0x3eed9169, 0x3ed91688, 0x3f1fbe77).
The parameter types and the constructor are an inference. The tables are in `.rodata` from 0x5c2760 to 0x5c2844, and Boat.cpp
has its own copy of the same header data at 0x5c1a18.
