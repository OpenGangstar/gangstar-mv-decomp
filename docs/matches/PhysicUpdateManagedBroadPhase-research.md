# PhysicAttributes::UpdateManagedBroadPhase (`_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv`, 0x2aa034, 2788 B)

## Update 2026-12-26: matched (r49-w2, attempt 63)

The function is exact in the linked `tu-physic-attributes` unit, and all 96 selected symbols of the unit are exact. Six attempts were used in this visit, 63 in total. All start from
attempt 57. It was an uncredited open extra before; it is now a selection.

| Attempt | Form | Bytes | Marked lines |
|---|---|---|---|
| 58 | as 57; the first condition is `!pair.flagB && (!isWaterSegment(segment) \|\| !segment)`; a second trace in front of `distance >= 0` | 2788 | 26 |
| 59 | as 58; the margin from `PairMargin<int>::of` with an early return; `carBox` declared first and then assigned | 2788 | 15 |
| 60 | as 59; both boxes declared at the start of the arm | 2784 | 115 |
| 61 | as 59; the vehicle test of the car roof loop split into `!vehicle \|\| !m_collision` and `!getBody() \|\| driver` | 2792 | 24 |
| 62 | as 59; the test split into `!vehicle` and the other three | 2788 | 7 |
| **63** | as 59; the test as one `if (vehicle && m_collision && getBody() && !driver) {...}` without `continue`; the roof test in the local `onRoof` instead of a helper | 2788 | 0 |

**First part of the pair loop.** The forms before 58 had two tests of `flagB`. One condition with the call result and a second test of the segment gives the block with the distance a frequency of 20 and
the test of `flagC` 154. Both lie in the ranges that round 48 had calculated.

**Car roof part.** `box.MinEdge.X`, `box.MinEdge.Y` and `carBox.MaxEdge.Y` have the same spill cost, so the numbers of the allocnos decide which one is spilled. With `||` and `continue` GCC puts
the block that loads the boxes behind the four compares; with `&&` it stands in front of them. The frequencies are the same as in attempt 59, only the order of the blocks differs. Attempts 61 and 62
solved the tie through lower frequencies, and that moved the slot count to another register. The registers at 0x912 to 0x91c came out right with the same change. Attempt 63 changed two things at once; the
removal tests below show that the local `onRoof` is needed as well.

**The rest of the unit.** Without the two trace calls in the first condition the function is still exact, but `UpdateDynamicCollisions` changes: `cmp r5, r0; bcc` at +0x6a becomes
`cmp r0, r5; bhi`. The calls only added four declaration numbers (`DECL_UID`), the effect that `PhysicAttributes-UpdateDynamicCollisions-research.md` describes for `GetNextRandomPos`. The landed file has no
trace there. It declares STLport's `bool empty() const` in the list class view instead, which is not called. Every function of the unit is then unchanged. `capacity()` in the vector view does not work: it
changes `CollisionMesh::intersectLine` and `FillPointsFromZone`. If a later change of the file moves that compare again, look at the declaration numbers first.

**Inferred source.** Each statement was removed alone from the landed body, and the object was compared with retail:

| Inferred | Without it: bytes | Marked lines |
|---|---|---|
| `pairTrace` in the arm for the middle of the box | 2788 | 16 |
| `PairMargin<int>::of` instead of `?:` | 2796 | 8 |
| `\|\| !segment` in the first condition | 2788 | 163 |
| second flag `inWater` | 2776 | 154 |
| local `character` | 2788 | 88 |
| `!pair.flagB` in the ceiling branch | 2792 | 158 |
| local `onRoof` | 2804 | 198 |
| `carBox` declared, then assigned | 2788 | 41 |
| `int` index in the loop over the vehicles that sets the wheels | 2788 | 31 |
| `int` instead of `bool` for `intersecting` | 2796 | 60 |

They reproduce retail's bytes but are not evidence of the original source. The only one with an empty call is the first.

The text below is the history of the unmatched forms. The source and the patch that it names were removed after the match.

Inactive source for `_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv` (0x2aa034, 2788 bytes).
No credit. The body is complete. The saved form compiles to 2828 bytes: 1284 listing lines
against 1265, of which 907 lines of the normalised diff differ (attempt 3: 1099). The frame has
retail's size (292) and nearly every block of the pair loop has a retail counterpart with the
same instructions.

## Attempts (6 of 6, at the limit)

1. Whole body with a shared helper for the "rests on the ground" test: the helper stayed out
   of line, and calls on a Character member object were devirtualised.
2. The test written out at both places, Player with Character as its second base, the three
   corners as b2Vec2 values before the stores: call sets agree.
3. STLport iterator comparison with a by-value `const_iterator`: slightly smaller.
4. Polymorphic first base of Player (Character at +4), `signed char` type, separate identity
   stores, `j + 1` in a local, nested refilter tests, the erase path written first: 1103 lines.
5. The inverted car height test corrected, ground branch before ceiling branch before water
   branch (the stack slots of the temporaries give this order), `if (intersecting) continue`
   instead of a negated bool: 1045 lines.
6. **Kept:** as 5, with a null check before the destructor call in `list::erase`: 907 lines.
   The check is a probe, not a finding: retail has no such test (two extra instructions here).

One further run stopped at a missing memset declaration, and one at errors in the rebuilt
class views; neither produced an object.

## Findings

- The first margin test differs from ContactFilter::ShouldCollide: here `distance >= 0`, there
  `margin + distance >= 0`.
- One `isVehicle` result in the per-wheel loop is unused in retail, and one `getBody` result in
  the car roof part.
- A car height other than -999999 is stored in the slot; -999999 releases the roof flags and
  refilters the player's shapes. Forms 1 to 4 had this the wrong way round.
- The height loop keeps its test at the top because `j + 1` is computed once at the start of
  the body, which leaves the latch empty.
- **Block order of the pair loop.** Retail places the erase path in front of the loop test.
  GCC does that when the edge from `isIntersecting2D` is not predicted towards the body. The
  call heuristic gives the erase edge 29% in forms 3 to 5, because only that successor starts
  with a call. Form 6 makes it 50% and the erase path, the test and the stack slots of the GOT
  base (20) and the pair (24) fall into place. In retail the body probably starts with a call
  that is inlined only after the profile pass, or the erase path does not start with one.

## Open

- What gives retail the 50% edge without the extra null check.
- In the vehicle loops ours hoists the address of the GOT entry of `s_vehicles` and
  `s_batchSceneNode`; retail loads it as base plus offset each time. The car roof part differs
  mainly in registers for this reason.
