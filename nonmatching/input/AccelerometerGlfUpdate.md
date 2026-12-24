# AccelerometerGlf::update (nonmatching)

| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_ZN16AccelerometerGlf6updateEd` | 0x3688d1 | 212 | [AccelerometerGlfUpdate.cpp](AccelerometerGlfUpdate.cpp) |

Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. Zero match credit. The size matches; the bytes differ from +0x32.

PLT externals, all from hud_plt.json: __aeabi_i2f 0x27ed90, __aeabi_fdiv 0x27f0b4,
__aeabi_f2iz 0x27e994.

Semantics (confirmed from the retail assembly):
- The screen scale factors are fetched after `Application::GetInstance()`.
- Keyboard 0 byte +434:
  - bit 0: the mouse x/y at +130/+132 is divided by the scale factors, truncated to
    short, offset by 240/160 and divided by 240/160. The result goes to
    `AccelerometerBase::moved(x, y, 0)`.
  - bit 1: `AccelerometerBase::moved(0, 0, 0)`.
  - neither: the virtual `moved` (+12) is called with zeros.
- Afterwards it calls `AccelerometerBase::update(elapsed)`.

Difference: block placement only. Retail falls through into the mouse branch (`bpl` to
the bit-1 test). GCC falls through into the virtual call and branches (`bmi`) to the
mouse code.

Attempts: 4.
1. Scale factors initialised before GetInstance. Prologue order differed.
2. Application local first. Only the layout differs.
3. Bitfield flags. Size changed.
4. Inverted if/else nesting. Same bytes as 2.
The source in this folder is form 2.

Later attempts (worker r4-ui; the total is 7, one over the limit of 6):

5. `__builtin_expect(emulationKeys & 1, 1)`: the mouse branch falls through as in retail, but
   the size is 196 because r8 and sl are no longer used for `elapsed` and the mouse pointer.
6. An inline `isDown(mask)` getter returning `(flags & mask) != 0`: 212 bytes, same as form 2.
7. Both tests through `isDown` with `__builtin_expect`: 196 bytes, block order as in retail,
   registers as in form 5.

## r21-d19: diagnosis and proposal (no new form compiled)

The saved form was recompiled unchanged: 212/212 bytes, 94 differ (block order and the scratch registers r1/r2). A proposal with high confidence
was written for the user's decision (`0x3688d0.md` of round 21): key 34 is a pair of bitfields as in the exact `Application::UpdateKeys`, and the test
is `if (keys[34].IsReleased()) ... else if (keys[34].IsDown()) ... else ...` with `IsReleased() = !IsDown() && WasDown()`. Jump threading keeps the
old frequencies there, and the simulator then gives retail's block order. The rotation of the reload registers points to the same source order.
Attempts stay at 7.
