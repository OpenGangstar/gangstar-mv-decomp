# Vehicle::_shiftGears near miss

- Symbol: `_ZN7Vehicle11_shiftGearsEj`, retail 0x34d134, 236 bytes.
- Source: `VehicleShiftGears.cpp`, adapted from WCH Vehicle.cpp:299. In Miami the profile is 24 bytes with float shift speeds, the gear is an int, and the shift speed is multiplied by a scale at +0x1fc.
- Compiled size 236/236. Only difference: one spill store (`str r0,[sp,#12]`) is scheduled 4 instructions later than in retail.
- Cause: `profiles` (local .bss array `_ZN8gameloft7vehicle13gear_profilesL8profilesE`, 168 B) is never written in this translation unit. GCC therefore treats it as read-only, and sched2 moves the profile load ahead of the spill store.
  - Retail fills the array in `_GLOBAL__I_` of Vehicle.cpp.
  - A hidden-visibility global array produces exact code, but its symbol binding differs from retail's local one. The real fix needs the dynamic initializer, and its gear data is not known yet.
- Variants tried: unsigned gear, a non-const local, split branches, `!(a < b)`, a pointer to the profile, a non-const `shiftSpeeds`.