- **`numContacts` is at anchor + 36 in retail and at anchor + 0 here.** GCC places a static in
  the .bss block when a function that uses it is expanded, and this function is expanded before
  `_GLOBAL__I_` and `LoadArrays` in the current source order. Retail expanded both of them
  first. Even a form with identical code cannot be selected until the order of the definitions
  in PhysicAttributes.cpp is changed; moving this function alone does not do it.

Free recheck 2026-12-25 (not counted): the former `PhysicUpdateManagedBroadPhase.cpp` in today's `tu-physic-attributes`: 2828/2788 bytes, 2263 differing bytes.

Round 29, 2026-12-25: not compiled (0 new attempts, 6 in total). The place of `numContacts` still depends on
the order of the definitions in the unit, and no form is predicted to explain the 907 lines. Parked.

Round 30, 2026-12-25: no attempt used (6 in total). The saved form was merged into today's source in a scratch
copy and rebuilt unchanged: 2828 bytes, 2263 differing. Retail has 50 % at the null check of the erase edge. Ours
gets the 29 % call prediction there, because the small `segmentOf` helper is inlined early and leaves a
block with a call as the first one after the test. The function is also blocked by the place of
`numContacts` in .bss (retail anchor + 36). No form follows from the dumps.

## Round 31 (r31-w1): the place of `numContacts`, no attempt used

A different order of the functions in the file does not settle this by itself.

- GCC gives a static its place in `.bss` when the first function that uses it is written out. In the present unit no function uses
  `numContacts`; only UpdateManagedBroadPhase and ContactListener::Persist do in retail. Until one of these two is matched the variable is
  only kept by its `used` attribute and stands behind the others, and the statics of FillPointsFromZone come 4 bytes too early.
- Retail's place needs this order of output: the static initializer and LoadArrays, then UpdateManagedBroadPhase or Persist, then
  FillPointsFromZone. This is the order of the addresses in retail.
- The order of output is the reversed postorder of the call graph. A small model of it, fed with `-fdump-ipa-cgraph`, gives the section order of our
  object exactly. Functions without calls keep their source order. Functions that call external functions are ordered by the time at which the
  external function first appeared, and the bodies are read from the last function in the file to the first. The last functions of the
  file therefore decide. In retail that is ContactListener::Add (0x2b2610), which calls many of the common external functions.

So the order should come right when ContactListener::Add and the other missing functions are in the unit. This is derived from the model
and was not compiled. FillPointsFromZone cannot be matched before UpdateManagedBroadPhase or Persist.

## Round 32 (r32-w12): five attempts, 7 to 11

The patch applies to `src/game/world/PhysicAttributes.cpp` at commit f1803f1a. It also contains
ContactListener::Add and the class views for ContactFilter::ShouldCollide, because the function was tested
in the unit with them. The older form had the members of Character 392 bytes too high, since LevelObject
has grown in the unit; this is corrected. "Lines" are the lines of the aligned diff.

| Attempt | Change | Bytes | Differing | Lines |
|---|---|---|---|---|
| 6, rebuilt | saved form, offsets corrected | 2828 | 2263 | 854 |
| 7 | `erase(it++)`, no null check in `list::erase` | 2828 | 2297 | 927 |
| 8 | `next = it; ++next; erase(it); it = next;`, no null check | 2824 | 2158 | 867 |
| 9 | as 8, water test in a small inline helper `isWater()` | 2840 | 2157 | 820 |
| 10 | as 9, the height block of the pair as a static helper called once | 2844 | 2235 | 788 |
| 11 | as 9, `if (!pair.flagB) { if (!isWater(segment)) { ... } }` instead of `&&` | 2844 | 2132 | 699 |

Causes that the listings confirm:

- The copy of the iterator and the `++next` before `erase` give the erase edge its 50 %. The labels at the
  end of the iterator constructors keep the call out of the first block. The null check is not needed.
- The water test is a condition with an inlined call. GCC evaluates it into a flag first.
- The two tests around the first height block are nested. The block then gets the frequency 77 instead of 154 (block before both tests: 529),
  bbro places the ceiling part inline as in retail, and the registers up to 0x12c agree.

Remaining differences, in the order of the function:

1. Retail keeps the second half of the ceiling test (0x12e to 0x14c) inline; ours is placed late (its
   frequency rounds to 2).
2. The flow into the ground part of the wheel loop is too high. Retail places the blocks at 0x70a and 0x71e after
   the loops, so each has less than 52 (half of the entry block frequency of 105); ours have 207 and 119. The
   ground part as a whole (ours 1900) must be between about 180 and 478. Two 29 % edges in a row, at `TestPoint` and
   at the water test, would give 450. No natural form for this is known: the water branch starts with a call as well,
   which cancels the prediction.
3. Water branch: after `isCharacter` retail falls through into the vehicle part, ours into the character part.
4. `infos` is copied into the register of the slot before the unused `isVehicle` call (0x20c), ours after it.
5. The stack slots 36 and 40 of the corner coordinates are exchanged.
6. The vehicle loops load the address of the GOT entries of `s_vehicles` and `s_batchSceneNode` differently, and
   the car roof part has the box edges in other registers. Retail reads the box of the scene node completely before the `getAABB` call.

Next step: find what lowers the flow in point 2, then points 3 to 5 in the same form.

Call targets (round 32, `callees.py` on the saved form): 94 in retail, 95 here. `GameObjectManager::isProjectile` is called 3 times in retail and
4 times here. That is a duplicated block, not a wrong function.

## Round 34 (r34-w7): no attempt used, 11 in total, parked

Attempt 11 was rebuilt unchanged with dumps: 2844 bytes against 2788. The patch applies to commit `d1292551`, not to the present source,
because `ContactListener::Add` and the class views it shares with this patch are now in the unit. Take only the function, its helpers and
the views that are still missing.

- **`numContacts` is in the right place** when this function is in the unit: anchor + 36, and the statics of `FillPointsFromZone` start at + 40, as
  in retail. The function need not match for that. As an uncredited open extra (docs/BUILDING.md) it would release `FillPointsFromZone`, but the
  rule asks for the retail size, 2788 bytes; this form is 56 bytes too long.
- The final dump gives the edge from `TestPoint` to the segment test 50 percent (5353 to 2676), because the segment test contains no call. A call at that point
  would give 29 percent, as point 2 of round 32 asks. The water test as a helper that is still a call when the branches are predicted would do it.
  The present `isWater` is inlined before that pass. Its three uses here do not keep it out of line, and no larger natural body is known.

Tools checked: aligned listing, call targets, block frequencies of the final dump. No form follows from them. Next step: look for the body of the water test
in the other functions that contain it (`isIntersectingZ`, `ShouldCollide`), where the same late inlining is suspected.

