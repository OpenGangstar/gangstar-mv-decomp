# GS3DStuff::update (0x293cbc, 2860 B), nonmatching

Source and class views: `GS3DStuffUpdate.cpp`, the form of attempt 6. Measured
inside `tu-gs3dstuff`, never linked. 6 of 6 attempts used.

| Attempt | Flags | Size | non_reloc_diff | Change |
|---|---|---|---|---|
| 1 | `-finline-limit=100` | 3164 | 2262 | first full reconstruction |
| 1 | `-finline-limit=76` to `90` | 2808 | 1863 | same source |
| 2 | `-finline-limit=80` | 2852 | 1203 | loop counters are `int`, compared as unsigned; `s_player` flags read through `Player` |
| 3 | `-finline-limit=80` | 2872 | 1201 | step length as `?:`; the `s_player` scene-node test as nested `if`s |
| 4 | `-finline-limit=80` | 2844 | 708 | `&&` again, with `hasFlag(0x10000)`; step length with `std::min` |
| 5 | `-finline-limit=80` | 2844 | 711 | step length converted to float in each arm; driving test as nested `if`s |
| 6 | `-finline-limit=80` | 2860 | 44 | driving test through `hasFlag(0x400)`; the arms of the step length swapped |

The unit configuration has no `-finline-limit`. The function was not measured
without one. The committed unit links with all 130 functions exact at 100; 80
was only used for object measurements. In all of attempts 2 to 6 no selected
function of the unit differed. In attempt 1 `GS3DStuff::TestSegment` did, by 6
bytes.

The form of attempt 6 was measured again, unchanged, with the static
initializer and `.bss` layout of round 8, with and without `-fsigned-char`:
still 2860 B and 44 different bytes. `s_npcs` was declared with `Character*`
elements to agree with the unit.

## Settled

- Size, frame, block order and tail duplication agree. Every remaining
  difference is a register, a stack slot, the order of a few loads or the
  operand order of a comparison.
- `hasFlag(mask)` as `(flags & mask) == mask` matters even where the code ends
  up as a single bit test. The comparison with a constant is predicted false,
  which places the scene-node block inline (attempt 4), and puts the
  `getVehicle` block after the `update` block, whose tail then gets its own
  copy of the flag test (attempt 6).

## What is left

1. **Loop comparisons**, at 0x354, 0x392, 0x4b4, 0x516 and 0x588. Retail has
   `cmp size, i; bhi`, ours `cmp i, size; blo`. The npc, player and vehicle
   update loops (0x21e to 0x2ba) and the second npc loop agree. The source
   order does not decide this. In the dumps of attempt 4, all eight tests keep
   the order `i < size` until the second dominator pass (`dom2`). It gives the
   counters new SSA names and then swaps the operands where the name of the
   counter has the higher version. The versions come from the list of freed
   names, so they depend on how much was simplified earlier in the function.
2. **Two registers**: `hud` is in r6 and the address of `s_bribeTimer`, and
   later of `s_player`, in r4. Ours has them the other way round.
3. **The step length** (0x2d4 to 0x2de). Retail reads `s_dt` before
   `gPhonePerf.value24`, ours after it. The two arms with their own conversion
   (attempt 5) read `s_dt` first, but choose the other arm for the fallthrough;
   swapping the arms (attempt 6) fixes the branch and loses the order. The
   spill slots sp + 0 and sp + 4 are exchanged as well.
4. **The metatype test** (0x836). Retail compares with 74 first and then 5,
   ours with 5 first. GCC folds the first two terms into
   `type == 5 | type == 74`. Not tried: a `switch`, or another order of terms.

Items 3 and 4 change the number of SSA names, so they may move item 1 too.

## Names

`gPayFine` is the byte that guards `subCash`, `gUseBatching` the one that
guards `updateStreaming`. `isFirstFrame` is the function's own static at
0x677284.

Free recheck 2026-12-25 (not counted), `GS3DStuff::update` (0x293cbc): `GS3DStuffUpdate.cpp` in today's `tu-gs3dstuff`: 2860/2860, 44 differing bytes.
