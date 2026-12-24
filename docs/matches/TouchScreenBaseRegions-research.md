# TouchScreenBase region queries (nonmatching)

## Update 2026-12-25: matched (r29-w5, attempts 7 and 8)

`isRegionPressed` (0x3674a8, 148 bytes), `getTouchIDInitiatedInRegion` (0x36753c, 150) and `getTouchIDInRegion` (0x3675d4, 150) are in
`src/game/input/TouchScreenBase.cpp`, unit `tu-touch-screen-base`. The whole unit is EXACT.

- Attempt 7: `isInside` as a member of the `extern template` Point2D<short>. Same bytes as before, because it is still inlined early.
- Attempt 8: `rect::isPointInside` as `UpperLeftCorner <= pos && LowerRightCorner >= pos`, with vector2d operators that compare both
  coordinates. Exact for all three functions.

Cause: each operator call returns an `&&` result of its own. When the profile is made, the test of the second pair stands behind a join
that has the full frequency of the loop body. Jump threading removes the join later, but the blocks behind it keep 50 and 25 percent
instead of 25 and 12.5. The region pointer gets a higher weight and the first high register (priorities 818, 692, 622).

Retail places the three functions before `_GLOBAL__I_`, so a helper that is inlined late was never possible. Everything below is history.

Targets (Miami retail Thumb):
- `_ZNK15TouchScreenBase15isRegionPressedERKN6glitch4core4rectIfEE` 0x3674a9, 148 bytes
- `_ZNK15TouchScreenBase27getTouchIDInitiatedInRegionERKN6glitch4core4rectIfEE` 0x36753d, 148 bytes
- `_ZNK15TouchScreenBase18getTouchIDInRegionERKN6glitch4core4rectIfEE` 0x3675d5, 148 bytes

Source: `TouchScreenBaseRegions.cpp` (adapted from WCH TouchScreenBase.cpp:240).
Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. External PLT bindings: `__aeabi_i2f` 0x27ed90,
`__aeabi_fcmpge` 0x27e97c, `__aeabi_fcmple` 0x27edcc (same entries as
animobject-isover). Reproduce by restoring the unit config and running the
pool harness `tryunit.py`.

## Result

All three functions compile to the correct size and instruction sequence.
The only difference is a permutation of the three hi-register homes:

| Value | Retail | Candidate |
| --- | --- | --- |
| region pointer (r1) | r8 | r9 |
| slotCount (+468) | r9 | sl |
| hoisted region.UpperLeftCorner.X | sl | r8 |

First differing byte: +0x10 (`mov r8, r1` vs `mov r9, r1`).

## Attempts (identical unmatched bytes in all)

1. WCH form: static inline containsTouchPoint with explicit float compares.
2. glitch-style `rect::isPointInside(vector2d<float>)`.
3. Flags without `-mtune=xscale`/`-fno-strict-aliasing`, and without mtune only.
4. Local `count = slotCount`; inline float compares with `long i`; slot pointer iteration; while loop.
5. `insideXY(rect, float, float)` helper; result flag with break.
6. continue-chain form (changes layout, worse).

## Next hypothesis

The allocation order suggests the region pointer pseudo is created before
the slotCount and left pseudos in the original. Try a form where the rect
reference is copied into a local pointer/struct before the slotCount read,
or where the rect test is a member of TouchScreenBase taking (rect, Point2D).

## Diagnosis r19-diag2 (saved form recompiled unchanged; no new form compiled)

Measured allocation priorities for `isRegionPressed` (cost / conflicts): left X 755 (8312/11), slotCount 674
(8088/12), region 619 (8048/13). Retail's registers need region first, then left X, then slotCount.
The comparison blocks run at 9550, 4775, 2387 and 1194, because the small helper is inlined before the profile is
made and each test counts as 50%. A helper too large for early inlining rates each early `return false` at 61%
instead (checked with an unrelated snippet), which makes the later comparisons rarer and lowers region further.
Creating the region pointer earlier, as suggested above, does not address these priorities.
What raises region above left X in retail is not known. There is no proposal.

## Round 21 (r21-d3): cause of the remaining difference

No changed form was compiled. The attempt count stays at 6.

Only the high registers differ. Thumb hands them out in the order r8, sl, r9, fp, so retail ranks `region` before the left bound before the slot count. The saved form has 619, 755 and 674. `region` needs a higher weight on the later compares. An early `return false` in a helper leaves 61 percent for continuing, which would be enough, but a helper this small is inlined early and the probabilities fall back to 50 percent. No complete form is known.

Free recheck 2026-12-25 (not counted): `TouchScreenBaseRegions.cpp` in today's `TouchScreenBase.cpp` (0x3675d4): 150/150, 8 differing bytes.

Free recheck 2026-12-25 (not counted): `TouchScreenBaseRegions.cpp` in today's `TouchScreenBase.cpp` (0x36753c): 150/150, 8 differing bytes.

Free recheck 2026-12-25 (not counted): `TouchScreenBaseRegions.cpp` in today's `TouchScreenBase.cpp` (0x3674a8): 148/148, 8 differing bytes.