## Round 35 (r35-w7): attempts 12 to 17, 17 in total, parked at the limit of the visit

Attempt 11 was merged into the present source and rebuilt unchanged with dumps: 2844 bytes, 2132 different, 487 marked lines (register numbers ignored).

| Attempt | Change | Bytes | Different | Marked |
|---|---|---|---|---|
| 12 | the box test of the car roof in one inline helper, `getWheelCount()` in the height loop, the water part as an own `if (isWater(segment))` after the ground part | 2808 | 2005 | 337 |
| 13 | as 12, `!isCharacter` first in the water part, the slot reference before the unused `isVehicle`; `segmentOf` as an `extern template` (probe) | 2808 | 2004 | 318 |
| 14 | as 13, `segmentOf` reads the user data twice (probe for a larger helper) | 2808 | 2004 | 318 |
| 15 | as 13 with the plain helper and an unused normal of the triangle at the start of the loop body | 2808 | 2004 | 318 |
| 16 | as 13 with the plain helper and an unused `getCenter()` as first statement of the body | 2808 | 2004 | 318 |
| 17 (**kept**) | as 13 with the plain helper, without the probes | 2808 | 2004 | 318 |

Attempts 13 to 17 give the same bytes.

Causes confirmed by the listings:

- One box test helper leaves a merge block. The loop over the vehicles then gets the copied header, as in retail.
- Two tests of the water condition in a row lower the flow into the ground part.
- The water part tests `!isCharacter` first: the vehicle part follows directly, the character part stands behind it.
- The slot address is computed before the unused `isVehicle` call.

**The one main cause that is left is the first edge of the loop.** The block order simulator was run on the dump of attempt 12 with changed
frequencies. If the edge from `isIntersecting2D` to the body has about 29 percent instead of 50, the simulator gives retail's order for the whole pair loop,
apart from the two water arms that attempt 13 has corrected: the second half of the ceiling test stays inline (0x12e), the 40.0 constant follows the
`isVehicle` test (0xcc), and the ground height call (0x444) and the 0x70a block move behind the loop. A scale of all frequencies does not do this.

GCC gives 29 percent when the first block of the body starts with a call that is still a call at the prediction pass and leaves no code.
The probes did not produce it:

- 13 and 14: the helper is still inlined early, also with a larger body.
- 15: the call survives until the prediction pass, but `GetBody()` and `GetUserData()` before it leave empty blocks, so it is not in the first block.
- 16: the edge stays at 50 percent; the profile dump no longer holds the `getCenter()` call, so it is gone before the prediction.

`ContactFilter::ShouldCollide` and `ContactListener::Persist` show the same need for a vanished call, and the matched West Coast Hustle counterpart of
ShouldCollide uses `__builtin_prefetch` in such places. That was not tried here, because it is not natural source.

Other differences: the car roof part (2788 against 2808 bytes comes from there and from the block order), and the GOT offsets that retail reloads in the
vehicle loops. Call targets: 94 in retail, 93 here; `isProjectile` is called 3 times in retail and twice here, which is a duplicated block.

Next step: find a function that is called first in the loop body, before any inlined accessor, and expands to nothing.

## Round 36 (r36-w2): attempts 18 to 23, 23 in total, parked at the limit of the visit

Attempt 17 was rebuilt unchanged with dumps in the present source: 2808 bytes, 2004 different, 318 marked lines.

| Attempt | Change | Bytes | Different | Marked |
|---|---|---|---|---|
| 18 | the whole body of the pair loop in a static function with one caller, `updatePairHeights(pair)` | 2820 | 2230 | 420 |
| 19 | as 18, the function takes the list iterator | 2812 | 2118 | 316 |
| 20 | as 19, water part as `else` of the ground part; refilter arms as `if (!flagA) ... else if (!intersecting)` | 2812 | 2127 | 373 |
| 21 | as 17, water test stored in `const bool water`; refilter loop with `if (!flagA)` first and `continue` in the other arm; `segmentOf` with a null test of the body and `getExt` called twice | 2792 | 2123 | 291 |
| 22 (**in the unit**) | as 21 without the null test of the body; `segmentOf` tests the index and calls `findExt`; `extern template` for `b2PolygonShape` | 2788 | 2086 | 285 |
| 23 (**patch**) | as 22, one more `getExt` test in `segmentOf` | 2772 | 2115 | 361 |

**The cause named in round 35 is confirmed.** In attempt 23 `segmentOf` is still a call when the branches are predicted, the edge into the loop body gets 29 percent,
and the range from 0 to 0x3f0 has retail's instructions and block order (register numbers and stack offsets ignored), with the second half of the ceiling test inline at 0x12e.
The marked lines rise only because later blocks stand at other places.

Why the earlier probes failed:

- Attempts 13 and 14 declared the `extern template` for `b2Shape*`, but `shapeA` is a `b2PolygonShape*`. The call used another instance, which was not extern.
- An `extern template` helper stays a call only if its body is estimated larger than the call. The dump `-fdump-tree-einline2-details` then says "code size would grow".
  In small test files loads cost nothing there, an arithmetic operation or a store 1 and a test 2; the plain `segmentOf` was 9 units too small. In attempt 22 it is still too small.

Other confirmed causes:

- `const bool water` for the test of the water segment removes the second test after the ground part and keeps the lower flow into it.
- In the refilter loop retail tests `!flagA` first. The other arm needs `if (intersecting) continue;`; an `else if (!intersecting)` gives an `eors`.
- A null test of the body leaves two instructions in the refilter loop, where nothing has read the body before. Retail has none.
- The whole body as a function with one caller also gives the 29 percent, but the stack slots of the position temporaries (0xb0, 0xf2, 0x14e) change. With the body
  written in the loop they are retail's. The call that vanishes is therefore a small helper without such temporaries.

Remaining differences of attempt 23:

1. The water arms (0x3f2 to 0x44e): retail puts the vehicle arm in front of the shared `getSegmentCenter` call and the ground height call last.
2. The block at 0x6cc (`isCharacter` of the ground branch) stands behind the car roof part, and the test of `flagC` at 0x956 in front of it.
3. In the refilter loop the GOT base has r8 and the constant 144 r7; retail has the GOT base in r7 and 144 in r8. In attempt 20, with the `else if`, the GOT base had r7.
4. The first vehicle loop keeps its index only on the stack, retail also in r1 (0x548).
5. The car roof part: registers and the box edges.

Next step: start from the patch. The size must go up by 16 bytes before it can replace the form in the unit. Look at points 1 and 2 in the block order simulator first; the
estimates inside `segmentOf` (its early returns) also changed with attempt 23.

