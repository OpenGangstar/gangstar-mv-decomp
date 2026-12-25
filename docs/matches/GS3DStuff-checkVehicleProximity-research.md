# GS3DStuff::checkVehicleProximity (0x29033c, 892 bytes): research history

## Update 2026-12-25: matched (round 34, r34-w8; 2 attempts in this visit, 22 in total)

The exact source is in `src/game/rendering/GS3DStuff.cpp`. It is attempt 19 with one change; the patch that held attempt 19 is removed.

| Attempt | Change | Bytes | Different |
|---|---|---|---|
| 21 | attempt 19 with one accessor for each flag in place of `isFree()` | 860 | 224 |
| 22 | attempt 19, the helper passes `Player::s_player->character()` to `canBeEntered` | 892 | 0 |

"Different" is the object comparison. All 146 other checks of the unit kept their result, and the linked bytes of the whole unit are exact.

### Causes

- **Slots of the previous nearest offset.** Loop header copying hands out freed SSA names in turn, so the slots depend on how many names were freed
  before. The implicit conversion from `Player*` to `Character*` in the helper adds a null test and a PHI, which leave no code there because the
  pointer was already used, but free one name too many. The unit's `character()` accessor has no null test. X then gets name 267 and Y gets 22, which is
  retail's order. The first `canBeEntered` call keeps the plain conversion: retail has its null test there (offset 0x23a).
- **Attempt 21** had the right slots too, but the flag tests become `cmp #0` without the `eors`. Retail has the `eors`, so both flags are tested in one
  const member that returns `!a && !b`.
- **Order of the two zeros in front of the loop (0x74).** After the merge with the declarations of `load`, attempt 19 also had the zeros of `i` and
  `nearest` exchanged (15 differing bytes, not 10). Their PHI order changes when declarations in front of the function or locals inside it change.
  Attempt 22 has retail's order. If a later change of the unit breaks these bytes, look here first.

### What is inferred

The helper `refreshNearCar` and its `always_inline` are inferred, and so are the names `isFree`, `enterDistance` and `inCover`.

### Views

`Vehicle` and `Character` now derive from `LevelObject`. The separate `Positioned` class is gone, also from `load`.

# Earlier notes

## checkVehicleProximity, retail 892 B, 6 attempts (limit reached)
| Attempt | Size | non_reloc_diff | Form |
| --- | --- | --- | --- |
| 4 | 868 | not recorded | one combined condition |
| 5 | 888 | 676 | inline `isWithinRange(offset, range)`, door and speed tests in a nested `if` |
| 6 | 884 | 652 | the form of West Coast Hustle's matched function: one condition, a `vehicle` local, the end in an inline helper; kept |

Attempt 5 does not change with `-finline-limit` 72 to 90; attempt 6 was measured
at 80. Counting instruction mnemonics that
a diff marks, attempt 6 leaves 130 and attempt 5 left 204.

Attempt 6 settles the end of the function: from the test of `nearest` after the
loop, blocks and instructions follow retail, apart from the registers and stack
slots that the loop decides. The loop header is at the retail place too. Left in
the loop:
- retail compares with `__aeabi_fcmpgt(range, |delta|)`. Attempt 6 gives
  `__aeabi_fcmplt(|delta|, range)`; attempt 5 had the retail order, with the range
  passed to the inline `isWithinRange`. That helper together with the single
  condition has not been compiled;
- the second `isDoorClear` call follows the first directly in retail and in
  attempt 5, but is out of line in attempt 6;
- retail has two blocks that restore the previous nearest offset: one for a failed
  range or distance test (0x288), one that also reloads the vector after a failed
  call (0x20c). Attempt 6 has one with two entries;
- the player position's address is in a stack slot in retail, in sl in attempt 6.

Attempts missing from the tables have no recorded size.

Free recheck 2026-12-25 (not counted), `GS3DStuff::checkVehicleProximity` (0x29033c): `GS3DStuffProximityDespawn.cpp` in today's `tu-gs3dstuff`: 884/892, 651 differing bytes.

