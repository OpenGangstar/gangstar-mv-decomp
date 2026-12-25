# GS3DStuff::checkForDespawn (0x291dec) and checkVehicleProximity (0x29033c), nonmatching

Sources: `GS3DStuffProximityDespawn.cpp` (checkForDespawn) and `GS3DStuffCheckVehicleProximity.patch`, with the class view in
`GS3DStuffOpenBodiesView.cpp`. Measured inside `tu-gs3dstuff`.

## checkForDespawn, retail 956 B, 6 attempts (limit reached)
The kept form is attempt 5: 956 B, 55 differing non-relocation bytes, 423 of
423 instructions. Size, frame and block order agree. Two register pairs are
swapped:
- `LevelObject::s_type` / `Player::s_player` GOT offsets: retail r6 / r7, ours r7 / r6;
- first test: retail has the flags in r3 and the 0x810 mask in r2, ours the reverse.

From the dumps of attempt 5:
- the GOT offsets have costs 11152 (`s_player`) and 11024 (`s_type`); the
  distance block (frequency 687) must become colder than the type-test block (529);
- the flags pseudo wins over the mask only when the second flag test runs with
  a probability below 0.667 (now 0.863).

The kept form was measured again, unchanged, with the static initializer and
`.bss` layout of round 8, with and without `-fsigned-char`: still 956 B and 55
different bytes.

| Attempt | Size | non_reloc_diff | Form |
| --- | --- | --- | --- |
| 2 | 952 | 705 | `hasFlag(0x1000)` in the last condition |
| 3 | 930 | 598 | flag tests changed |
| 4 | 952 | 704 | `hasFlag(0x80) \|\| (flags & 0x810)` |
| 5 | 956 | 55 | `const bool marked` for the first test; kept |
| 6 | 952 | 720 | plain 0x80 test, pure `isCop`, explosion test nested: ifcombine merges the flag tests into 0x890 and the layout is lost |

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

Free recheck 2026-12-25 (not counted), `GS3DStuff::checkForDespawn` (0x291dec): `GS3DStuffProximityDespawn.cpp` in today's `tu-gs3dstuff`: 956/956, 55 differing bytes.

Free recheck 2026-12-25 (not counted), `GS3DStuff::checkVehicleProximity` (0x29033c): `GS3DStuffProximityDespawn.cpp` in today's `tu-gs3dstuff`: 884/892, 651 differing bytes.

## checkForDespawn, round 29 (2026-12-25): three forms, 9 attempts in total, parked

A small file with only the classes that the function needs gives the same bytes as the unit, so forms can be tested without it.
The kept form is still attempt 5. New facts:

- `m_mayhemDisabled` (+0x1c) is a pointer; GS3DStuff::forceDespawn(int) proves it. Attempt 7 is attempt 5 with the pointer type:
  the same bytes, because the joined value of the two driver tests keeps its 39 percent.
- Attempt 8: `(m_flags & 0x80) || hasAnyFlag(0x810)` and the explosion test nested in the isVehicle branch. 952 bytes.
  **All registers of both pairs are retail's**, but the second flag test and the last distance block move out of line.
- Attempt 9: attempt 5 with only the nested explosion test. 964 bytes, the isVehicle block moves in front of the driver tests.

So the explosion test has to stay in the joined condition, and the first flag test needs a probability between 0.333 (registers) and
0.5 (block order; 0.5 puts the second flag test out of line). Attempt 5 gives 0.137, attempt 4 gives 0.28. The distance block must fall from
687 to below 529: one more early return with 39 percent among the driver tests would do it (462).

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

## checkForDespawn, round 30 (2026-12-25, r30-w4): five forms, 14 attempts in total, parked

All forms were compiled in a small file with the unit's `vector3d`; attempt 5 gives the known 956 bytes with 55 different there.
In all four the two driver tests stand in an inline helper that starts with `if (!driver) return false;`:

```cpp
static inline bool isDriverNeeded(const Character* driver)
{
    if (!driver)
        return false;
    if (driver->m_mayhemDisabled && !driver->hasFlag(0x800))
        return true;
    return driver->hasMovementFlag(0x10000) && driver->m_sceneNode && (driver->m_sceneNode->flags11c & 1);
}
```