See also round 36 in `ContactFilterShouldCollide-research.md`: a static function that is not declared `inline` and has one caller also stays a call until after the prediction.

## Round 37, 2026-12-26 (r37-w2): three attempts, 26 in total, parked

Attempt 23 was rebuilt unchanged with dumps: 2772 bytes, 2115 different, 361 marked lines. Call targets: 94 in retail, 93 in ours. `isProjectile` is called three times in
retail and twice in ours; the third call is a copied block.

| Attempt | Change to attempt 23 | Bytes | Different | Marked |
|---|---|---|---|---|
| 24 | margin from a small inline helper, `boxB.getCenter().Z` for the limit, `isWater` with an early return | 2872 | 2272 | 716 |
| 25 | the tests before the ground store in a static function `raisesGround` with early returns and one caller | 2800 | 1990 | 417 |
| 26 | as 25, but only the two height tests in the function | 2796 | 2123 | 363 |

No form replaces the patch or the form in the unit.

- Attempt 24: the frame grows to 308 bytes, because `getCenter` keeps its vectors on the stack, and constants are moved in front of the loop. The margin helper is inlined
  early and its test keeps 50 percent. None of the three changes is retail's.
- Attempt 25: `raisesGround` (78 insns in the inline dump) stays a call until after the prediction, and its tests get 39 percent. The block with `isCharacter` of the ground
  branch still stands too far back. The height moves from r9 to the stack.
- Attempt 26: the function is now small enough for the early inliner, so its estimates are lost.

**Estimates.** The block order of attempt 23 was replayed with changed estimates. A score counts the pairs of blocks that stand in retail's order, 4005 at most; attempt 23
has 3630. The best set that can be explained by known predictors has 3958, so changed estimates of these branches do not give the whole order:

| Branch | Attempt 23 | Needed |
|---|---|---|
| segment type is not water, to the distance call | 72 | 50 |
| `isVehicle`, to the margin of 30 | 50 | 29 |
| height above the old limit, to the next test | 29 | 39 |
| not a vehicle, to the middle of the box (+0x70a) | 50 | 29 |
| height below the limit, to `isVehicle` | 29 | 50 |
| not a vehicle, to `isCharacter` (+0x6cc) | 29 | 50 |
| ground branch, height test to the margin test | 50 | 29 |

29 percent fits a call in the block that vanishes later. A search without that restriction reached 4003, with values that no predictor explains.

Tools checked: aligned listing, call targets, profile and inline dumps, block order simulator. Three attempts stay unused, because no form was predicted to give retail's order.
Next step: find one helper that explains several rows of the table, for example an accessor that is still a call in both arms of the margin and of the limit.

## Round 38, 2026-12-26 (r38-w6): four attempts, 30 in total, parked

Attempt 23 was rebuilt unchanged with dumps: 2772 bytes, 2115 different, 361 marked lines. `trace` below is an empty function that is still a call when the branches are
predicted (`PairTrace<int>::event`, an `extern template` member). It is artificial and only shows which estimates are needed.

| Attempt | Change | Bytes | Different | Marked | `isProjectile` calls |
|---|---|---|---|---|---|
| 27 (**patch**) | as 23, a trace in the margin of 30, in the middle-of-the-box arm, in front of the margin test of the first ground branch and in the ground store | 2756 | 2072 | 223 | 2 |
| 28 | as 27, the first water test written directly in the `if`; traces that give 50 percent to both height tests of the ground branch | 2788 | 2142 | 358 | 2 |
| 29 | as 27, with `raisesGround` of attempt 25 | 2788 | 1981 | 341 | 2 |
| 30 | as 28, the water test as in 27 | 2776 | 2122 | 286 | 2 |

The first compile of attempt 28 stopped at a missing parenthesis; the row gives the corrected form.

Attempt 27 has retail's instructions and block order from 0 to 0x3ea, apart from two branch forms at 0xce and 0xde (register numbers and stack offsets ignored). The marked count is the
lowest so far. This agrees with three rows of the table in round 37 (29 percent for the margin of 30, for the middle of the box and for the margin test of the ground branch),
but the traces were not tried one by one. The first row, 50 percent for the water test, is still untested: the direct form of attempt 28 gave 72 percent and made the code at
0x9e to 0xb0 worse, while the 29 percent of attempt 27 gives retail's code there.

**The third `isProjectile` call.** By the simulator it is made by the block reorder pass (`bbro`), which copies the block with the call (0x6fe) behind the reload of the
owner for objects that are not characters (0x948). No form has shown the copy in a compiled binary yet. GCC copies a block of this size (8 bytes) only if

- the edge from the block with the reload has a frequency of at least 10 of 10000, and
- the join block has already been placed in another trace when the pass reaches the reload.

The second `isProjectile` block, in the ceiling branch, has a lower frequency; there retail jumps back (0xab0), without a copy. In attempt 23 the edge has 4. In the simulator, on the dump of
attempt 27, the copy appears for the ground branch only when the edge "height below the limit, to `isVehicle`" has 50 percent and "not a vehicle, to `isCharacter`" has 39, or
39 and 39 together with 39 for the first height test. With 50 and 50 the frequency is high enough (12), but the order of the blocks prevents the copy, which attempt 30 confirms.
39 percent is what an early return in front of a call gives. `raisesGround` should give it, but in attempt 29 the whole function gets 50 percent at its call, and the
height and the ground vertices move to other registers.

Remaining differences of attempt 27: the `isCharacter` block of the ground branch stands at 0x932 instead of 0x6cc; the order of the water arms (0x3ee to 0x440); the refilter loop
(0x55c to 0x6be) and the car roof part (0x802 to 0xa52) as in round 36.

Next step: early returns for the three height and type tests of the ground branch inside a function that keeps the height in r9, for example by returning the height or by including the store.

Tools checked: aligned listing, call targets by listing, profile and block order dumps, block order simulator. Two attempts stay unused, because no form was predicted to give the three estimates.

## Round 40, 2026-12-26 (r40-w3): four attempts, 34 in total, parked

Attempt 27 was rebuilt unchanged with dumps (2756 bytes). The block order simulator gives exactly the order of its object code, so it was used to test each form before the compile.
The two columns of marked lines come from a script of this visit (exact text, and text without register numbers and stack offsets). They cannot be compared with the counts of older rounds.