## checkVehicleProximity, round 29 (2026-12-25): one form, 7 attempts in total, parked

A small file with the unit's `vector3d` (its copy constructor matters, it makes the returned vectors escape) gives the known
884 bytes for attempt 6.

Attempt 7 (kept): `isWithinRange(offset, range)` together with the single condition, and `CHudManager::s_hudManager` declared
`static CHudManager* const`. 872 bytes; the lines that a diff marks fall from 230 to 121. Now right: the order of all three
comparisons, the second `isDoorClear` directly after the first, everything after the loop.

Left: the block that restores the previous nearest offset. Retail has it once out of line for the failed range and distance
tests (0x288, after the shared return) and a copy of it, with a copy of the loop end, for the failed door and speed tests (0x20c). We have
one block with both entries. In the block order pass this means: in retail the restoring block starts a trace only in the second round, so
each edge into it from the three range tests and from the distance test has less than 40 percent, or a frequency below half of the
function entry. Ours have 50 percent, because every `&&` with calls becomes a joined value. The register swaps in the loop
(r7/r8, fp/r9) and the 20 missing bytes come from the missing copy. Next: a form in which these four tests are predicted true with
more than 60 percent.

## checkVehicleProximity, round 30 (2026-12-25, r30-w4): one form, 8 attempts in total, parked

Attempt 8: attempt 7 with two nested conditions, range and distance outside, door and speed inside. 896 bytes, 189 marked lines against 131
of attempt 7. The outer test is now followed by a block with calls, so it is predicted true with less than 50 percent. The loop is
rotated and the inner part moves out of line. The kept form stays attempt 7 (872 bytes).

The tests need a prediction above 60 percent for the true edge. Every natural form tried gives 50 percent (joined value) or
less (the call estimate).

## checkVehicleProximity, round 32 (2026-12-25, r32-w5): six forms, 14 attempts in total, parked

All forms were compiled in a small file with the unit's `vector3d` and the flags of `tu-gs3dstuff`. Attempt 7 gives its known 872 bytes there (597 different).

| Attempt | Loop condition | Size | Differing bytes | Marked lines |
| --- | --- | ---: | ---: | ---: |
| 9 | range and distance tests in a `static` helper with five returns | 876 | 659 | 287 |
| 10 | attempt 9 with a second, invented caller (scratch only) | 876 | 659 | - |
| 11 | one condition, every float test through an inline function that returns int, compared `> 0` | 880 | 540 | 229 |
| 12 (kept) | four `continue` tests: range, distance, doors, speed | 892 | 518 | 210 |
| 13 | `continue` for range and distance, doors and speed in one `if`, `size() > i` | 876 | 549 | 210 |
| 14 | attempt 13 with `const int nearer = ...; if (!(nearer > 0)) continue;`, `nearest` declared first | 896 | 672 | 228 |

- **The two restoring blocks (0x20c and 0x288) are explained.** With one joined condition all failing tests meet in one block, which has its own PHI for memory because only some
  paths go through a call. The later passes keep that block, so the previous offset is restored once. With `continue` for the range and distance tests these paths go straight to the end of the loop, and the
  failed door and speed tests keep a block of their own that also reads the vector again. Attempt 13 has exactly these two blocks in the optimized tree.
- The earlier theory of a prediction above 60 percent is wrong. The float comparisons are library calls, and their branch probabilities are 50 percent in RTL, whatever the
  tree says (attempt 11 has 73 percent in the tree and 50 in the block reordering dump).
- In attempts 12 and 13 the two blocks are merged again after register allocation, because their copies use the same scratch registers. In retail they use different ones.
  Retail keeps the Z offset in fp, the vector offset `i * 4` in r9 and the vehicle on the stack. Attempt 12 has Z in fp, the vehicle in r9 and `i * 4` on the stack. Attempt 13 has `i * 4` in fp, the vehicle in r9 and Z on the stack.