This is the missing early return: the GOT offsets of `LevelObject::s_type` and `Player::s_player` get retail's r6 and r7 in attempts 10 and 13.

| Attempt | First flag test | Size | Differing bytes | Result |
| --- | --- | --- | --- | --- |
| 10 | inline helper: `if (hasFlag(0x80)) return true; return (m_flags & 0x810) != 0;` | 956 | 444 | only two things left: flags and mask are swapped (r2/r3), and the block that returns the object stands 76 bytes too early, directly after the guard |
| 11 | as 10 with `m_flags & 0x80` | 952 | 683 | flags and mask right, the second flag test moves out of line (first test 50 percent) |
| 12 | `hasFlag(0x80) \|\| isTemporary()` with two `hasFlag` tests | 918 | 572 | the two tests are not merged into 0x810 |
| 13 | `const bool marked` as in attempt 5 | 956 | 671 | the block for type 8 moves in front of the vehicle block |

What is needed for the first test: the jump to the body with 33 to 50 percent, and the second test must go to the body with more than 50
percent. Attempt 10 has 28 percent (opcode estimate) and 15 percent. The opcode estimate (28) together with a call in the block of the second
test (71) would give 48.8, but every small helper is inlined before the estimates are made, so the call is not there. No form for
this is known.

Attempt 14: the test `hasFlag(0x80) || hasAnyFlag(0x810)` in place, where `hasAnyFlag` is an inline member template with an
`extern template` declaration, so that it is still a call when the branches are estimated. 952 bytes, 705 differing. The first test
has 28 percent and the second one 50: GCC finds that the member has no side effects, and such a call does not count
for the call estimate.

## checkVehicleProximity, round 30 (2026-12-25, r30-w4): one form, 8 attempts in total, parked

Attempt 8: attempt 7 with two nested conditions, range and distance outside, door and speed inside. 896 bytes, 189 marked lines against 131
of attempt 7. The outer test is now followed by a block with calls, so it is predicted true with less than 50 percent. The loop is
rotated and the inner part moves out of line. The kept form stays attempt 7 (872 bytes).

The tests need a prediction above 60 percent for the true edge. Every natural form tried gives 50 percent (joined value) or
less (the call estimate).

## checkForDespawn, round 31 (2026-12-25, r31-w3): two forms, 16 attempts in total, parked

Both in a small file (attempt 5 gives the known 956 bytes with 55 different there) and with `isDriverNeeded` from round 30.

| Attempt | First flag test | Size | Differing bytes | Result |
| --- | --- | --- | --- | --- |
| 15 | `const bool temporary = (m_flags & 0x810) != 0; const bool marked = hasFlag(0x80);`, then `temporary \|\| marked` | 950 | 613 | the 0x810 test comes first; GCC keeps two branches (29.0 and 37.8 percent) |
| 16 | the same with `temporary \| marked` | 956 | 444 | one branch in the trees (39 percent), split at expand; same result as attempt 10 |

Attempt 15 shows how the estimates combine: the first test gets the call estimate, because the body starts with the call of `isCop`; the last test gets
the early return estimate (61), because its false edge goes to the return. For the first test only 28 and 61 percent together (37.8) or
39 percent alone lie in the window of 33.3 to 47.6 percent (block reordering needs a difference of a tenth). Both would need
the first test's own edge to go to a return block, although retail runs the second test there. The second test also has to stay above 50 percent.
That makes at least 67 percent for both together, and the joined forms give 39. Not worth another flag spelling without a new idea for this.

The registers of the GOT offsets are right in both forms, which confirms `isDriverNeeded`.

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

## checkForDespawn, round 32 (2026-12-25, r32-w5): one form, 17 attempts in total, parked

Attempt 17, in a small file (attempt 5 gives its known 956 bytes with 55 different there), with `isDriverNeeded` from round 30:
`hasFlag(0x80) || (!s_keepTemporary && isTemporary(object) > 0)`. `s_keepTemporary` is a static flag that is never written, so GCC removes the test, but only
after the branch estimates. `isTemporary` returns int. 912 bytes, 662 differing; not kept.