| Total | Form | Bytes | Marked, exact | Marked, masked |
|---|---|---|---|---|
| 27 | rebuilt for comparison | 2756 | 397 | 232 |
| 31 | `followsGround(owner)`, a static function template with one instance for each of its two calls, holds the owner test with early returns; the ground branch and the ceiling branch are nested `if`s; the first vehicle loop has a signed index; the last `else` of the refilter part has a trace | 2788 | 416 | 252 |
| 32 | as 31, the function takes the `PhysicsBodyData` and reads the owner again for each test; no `const` cast | 2780 | 464 | 250 |
| 33 (**patch**) | as 32, the `isCharacter` test and the four flag tests as two nested `if`s | 2796 | 355 | 217 |
| 34 | as 33, the upper limit of the ground branch in an inline function with an early return instead of the trace | 2798 | 386 | 249 |

**The third `isProjectile` call is solved.** Attempt 33 has the copy of the block that the simulator predicted in round 38, and 94 of 94 calls agree by target. The conditions are:

- `height < limit` keeps 50 percent, because the owner test is a nested `if` behind it.
- "Not a vehicle" has 39 percent. This is a call with an early return, and it needs a function that is still a call when the branches are predicted. A template with one instance for each call is inlined
  late, because each instance has one caller. The height stays in r9.
- "Is a character" has 71 percent. That needs `if (isCharacter) { if (flags) return true; }`. In one condition with `&&` the estimate is 50, and the copy is lost (attempts 31 and 32).

Other results:

- The signed index of the first vehicle loop gives retail's separate copy of the index (0x464 to 0x47a).
- The trace in the last `else` raises the frequency of the car roof loop, and GCC moves the load of `s_world` out of the loop, as in retail. The registers of that part are still different.
- An early return in a function that is inlined early gives no estimate (attempt 34: 50 percent instead of 39), because the function's own prediction pass has already removed it.
- A `const` cast in front of the flag tests changes the code of the tests (attempt 31).

Remaining differences of attempt 33, from the simulator (block numbers of the dump of attempt 33):

1. The block with the middle of the box (44, frequency 49) must come before the ceiling owner test (56, frequency 56). Retail needs isCharacter (47) >= 44 >= 56. With 39 percent for the middle of the box, or
   about 21 percent for `height < maxHeight`, the simulator gives it. 21 percent is a call together with an early return at the end of that branch.
2. The first part of the pair loop (blocks 12 to 21) is about 0.4 times as frequent in retail.
3. The loop end is copied behind the ground store; retail copies it behind the water part (0x3fe).
4. Stack slots 0x10, 0x14, 0x18 and 0xc and the pair 0x24 and 0x28 are exchanged; the margin is in r9 in retail and in r10 here; the registers of the refilter loop (0x55c to 0x6be).

Tools checked: aligned listing, call targets (94 of 94), profile and block order dumps, block order simulator, allocation dump. Two attempts of the visit stay unused, because no source form was
found that gives the estimates of points 1 to 3. The function name `followsGround`, the split and the traces are inferred.

## Round 42, 2026-12-26 (r42-w6): four attempts, 38 in total, parked

Attempt 33 was rebuilt unchanged with dumps (2796 bytes). The estimates of retail were then searched with the block order simulator and compared with the spill slots. The marked lines are counted
as in round 40.

| Total | Form | Bytes | Raw bytes differing | Marked, exact | Marked, masked |
|---|---|---|---|---|---|
| 33 | rebuilt for comparison, no attempt | 2796 | 2389 | 355 | 217 |
| 35 | attempt 22, the form of the unit, rebuilt with dumps. This repeats an old form; it counts because it is not the saved form | 2788 | 2481 | 449 | 326 |
| 36 | as 33; plain `segmentOf`; the owner test of the ground branch written out in a nested `if`; the owner test of the ceiling branch written out, with a trace at the start of the branch; the character arm first in the water part | 2800 | 2478 | 497 | 392 |
| 37 | as 36; no trace in the ceiling branch, `!pair.flagB` tested again there and in front of the first water test | 2810 | 2531 | 288 | 200 |
| 38 | as 37; the second `flagB` test as its own `if`; the water part and the car roof part in static functions with one caller each, the vehicle arm first; `marginOf` as a template | 2820 | 1599 | 207 | 96 |

Causes that these forms confirmed in the object code or the dumps (none of them is proved by a match):

1. **The ground store block is a leftover.** With `if (height tests) { if (owner tests) { store } }`, all written out, GCC threads the paths around the block and its frequency falls to 4. The loop end is
   then copied behind the water part (0x3fe), as in retail, and no longer behind the ground store. The third `isProjectile` call stays, so `followsGround` is not needed.
2. **The pair loop needs 50 percent for "the boxes intersect".** The slots 0xc, 0x10, 0x14 and 0x18 then agree with retail. The extra `getExt` test in `segmentOf` (attempts 23 to 34) gave 29 percent and is dropped.
3. **`height < maxHeight` has half the frequency that the plain source gives** (167 of 10000 instead of 335), and so has the part in front of the wheel loop. A second test of `flagB` gives both without code.
   That test is inferred from the estimates only. The source that has this effect naturally is not known.
4. **The water part is probably a function that is inlined late.** Temporaries of the caller descend in the frame in source order; those of a function that is inlined late ascend. Retail has the vehicle arm
   first in the code, with 0x94, and the character arm behind it, with 0xa0. The car roof temporary lies below both (0x88), so its part is probably such a function too. Attempt 38 gives all of these slots.

Remaining differences of attempt 38 (block numbers of the dump of attempt 38, which are those of attempt 33):

- `getGroundHeight` (block 38) and `isInWater` (block 75) both have frequency 388. Retail places 75 first, so 75 must be higher by at least one.
- The margin of 30 (block 12) has 29. In the simulator retail's order needs about 21 to 23, with block 15 at 15 to 18 and nothing left in block 13. Then 12, 15, 148 and 16 follow the copy of block 53.
- Registers: the margin is in r9 in retail and in r10 here, and the pointers to the temporaries are exchanged with it. The slots 0x24 and 0x28 in the ground store are exchanged.
- Refilter loop (0x55c to 0x6be): retail has the global offset table in r7 and the constant 0x90 in r8. Here the constant takes r7 and the table r8. In the allocation dump the constant (r802) gets r7 in the
  outer region, where the table is spilled, and the loop region then has only r8 left for the table. In retail r7 must be taken or refused when the constant is coloured in the outer region.
- Car roof part (0x8a8 to 0xa52): other registers and spills, with the same calls.

Next step: find what keeps r7 from the constant 0x90 in the outer region; a source form for the first three points should then be checked in the simulator before a compile.

Tools checked: aligned listing, call targets (94 of 94), profile, block order and allocation dumps, block order and slot simulators, order of the temporaries. Two attempts of the visit stay unused, because no
form was found that the dumps predict to remove one of the remaining differences. `PairTrace`, `marginOf`, `updateWaterLevel`, `updateRoofHeight` and the repeated `flagB` tests are inferred.