- In attempt 12 the second `isDoorClear` call is out of line. In attempt 14 the loop is rotated.
- All forms have `cmp i, size` where retail has `cmp size, i`; writing the source the other way round does not change it.
- A static helper with one or two callers is inlined before the profile pass (attempts 9 and 10).

Next: the block structure of attempt 13 with a lower weight for `vehicle` (its use in the first `isDoorClear` call has frequency 2616, the blocks after it 660 to 990). The vehicle then goes to the stack as in retail.

## checkVehicleProximity, round 33 (2026-12-25, r33-w7): six forms, 20 attempts in total, parked

The kept form is attempt 19 in `GS3DStuffCheckVehicleProximity.patch` (a patch for `src/game/rendering/GS3DStuff.cpp`, with all declarations): 892 of 892 bytes,
**10 differing bytes**. The version in `GS3DStuffProximityDespawn.cpp` is obsolete. The patch leaves every other selected function of the unit unchanged.
Called functions compared with retail: 29 of 29, no difference.

| Attempt | Form | Size | Differing bytes |
| --- | --- | ---: | ---: |
| 15 | attempt 13, but `if (!nearest \|\| closer) { if (doors && speed) ... }` nested instead of `continue` | 892 | 29 |
| 16 | the end of the function in place: `car = stealVehicle; if (!car) car = moveTarget; if (car && ...) nearCar(); else notNearCar();` | 888 | 242 |
| 17 | and one joined condition `nearest && canBeEntered && isFree && !isNearShop()` | 892 | 14 |
| 18 | the end in a `static inline` helper; GCC inlines it only at the "called once" stage, so its arms stand in another order | 892 | 101 |
| 19 (kept) | the same helper with `always_inline` | 892 | 10 |
| 20 | attempt 19 with three `continue` tests, one for each axis, instead of one joined range test | 904 | 663 |

**What is left** is one swap: the previous nearest offset has X at sp+16 and Y at sp+20 in retail, and the other way round in ours (0x6c, 0x6e, 0x148, 0x152,
0x206, 0x208, 0x210, 0x218, 0x288, 0x28c). Slots are given in the order of the SSA versions of the loop PHIs. Loop header copying makes these PHIs from
the list of freed names, last freed first. Attempt 19 gives X 261 and Y 269; retail needs X above Y.

How the list comes about (read from the dumps with virtual operands):
- VRP frees the names of its assertions in block order: `s_player` in block 2 (235), in block 3 (269), before the loop (259), then `i` (261).
- Dead code removal then frees 17 names of joined conditions, two for each condition whose jump was threaded.
- Header copying takes 17 names before it reaches X, then takes one for `i` and one for Y. X therefore gets 261, `i` 259 and Y 269.
- With one or two names fewer in between, X gets 259 or 269 and Y gets 235 or the name below it, which is the retail order. A joined condition without calls between its
  tests that is left out does exactly this: attempt 20 has X 274 and Y 240.
- But attempt 20 also loses the high frequency that the joined range test leaves on the distance test (3868, now 967), and the loop registers change.

What the attempts prove about the source: the range test is one joined value, the `nearest || closer` test is a nested `if`, and both tests at the end are single conditions.
The order of `cmp size, i` also depends on freed names and is right in attempts 18 to 20.

Next: a form that keeps the joined range test and has one joined condition or one assertion fewer elsewhere, for example in the first cover test. Do not change the loop.

## Base of the saved patch (2026-12-25)

`GS3DStuffCheckVehicleProximity.patch` applies to `src/game/rendering/GS3DStuff.cpp` of commit 8cbb2cdf. It no longer applies after the match of
`GS3DStuff::load`: that change adds `value80` to `LevelObject`, declares slot 36 of `PlayerPrimary` and uses `Positioned` in `load`, while the patch
replaces `Positioned` by `LevelObject` and needs its size of 40 bytes. Merge the two views first; that is a declaration change.
