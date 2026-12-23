# GetLocalPosition (nonmatching)

| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_Z16GetLocalPositionPN7gameswf9characterEff` | 0x3b1f5d | 176 | [MenuFXGetLocalPosition.cpp](MenuFXGetLocalPosition.cpp) |

Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. Zero match credit.

The function is adapted from WCH, with the matrix identity constructor and the transform
inlined. Its PLT externals are __aeabi_fmul (0x27f18c) and __aeabi_fadd (0x27efdc), both
from hud_plt.json.

The size matches and the bytes match up to +0x50. There, the two `1.0f` stores of the
identity matrix are swapped. Retail stores `[sp,#0]` and then `[r4,#16]`; this build
stores `[r4,#16]` and then `[sp,#0]`.

Attempts: 5. Forms 1, 2 and 5 give identical bytes, so work on it has stopped.
1. memset with m00 then m11.
2. memset with m11 then m00. Same bytes as 1.
3. Six explicit element stores. Diverged earlier, at +0x4.
4. `inverse` declared before `world`. Size changed.
5. In `src/game/rendering/menufx.cpp`, with the unit's own matrix class and the inverse taken in an
   inline `matrix::transform_by_inverse`, as in gameswf. Same bytes as 1.
The source in this folder is form 1.