## Round 43, 2026-12-26 (r43-w7): six attempts, 44 in total, parked at the limit

Attempt 38 was rebuilt unchanged with dumps first (2820 bytes, the same counts as in round 42). The marked lines are counted as in round 40.

| Total | Form | Bytes | Raw bytes differing | Marked, exact | Marked, masked |
|---|---|---|---|---|---|
| 38 | rebuilt for comparison, no attempt | 2820 | 1599 | 207 | 96 |
| 39 (**patch**) | as 38; `isWaterSegment` of the matched `isIntersectingZ` at all three water tests instead of `isWater`; the height test of the ceiling branch as a nested `if` behind the owner test | 2808 | 1543 | 148 | 73 |
| 40 | as 39; the water part and the car roof part written in the function itself, the character arm first | 2808 | 1594 | 159 | 85 |
| 41 | as 40; the segment lookup written as in the matched `isIntersectingZ`, without `segmentOf` and `findExt` | 2808 | 1594 | 159 | 85 |
| 42 | as 41; `const int intersecting` with `else if (!intersecting)`; the three roof tests as one positive condition and no trace in front of the store of the car height | 2804 | 1575 | 196 | 103 |
| 43 | as 41; the box test of the car roof with four early `return false` | 2808 | 1617 | 162 | 84 |
| 44 | as 41; the water part in `updateWaterLevel` again, the car roof part still in the function itself | 2808 | 1543 | 149 | 75 |

What these forms show (none of it is proved by a match):

1. **`isWaterSegment` settles the margin of 30.** Its separate false returns leave the guarded block with the frequency of the first one: 20 instead of 101 for the first part of the pair loop, 6 instead of 29
   for the margin of 30. Retail's order there (12, 15, 148, 16, 17, 147, 57) and the missing copy of block 13 follow.
2. **The nested height test** leaves that test with frequency 1 and puts the block for type 5 at the end, as in retail.
3. **Point 4 of round 42 is doubtful.** With the water part in the function itself and the character arm first, both arms have retail's slots (0xa0 and 0x94), address registers and instruction order; only
   their places differ. With `updateWaterLevel` the slots agree, but r2 and r3 are exchanged. What is missing is the reason why the vehicle arm follows the `isCharacter` test.
4. `segmentOf` and `findExt` are not needed: attempts 40 and 41 have the same counts and the same listing differences.
5. Whether the car roof part is a separate function changes only the stack slots, not its registers. Retail has 0xa0 and 0x94 for the water part and 0x88 for the car roof. Both parts in the function itself
   (attempts 40 and 41) or both in static functions (attempt 39) give these slots; attempt 44 mixes the two and gets 0x94, 0x88 and 0xa0.
6. An `int` for the result of the height test avoids the `eors` of attempt 20 and gives the refilter loop the same code as the `continue` form. The table stays in r8 and 0x90 in r7.

A small unrelated test file, read through the profile dump and the object code: a plain `return;` in a void function gives no early return estimate; named locals in two arms share one stack slot, while
unnamed temporaries get one each. So the two slots of the water part are temporaries.

Remaining differences of attempt 39 (block numbers of the dump of attempt 38):

- `getGroundHeight` (38) and `isInWater` (75) still tie at 388. The simulator gives retail's order of the water arms with 38 at 387 or less, or with 75 at 522 and the vehicle arm at 816, which means a water part twice as frequent and
  39 percent for "is a character". No natural source for either is known.
- End of the function: retail has the block at 0xa9e (`distance >= 0`) before the one at 0xab0, ours has it behind. In the simulator one set of assumed frequencies gives the whole order: 75 at 776, 72 at 551, 15 at 19, 16 at 7,
  18 at 4, 19 at 3, 56 at 35, 57 at 10, 58 at 2, 65 at 9, 66 at 2, 133 at 6, 139 at 2.
- The margin is in r9 in retail and in r10 here. The slots 0x24 and 0x28 in the ground store are exchanged.
- Refilter loop (0x55c to 0x6bc) and car roof part (0x8a8 to 0xa54): registers and spills, as in round 42. In retail the info array and the shape pointer of the roof part have r5, and the slot count has r10.

Next step: a source form that makes the vehicle arm follow the `isCharacter` test with the water part in the function itself, checked in the simulator before the compile. Attempt 41 is the simplest source to start
from; `isWaterSegment` and the nested height test should stay.

Tools checked: aligned listing, call targets (94 of 94 for attempts 39 and 44; not run for the others), profile, block order and allocation dumps, block order simulator. `PairTrace`, `marginOf`, `updateWaterLevel`,
`updateRoofHeight`, `isWaterSegment` and the repeated `flagB` tests are inferred.

## Round 45, 2026-12-26 (r45-w5): three of five attempts, 47 in total, parked

Attempt 39 was rebuilt unchanged with dumps first, with the counts of round 43. The function has no counterpart in the WCH project.

| Total | Form | Bytes | Raw bytes differing | Marked, exact | Marked, masked |
|---|---|---|---|---|---|
| 45 | as 41; the three corners written `origin + ground->getVertices()[n]`; the arms of `marginOf` exchanged | 2808 | 1588 | 153 | 85 |
| 46 | as 45; `const float margin = isVehicle(owner) ? 30.0f : 40.0f` in the function itself, without `marginOf` and its trace | 2816 | 1639 | 158 | 93 |
| 47 (**patch**) | as 39; the corners as in 45 | 2808 | 1537 | 142 | 73 |

What these forms show (none of it is proved by a match):

1. **The slots 0x24 and 0x28 are solved.** The vector operator of Box2D gives them. The two values have equal spill cost, and the tie is broken by the pseudo number; inside the inlined operator the two sums are
   numbered in the reverse order. The whole ground store now agrees with retail. The operator was already in the file; no shared declaration changed.
2. The order of the arms in `marginOf` has no effect. The block of 30 stays in front of the block of 40, because the empty trace call keeps it as a block of its own that is inserted first. The reload
   registers of retail (r1 for 40, r2 for 30) fit the opposite order.
3. Without the trace (attempt 46) the block behind the margin has a lower frequency (28 instead of 38), the block order of the first part changes, the margin stays in r10 and the file grows by 8 bytes. The
   traced helper stays for now, although it is not a natural source.

Simulator results for the water part, with the character arm first in the source as the slots require (block 75 is `isInWater`, 72 `isVehicle`, 38 `getGroundHeight`):

