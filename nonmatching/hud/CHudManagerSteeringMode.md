# CHudManager::setSteeringMode (nonmatching, near match)

| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_ZN11CHudManager15setSteeringModeENS_12SteeringModeE` | 0x2c20b1 | 248 | [CHudManagerSteeringMode.cpp](CHudManagerSteeringMode.cpp) |

Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. Zero match credit.

The source is adapted from the WCH match, with Miami's bit-mask steering modes:
- 2, 0x80000, 0x800000, and default 1.
- Throttle modes 0xc004 and 0x300008.

The size, block layout and literal pool match retail. The `hasControls(mask)` inline
helper fixed the layout.

Only two instructions differ, at +0x3c and +0xb4. They are the copies before `ands` in the
first test of each throttle check. Retail copies the mask (`adds r1, r3, #0; ands r1, r2`).
This build copies the controls value (`adds r1, r2, #0; ands r1, r3`).

Attempts: 5.
1. Plain `(controls & C) == C`. Same copy, and the call blocks were in a different order.
2. `(C & controls) == C`, with the if/else swapped. Same bytes as attempt 1.
3. `hasControls` helper. Layout fixed; only the copy remains. This is the form kept here.
4. Helper as `(mask & controls)`. Same bytes.
5. Signed `int` controls and mask. Same bytes.
