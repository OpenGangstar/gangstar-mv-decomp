# GS3DStuff::update (0x293cbc, 2860 B): research record

Update 2026-12-25: matched in `src/game/rendering/GS3DStuff.cpp` (round 30, attempt 14 in total, the second of this round).

The last difference was the operand order in the test of the second npc loop. The change that fixes it is in another loop, the one
over `PhysicAttributes::s_destructibleInfos` near the end: its bound is the element count of the array,
`sizeof(s_destructibleInfos) / sizeof(DestructibleInfo)`, not the literal 5. That bound is unsigned, so the test converts `i`, and the
conversion has an SSA name of its own (408). `ivcanon` replaces the exit test with a countdown, which leaves the conversion without a
use. `ivopts` handles this loop first and frees the name, and the second npc loop then takes it for its counter copy, where it had 877
before. 408 is below 586, the name of the size, so `dom2` keeps `i < size` and the compare is `cmp i, size` as in retail. The loop over
the array itself compiles to the same bytes with either bound.

Attempt 13 (not kept): `extern template` declarations of the three `push_back` instances, so that they are inlined late. 2856 bytes,
822 different. The fill loops get higher frequencies as predicted, but the `isCharacter` blocks move and the npc counter still gets 878.

The merge into today's source needed these declarations: `s_npcs` holds `NPC*` (the retail GOT names `vector<NPC*>`), `s_hudManager` is a
`const` pointer, `checkPickableProximity` is a non-static member, and the loops clear their vectors with `eraseTail`, a second form of
`erase` for ranges that end at `_M_finish`. A first merge with a static `checkPickableProximity` lacked the `this` argument in the call.
The function stands at the end of the file, after the statics it uses, not between `updateVisibility` and `draw`.

# Earlier notes (the patch and the source file they name were removed)

Source and class views: `GS3DStuffUpdate.patch` against `src/game/rendering/GS3DStuff.cpp`, the form of attempt 11.
Measured inside `tu-gs3dstuff`, never linked. 12 attempts used. Best result: 2860 of 2860 bytes, 4 bytes different, in
two comparisons (see "Round 29"). The sections before that one describe attempt 6 (`GS3DStuffUpdate.cpp`, removed).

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

## Round 29 (2026-12-25, 6 attempts, total 12): parked

| Attempt | Size | Instructions that differ | Change to the form before it |
|---|---|---|---|
| 7 | 2860 | 41 | `std::min(gPhonePerf.value24, s_dt) / 1000.0f`; metatype terms in the order 5, 74, 242 |
| 8 | 2860 | 35 | `s_dt` read into a local before `gNumPhysicIteration = 0` (worse place of the store) |
| 9 | 2860 | 25 | attempt 7 with a local `elapsed = s_dt` and `if (elapsed > gPhonePerf.value24) elapsed = gPhonePerf.value24;` |
| 10 | 2860 | 21 | attempt 9 with the STLport growth function (`fillLength`, `atEnd`, `__copy_trivial`, allocator object) |
| 11 | 2860 | 4 | attempt 10 with `static CHudManager* const s_hudManager` and an inline `__fill_n`; kept |
| 12 | 2860 | 4 | attempt 11 with the loop directly on `fillLength` and `_M_set`; same differences |

The other selected functions of the unit keep their bytes in attempt 11.

Confirmed causes, all from the dumps:

- Metatype test: GCC emits the first two terms in reverse order.
- Step length: the clamp of a local becomes a `MIN_EXPR`, which gives retail's loads, registers and spill slots.
- `hud` in r6: with the `const` pointer the load has a REG_EQUIV note, which lowers the memory cost of the pseudo. It then ranks below the
  addresses of `s_bribeTimer` and `s_player`, as in retail. `Mission::update` and MissionConditionProtectCar.cpp also point to a `const` declaration.
- Loop comparisons: `dom2` puts the operand with the lower SSA version first. The unsigned copies of the eight counters are
  made in `ivopts` from the list of freed names, last freed first. With the library growth function inlined three times,
  seven of the eight names have the right order.

Left: the second npc loop, at 0x3f0 and 0x44c. Retail has `cmp i, size`, ours `cmp size, i`. Its counter gets the name 877,
and retail needs one below 584 (the name of the size). The names taken before it, 742, 878, 727 and 877, are the
memory-version PHIs of the npc and player fill loops, freed by `cunroll`. The names 249, 590, 417, 580 and 617 are low and stand
further down the list.

Next: a form of the growth function, or of its callers, that frees another number of names in `cunroll`, for example one in
which `ch` copies the header of the npc fill loop as it does for the vehicle loop. A form can be judged from the `ivopts` dump alone.

`GS3DStuffUpdate.patch` applies to the unit as it was at commit b06785af; the classes changed after that.