- The tie has a simple cause: 38 is 2676 * .5 * .29 and 75 is 2676 * .29 * .5, both 388.
- Retail's order needs 75 above 38 and also an estimate below about 47 percent for "is a character". 522 for 75 and 816 for 72 work (water test 50 percent, character 39 percent). With 388 and 950 the order works
  only if 38 is 387 or less; 669 and 669 keep the character arm first. 551 with 391 or 1349 works only while just block 38 is lowered to 225; with the whole ground part scaled to fit, at least six other places
  go wrong, so this pair is ruled out.
- 39 percent is the early return estimate, which exists only in a function that is inlined late, and there the temporaries ascend (attempts 38, 39 and 44: r2 and r3 exchanged). No natural source gives both.
- Separate water and ground tests in either order, and a single `else if` for the water test, do not help: they keep the tie or raise 38 to 551.

Simulator results for the end of the function (0xa9e before 0xab0), with the water values 522 and 816. In the values searched, the full order appears only with all of these together: `height < maxHeight` and "not a
vehicle" in the ceiling branch at about 21 percent (call and early return joined); the repeated `flagB` test kept; in the first part of the loop, the test behind `Max - margin < Min` at 61 to 71 percent instead of 50;
and the block behind the margin at 49 to 62 (57 to 62 for 61 percent) instead of 38. A higher frequency of that last block would also fit the margin register: the pointer to the temporary must cost more than the
margin (now 24 against 40) to be coloured first.

Remaining differences of attempt 47: the water arms (0x3f2 to 0x442), the block at 0xa9e, the margin (r9 in retail, r10 here), the refilter loop (0x55c to 0x6bc) and the car roof part (0x8a8 to 0xa54).

Refilter loop: in retail the table is in r7 and 0x90 in r8; here 0x90 takes r7 in the outer region of the allocation dump and the table is left with r8. The other constants have the same places in both (1 in r11, 300 in
r10, 0x40 in r6, one table offset in r9 and the other at sp+8), but retail loads 0x90 first and 1 later, ours loads 1 first. In retail r7 must be taken or refused when 0x90 is coloured. No source form for that is known.

Next step: a natural source that gives "is a character" about 39 percent, or a lower frequency for `getGroundHeight`, while the temporaries stay in the function itself; and a source that raises the block behind the
margin to 49 to 62. Both can be checked in the simulator. Two attempts stay unused, because no form is predicted to remove a remaining difference.

Tools checked: aligned listing, call counts (94 and 94), profile, optimized, block order and allocation dumps, block order simulator (`bbro_zero.py`; its order equals the compiled one for attempt 39). `PairTrace`,
`marginOf`, `updateWaterLevel`, `updateRoofHeight`, `isWaterSegment` and the repeated `flagB` tests are inferred.

## Round 46, 2026-12-26 (r46-w4): four of six attempts, 51 in total, parked

Attempt 47 was not rebuilt; its dumps of round 45 were still there and its source was the same. The marked lines are counted as in round 40.

| Total | Form | Bytes | Raw bytes differing | Marked, exact | Marked, masked |
|---|---|---|---|---|---|
| 48 | as 47, without `updateWaterLevel`; the result of the water test in a flag set behind `TestPoint`; the water part as an own `if (flag)` with `const bool character`, the vehicle arm as `if (!character && ...)` | 2796 | 2317 | 277 | 146 |
| 49 (**patch**) | as 48; the ground part tests its own `const bool water`, the water part tests a second flag `inWater` | 2808 | 1501 | 124 | 58 |
| 50 | as 49; one condition `!pair.flagB && !isWaterSegment(segment)` in the first part of the pair loop instead of two nested `if`s | 2802 | 2534 | 278 | 220 |
| 51 | as 49; no repeated `flagB` test in the first part, and `if (pair.flagC) { if (...) } else if (...)` there | 2788 | 2541 | 260 | 197 |

What these forms show (none of it is proved by a match):

1. **The water arms are solved.** From 0x3ce to 0x44e attempt 49 agrees with retail in order, slots (0xa0 and 0x94) and registers. Two things were needed:
   - `if (character) {...} if (!character && ...) {...}` instead of an `else`. The second arm is then a join and gets no call estimate, so "is a character" has 29 percent. The statement of round 45 that
     39 percent is needed was wrong: any value below about 47 percent works if `isInWater` is more frequent than `getGroundHeight`.
   - The water test behind the `if` of `TestPoint` instead of behind a `continue`. `isInWater` and `isVehicle` then have 450 against 388 for `getGroundHeight`, and the tie is gone.
2. **Which pass threads the second water test matters.** With one flag for both tests (attempt 48) vrp1 threads both tests in one pass, and the copied `isCharacter` block keeps the estimated edge frequency (1338). The
   water part then moves in front of the ground store. With `const bool water` tested as `!water` and a second flag (attempt 49) the second test is threaded later and the block has 637, as retail's order needs.
3. **The repeated `flagB` test must be an `if` of its own.** In one condition with the water test (attempt 50) the block behind it falls to frequency 0 instead of 20, and the 30 of the margin moves.
4. **The ceiling part tests `flagC` again.** An `else` without the second test (attempt 51) puts the ground part of the first section in front, which retail does not do. The size of 2788 is a coincidence.
5. **The margin register, corrected.** The allocation dump shows the order r8, r10, r9, r11. The first value that is coloured gets r10, so retail coloured the pointer to the temporary (0xdc) before the margin. The pointer
   has three references and the margin five, and every block below frequency 20 counts as 1. The pointer therefore comes first only if its block (behind `MinEdge.Z < m_maxHeight`) has a frequency of 20 or more, while
   the blocks of the margin stay below 20. Here it has 4 (attempt 49), 8 (attempt 50) and 11 (attempt 51). This is calculated from the dumps; no form has reached it. The 49 to 62 of round 45 for the block
   behind the margin come from the block order alone and are not enough for the register: with the present estimates about 190 is needed there. No set of estimates was found that gives both.

Simulator, with the water values of attempt 49. Two places of the block order are left, both around the block at 0xa9e. The full order appears for example with 60 for the block behind the margin and 20 in front of it, 29
percent for the margin of 30 (or 55, 11 and 50 percent), one of the two tests behind `flagC` at 50 percent, 71 percent for the test behind `Max - margin < Min`, and in the ceiling branch 21 percent both for `height < maxHeight`
and for one of the two owner tests. The simulator did not foresee the leftover of 0 in attempt 50, because the frequencies left by threading are an input and were estimated wrongly.

Refilter loop, from the allocation dump: the constants 0x90, 1 and 0x40 keep the register of the outer region (r7, r11, r6), while the constant 300 and the two table offsets are coloured again inside the loop. The difference
is probably that the first three are set by one instruction and so count as equivalent to a constant; 300 is built with two. If 0x90 were coloured again in the loop, the table would come first and take r7, and 0x90 would get
r8, as in retail. So retail's 0x90 probably had no constant equivalence. This is a hypothesis; no source form for it is known, and none was tried.