- The flag does what it should: the first test keeps 28 percent and the block of the second one falls from 7200 to 3600.
- The comparison with zero is folded before the estimates here, so the second test has 50 percent instead of the 63 that the comparison would give together with the call and return estimates.
- The body of the function falls to 1800, `player` takes r6, and the offset of `s_type` goes to r8. So a lower frequency for the second test alone is not
  the answer: the body must stay as warm as in attempt 10.

After jump threading the second test of a joined value has (joined - first) / (1 - first). With 28 percent for the first test and 39 for the joined value
that is the 15 percent of attempt 10. A second test above 50 percent needs a joined value above 64.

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

## checkForDespawn, round 33 (2026-12-25, r33-w7): six forms, 23 attempts in total, parked

The kept form is attempt 23 in `GS3DStuffProximityDespawn.cpp`: 956 of 956 bytes, **50 differing bytes** in the small file. The flags and the 0x810 mask now have retail's r3 and r2.
Called functions compared with retail (attempt 5, the same calls): 41 of 41. All forms were compiled in the small file.

| Attempt | First flag test | Driver tests | Size | Differing bytes | Result |
| --- | --- | --- | ---: | ---: | --- |
| 18 | `bool marked = (m_flags & 0x80) != 0; if (!marked && (m_flags & 0x810)) marked = true; if (marked)` | `isDriverNeeded` | 956 | 601 | **both register pairs are retail's**; the block that returns the object stands directly after the flag tests |
| 19 | as 18, second test `getFlags(0x810) > 0` | `isDriverNeeded` | 952 | 683 | the body has frequency 3898, below the second test (5000), so the second test moves out of line |
| 20 | as 19, with the second test in a nested `if` | `isDriverNeeded` | 952 | 700 | flag tests right; the return block comes too late |
| 21 | as 20, `int marked`, `if (marked > 0)` | `isDriverNeeded` | 956 | 666 | return block right; the block for type 8 comes too early |
| 22 | as 19, `int marked`, `if (marked > 0)` | `isDriverNeeded` | 956 | 666 | the same bytes as 21, but the body keeps 6334 |
| 23 (kept) | as 22 | in place, as in attempt 5 | 956 | 50 | block order right; only the GOT offsets of `s_type` and `s_player` are swapped (r6/r7) |

New facts from the dumps:
- A `marked` variable that also feeds the join (`marked` stays, or becomes 1) is used twice. GCC therefore does not fold it into the first jump, and `ifcombine` cannot merge the two
  masks into 0x890. The first test then has 50 percent, which gives the flags r3. The estimates 28 and 29 percent are gone.
- The second test must have more than 50 percent, otherwise block reordering starts the next trace with the return block. `> 0` on an int gives 73.
- The body needs a frequency of at least 5794 (its edge to the vehicle test must reach 5000), otherwise the block for type 8 gets a higher priority. `marked > 0` gives 6334.
- What is left: the block that computes the distance must be colder than the test for type 18 (503 now, attempt 23 has 655), but it must also be reached before the block for type 8.
  Block reordering does that when the distance block has at least 500, or when the edge into it is stronger than the edge into the `isInAVehicle` block (434 now).
  `isDriverNeeded` makes it 237 with an edge of 376: the registers are right and the order is wrong.
- With a body of about 8050 (first test 50 percent, second 61, no joined value) and one more early return among the driver tests, both conditions hold (about 560 against 640). That needs a first block of the body
  without a call that counts for the estimate. No form for this is known.

## Base of the saved patch (2026-12-25)

`GS3DStuffCheckVehicleProximity.patch` applies to `src/game/rendering/GS3DStuff.cpp` of commit 8cbb2cdf. It no longer applies after the match of
`GS3DStuff::load`: that change adds `value80` to `LevelObject`, declares slot 36 of `PlayerPrimary` and uses `Positioned` in `load`, while the patch
replaces `Positioned` by `LevelObject` and needs its size of 40 bytes. Merge the two views first; that is a declaration change.