Car roof part: retail colours the info array before the slot count. In the dump the array has cost 288 (priority 26) and the count 336 (priority 33). The array has only one use, the store of the height, so that block would need
a frequency of about 11 instead of 1. The pointer comparison and the call together give 7 percent for the whole block in front of it. No form was tried.

Remaining differences of attempt 49: the margin (r9 in retail, r10 here, 0xd2 to 0x13e), the refilter loop (0x55c to 0x6bc), the car roof part (0x80e to 0xa78) and the block at 0xa9e.

Next step: a source form for the refilter loop in which 0x90 is not a plain constant for the allocator, and one that makes the store of the car height more frequent. Two attempts of the visit stay unused, because no form is
predicted to remove a remaining difference.

Tools checked: aligned listing, call targets (94 of 94 for attempt 49; not run for the others), profile, block order, vrp1 and allocation dumps, block order simulator (`bbro_zero.py`). No linked run was made, because no form
matches. `PairTrace`, `marginOf`, `updateRoofHeight`, `isWaterSegment`, the repeated `flagB` tests, `inWater` and `character` are inferred.

## Round 48, 2026-12-26 (r48-w2): six attempts, 57 in total, parked at the limit

Attempt 49 was rebuilt unchanged with all dumps first (2808 bytes, the counts of round 46). The marked lines are counted as in round 40.

| Total | Form | Bytes | Raw bytes differing | Marked, exact | Marked, masked |
|---|---|---|---|---|---|
| 52 | as 49; the refilter loop gets its segment from a function template that returns null | 2808 | 1501 | 124 | 58 |
| 53 | as 52, a static member of an `extern template` class | 2808 | 1501 | 124 | 58 |
| 54 | as 49; the water test of the refilter loop written out: `(index != -1 && getExt(index) && getExt(index)->type == 10) \|\| it->isIntersectingZ()` | 2800 | 621 | 97 | 45 |
| 55 | as 54; the arms of the refilter loop exchanged; the roof test in the inline helper `isOnRoofOf(const Player*, const Vehicle*)`; no trace in front of the store of the car height | 2784 | 988 | 132 | 69 |
| 56 | as 55; `flagA && !intersecting` and `!flagA && intersecting`, with an `int`; the release of the roof in a static function `leaveRoof`; `isOnRoofOf` with an early return | 2784 | 1437 | 225 | 164 |
| 57 (**patch**) | as 55; the refilter arms as `if (flagA && !intersecting) {...} else if (!flagA) { if (intersecting) {...} }`, with an `int`; `isOnRoofOf` without `const`; the car height part written in the function itself | 2788 | 790 | 54 | 27 |

Attempts 52 and 53 give the bytes of attempt 49, because both helpers are inlined before the branches are predicted.

What these forms show (none of it is proved by a match):

1. **The refilter loop is solved** (0x55c to 0x6ca). The constant 0x90 is a plain constant after all; the hypothesis of round 46 was wrong. In the outer region of the allocation the constants 0x90 and 300 compete
   for r7. The priority is the spill cost divided by the conflicts: 920 against 848 in attempt 49. The use of 300 stands behind `index != -1`, which has 72 percent, and needs about 81. With the test written
   out, the failing edge leads straight to the block that calls `isIntersectingZ`, so the call estimate is added: 86.3 percent, 920 against 968, and 300 is coloured first. The debug part of
   the pair's plane test already uses the same spelling for type 9.
2. The registers r0, r1 and r2 of the two refilter arms show that the arm for a set `flagA` comes first in the source. The place of the arms needs a less frequent test behind `!flagA`, which the `&&` of the first
   condition gives: it is stored in a flag, because `it->` is an inlined call.
3. **The car roof loop is solved from 0x91e to 0x944 and from 0x9e8 to 0xa56**, except the operand order at 0x938. The test of the three roof members is a bool helper. The code behind it keeps the frequency 102 / 2 per arm
   after the jumps are threaded, while the edge to it has 15 percent. The shape loop then has 149, the info array is coloured before the slot count, and the height stays in r8. `updateRoofHeight` and its trace are not needed.
4. `const` on the parameter of the helper matters: with it `!flag` on a loaded bool becomes an `eors`, and the extra constant keeps the address of the temporary inside the loop over the vehicles.

Remaining differences of attempt 57:

- **Box edges of the car roof part** (0x8a8 to 0x8f0). Three values have the same spill cost (48): `box.MinEdge.X`, `box.MinEdge.Y` and `carBox.MaxEdge.Y`. Retail spills the last one, ours the first one. Allocnos
  are numbered from the end of each block, and the lowest number is coloured last. Retail's order fits if the first compare of the box test is not in the block that loads the boxes, for example because the return
  label of an inlined copy constructor ends that block. This is derived from the dump and was not compiled.
- The registers at 0x912 to 0x91c are one step further in the rotation; probably a result of the spill above.
- 0x938: retail `cmp r3, sb`, ours `cmp sb, r3`. The direct test of attempt 54 had retail's order, so the SSA versions inside the helper decide.
- **First part of the pair loop**: the margin (r9 in retail, sl here) and the block at 0xa9e. For the first time one set of frequencies gives both, with retail's order of all blocks in the simulator and the
  pointer coloured before the margin (block numbers of attempt 57): block 12 (distance and `isVehicle`) at 10 to 25 (20 now), block 15 (test of `flagC`) at 110 to 170 (38 now), 29 percent for `MaxEdge.Z > m_minHeight`, and
  29 or 39 percent for the edge from `Max - margin < Min` to `distance >= 0` (50 now). The other estimates can stay. The statement of round 46 that no such set exists was wrong.
  Block 12 takes the frequency of the first edge into the flag of the water test (15 percent of 132), block 15 keeps the value from before the threading (132 * .29). So the estimate for "not water" has to be
  above about 80 percent with today's two `flagB` tests, or `!flagB` has 29 percent and "not water" 72 percent or more.

Next step: a source form for the first part that gives block 15 a frequency of 110 to 170 while block 12 stays at 10 to 25; the simulator scripts are described above. Then the box edges with a copy constructor of
the box, and the comparison in `isOnRoofOf` with exchanged operands.

Tools checked: aligned listing, call targets (94 of 94 for attempt 57), profile, inline, invariant motion, block order and allocation dumps, block order simulator (`bbro_zero.py`; it reproduces attempts 54 to 57). No
linked run was made, because no form matches. Inferred: `PairTrace`, `marginOf`, `isWaterSegment`, the repeated `flagB` tests, `inWater`, `character` and `isOnRoofOf`.
