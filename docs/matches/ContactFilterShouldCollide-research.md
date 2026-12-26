# ContactFilter::ShouldCollide (`_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_`, 0x2a731c, 2884 B)

## Update 2026-12-26: matched (r51-w4, attempt 67)

The function is exact in the linked `tu-physic-attributes` unit, and all 97 selected symbols of the unit are exact. One attempt was used in this visit, 67 in total.
It was an uncredited open extra before; it is now a selection.

Attempt 64 was rebuilt unchanged on the current file first: 2876 bytes, 218 marked lines, the same listing as in round 50.

| Attempt | Form | Bytes | Marked lines |
|---|---|---|---|
| **67** | as 64; `setsHeightLimit` returns an int that is compared with 1, and the `if` in both halves has an `else` that holds only a prefetch | 2884 | 0 |

**The last cause.** The simulator, with exact frequencies for the two height bodies, gives retail's order for every height test between 26.9 and 28.1 percent.
A comparison with a constant has 28 percent, but the calls in the arm add the call estimate (29) and give 13.7. The other arm did not hold a call. With a call there, that arm adds 71 percent, the two call
estimates cancel, and 28.0 is left. Predicted: 28 percent, 11 for the `flagC` test, 5 and 6 for its two arms, and retail's complete order. All of this came out.

Other places where the simulator accepts a change, for a function with the same problem: the first arm of the `flagC` test at 3, 4 or 5 with both edges still at 50 percent; the whole first half at 0.93 to 0.966; everything
behind the null tests at 0.962 to 0.968. No natural source was found for any of them. Direct forms of the condition give 36.25, 40.3, 42.5 or 45.6 percent, and 29 as soon as an inline call puts the result into one flag.

**What could be removed after the match** (the unit's functions stay the same): the template argument of `setsHeightLimit`; the written-out water test, now the matched `isWaterSegment`; `const` on `character` and `vehicle`.

**Inferred source.** Each statement was removed or replaced alone, and the object was compared:

| Inferred | Without it: bytes (retail 2884) |
|---|---|
| prefetch in the failing filter test | 2856 |
| prefetch behind the filter test | 2852 |
| prefetch behind the first null test | 2876 |
| prefetch at the end; also with early returns for the null tests | 2884, other code |
| prefetch in the sensor test | 2888 |
| prefetch in the first, second carrier test | 2880, 2876 |
| prefetch in the margin of the first, second half | 2884, other code |
| prefetch in the `else` of the height test, first, second half | 2876; 2884, other code |
| comparison of the height test with 1 (a plain bool, prefetch in the `else` kept) | 2876 |
| null test of `character` in `PairTest` | 2892 |
| `Side` in `PairTest` | 2884, other code |
| second `if (character && vehicle)` | 2884, other code |
| `character` and `vehicle` as copies of the locals that `PairTest` fills | 2892 |
| local `current` | 2880 |
| boxes from six floats instead of two vectors | 2868 |

`PairMargin<int>::of`, which the matched `UpdateManagedBroadPhase` uses for the margin, gives 2840 bytes here. These statements reproduce retail's bytes but are not evidence of the original source.
The prefetches leave no code. The helpers `PairTest`, `setsHeightLimit`, `ignoresOwner` and `filtersMatch` are inferred too.

Shared declaration: `aabbox3d` has a constructor from six floats. No other function of the unit changed.

The text below is the history of the unmatched forms. The patch that it names was removed after the match.

Inactive source for `_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_` (0x2a731c, 2884 bytes).
No credit. The body is complete: it makes the same calls, the same number of times, as retail.
Form 5 compiles to 2860 bytes, 1312 listing lines against 1331; 1545 lines of the
normalised diff differ (attempt 4: 1584), mostly registers, stack slots and branch distances.

## Attempts 1 to 5 (8 in total, see round 32)

1. Whole body, filter words as direct members of b2Shape, list pointer in a local: group and
   mask were tested with one word load.
2. A two-byte aligned b2FilterData struct (separate halfword tests as in retail), the
   static-first branch written first (stack slots of the position results in retail order), the
   list pointer read again for `push_back`.
3. Hint on the first mask test, search loop separate from the found case: the search loop is
   rotated (2097 differing lines).
4. STLport iterator comparison with a by-value `const_iterator`, the found case inside the
   loop, a hint on the group 999 test (1788 differing lines when it was made; 1584 with the
   current comparison script).
5. **Kept:** no hints; the category test as nested `if`s with a separate mask result; the found
   case leaves the loop and shares the final `return overlap && !ignored`.

## Findings

- Filter +0x22 (category, mask, group); group 999 on either side always passes the category test.
- Pair flags: +56 height overlap, +57 no lower limit (-999999), +58 bounded on both sides.
- A segment of type 10 (water) and a bounded pair with a segment skip the height limits.
- The second flag of each half is `isVehicle && type == 6 && top == 999999.0f` as one bool
  expression; the first one is set with an `if`.

## Remaining differences

Form 5 was merged into the current source again and compiled unchanged: 2860 bytes, and every
other function of the unit keeps its object code. A count of all instructions with registers
masked shows the same calls and memory accesses in both. What is left over are register copies,
branches, stack accesses and offsets, and the duplicated or missing instructions listed below.
The sixth attempt is unused, because no prediction explains all differences.

Block order and shape:

- Retail goes from a zero first mask test straight to the group 999 test (0x2a7374), which
  falls into the epilogue. The second mask test is out of line at 0x2a73aa. Ours goes on to the
  second mask test. The profile dump of form 5 has no heuristic for the mask tests (50% each),
  so retail's estimates at the top must differ; which source form gives them is not known.
- Retail has the comparison of the two group words twice, once after each zero category test
  (0x2a7362 and 0x2a739c). Ours has it once and jumps back to it.
- Retail sets the result to 0 in separate places: before the compare of the second 999 test
  (0x2a7382), after each carrier test (0x2a77be, 0x2a7978) and once for the empty filters, the
  state flag and the enter flags (0x2a7504). Ours has one place for all of them, directly in
  front of the epilogue. Why these blocks were not merged in retail is not known.
- The cold blocks from 0x2a7706 on come in a different order. This follows from the block
  frequencies; it was not traced block by block.
- The second found case lacks the zero extension of the overlap result (0x2a778c).

Registers and frame:

- Retail: first shape r4, second shape r5, second info r6, GOT base r7. Ours: GOT base r4,
  then r5, r6 and r7. The GOT base has a lower allocation priority in retail. Lower block
  frequencies around its uses would do that, but this was not shown.
- Retail spills the upper height of the second object (sp+20) and keeps the overlap result in
  fp; ours keeps the height in fp and the overlap in r9. Retail keeps the address of the Box2D
  bounds in r9; ours spills it (sp+32). The frame is 428 bytes against 420.
- The address `&body->xf` is formed before the vtable slot is loaded here, after it in retail.

Ruled out:

- Live range shrinking (`128t.lrs`) skips all 55 regions of form 5. One region, the block with
  the eight bounds computations, has 39 statements, exactly the limit at which it is still
  skipped. One more statement in that block could turn the pass on, so a new form has to be
  checked for this.
- The matched West Coast Hustle counterpart gets a similar top layout from `__builtin_prefetch`
  used as a profile hint. That is not ordinary source and is not proposed here.

## Next hypothesis

A natural form of the category test that compares the groups separately for each zero
category and returns false separately for the group 999 test. It has to explain the register
order and the frame size as well before the last attempt is worth using.

Free recheck 2026-12-25 (not counted): `ContactFilterShouldCollide.cpp` in today's `tu-physic-attributes`: 2860/2884 bytes, 2360 differing bytes.

Round 29, 2026-12-25: not compiled. No form is predicted to explain all differences, so the sixth attempt
stays unused (5 of 6). Parked.

Round 30, 2026-12-25: no attempt used (5 in total). The beginning of the retail listing was compared with the saved
source: retail repeats the group comparison after each zero category and sets the zero result on
each edge. No new form was justified by this, and no dumps were made.

## Round 32, 2026-12-25: three attempts, 8 in total, parked

The saved form 5 was first merged into the current unit and rebuilt unchanged with dumps:
2860 bytes, 2360 differing bytes, 1425 lines in the aligned listing. The block order pass was
replayed with a simulator that reproduces the order of our own dump, and its input frequencies
were varied until the retail order appeared.

| Total | Form | Bytes | Differing | Aligned lines |
|---|---|---|---|---|
| 6 | category test as one direct condition without a result variable; `if (character && vehicle)` | 2844 | 2355 | 1503 |
| 7 | form 6 with `!hasFilter(first) \|\| !hasFilter(second)` (each `!= 0 \|\|`) | 2884 | 2372 | 1503 |
| 8 | form 6 with `isEmptyFilter(first) \|\| isEmptyFilter(second)`, and the four heights kept in two default constructed `aabbox3df` declared after the null tests | 2848 | 2362 | 1505 |

The size of form 7 equals retail by accident. Form 5 stays the saved source, because no form
reduces the aligned difference. The following changes of form 6 are confirmed to be nearer to
retail and belong in the next form:

- The direct condition sends a zero first mask test to the group 999 test, moves the second mask
  test out of line and moves the `overlap = 1` block out of line (retail +0x3bc).
- `if (character && vehicle)` tests the vehicle first, as retail does at +0x232.

Causes that remain, from the simulator and the dumps:

- The edge from the first to the second mask test needs a probability below 50% (39% and 29%
  both work, 50% does not).
- The edge from the null test of the first info to the second one has to be near 78%, not 89.9%,
  and the same holds after the second null test. 78.35% is what GCC gives for a pointer null
  test with an early return when the following block also contains a call with side effects.
  With these three values the simulator gives the first 49 blocks of retail in order.
  The matched West Coast Hustle counterpart needs a `__builtin_prefetch` in these same three
  places. So the original source very probably had calls there that were still calls when the
  branches were predicted and that left no code. Which functions they were is not known.
- Default constructors of `aabbox3df` are not these calls: they are inlined before the
  prediction pass and only leave a label (form 8).
- The zero result of the second 999 test (+0x68) is set before the compare. If-conversion does
  that only for a block with a single predecessor, so in retail this `return false` had its own
  block. Ours shares one block with all other `return false` statements. In generic test
  functions a different spelling of zero (`false`, `0`, a returned variable) does not separate
  them; a return that leaves the scope of an object with a destructor does.
- Registers (GOT base r7 in retail) and the frame (428 against 420) follow from the
  frequencies above and were not reached by any form.

Next step: find a member or helper with side effects that is called in all three places and
expands to nothing. Without it, another rearrangement of the conditions is not worth an attempt.

Call targets (round 32, `callees.py` on the saved form): 88 of 88, no difference.

## Round 34, 2026-12-25: one attempt, 9 in total, parked

Form 7 of round 32 was compiled again (2884 bytes, still not matched). It now stands in
`src/game/world/PhysicAttributes.cpp` as an uncredited open extra, because its compiled size equals
retail and `ContactListener::Add` (matched, `docs/matches/ContactListenerAdd-research.md`) needs its
vtable in the read-only data of the unit. **A later form that is put in the unit must compile to
2884 bytes, or `Add` loses its verification.** The source of form 5 is in the history at `d1292551`
(`nonmatching/world/ContactFilterShouldCollide.cpp`).

Block order of the dumps of forms 5 and 7, replayed with changed branch estimates (no compile):

- Retail puts the three tests of the second filter directly after those of the first. This needs the
  separate `isEmptyFilter` tests of forms 5, 6 and 8, and an estimate of about 39% on the last test of
  each filter. With 50%, or with the `!hasFilter || !hasFilter` test of form 7, the order leaves
  retail at block index 3.
- About 7000 combinations of estimates and frequencies for the first fifteen blocks, and 192
  combinations whose frequencies add up, did not give the retail order. The best one agrees for 14
  blocks. In all of them the first null test follows directly after the second group comparison,
  while retail places the second mask test there. Changed estimates alone therefore do not explain
  the order; the shape of the category test in the source is still different.
- This is narrower than the statement of round 32 that three estimates give the first 49 blocks:
  that result kept the inconsistent frequencies of the dump.

Tools checked: aligned listing, call targets, block order simulator, tree profile dump, live range
shrinking dump. None of them names a source form. Next step: find a category test that repeats the
group comparison after each zero category before the block order pass, and not as a copy made by it.

## Round 35, 2026-12-25 (r35-w7): no attempt used (9 in total), parked

The form in the unit was rebuilt unchanged: 2884 bytes, 2372 different, 1232 marked lines. It keeps its size also with the open forms of
`UpdateManagedBroadPhase`, `FillPointsFromZone` and `AddCollisionShapes` in the unit.

Tools checked: aligned listing (the first difference after the frame size is still the category test at +0x24), call targets (88 of 88). The simulator was
not run again, because round 34 showed that changed estimates alone do not give the order of the first blocks. `UpdateManagedBroadPhase` needs a call
that vanishes after the prediction pass, as this function does; the call has not been identified in either.

## Round 36, 2026-12-25 (r36-w2): six attempts, 15 in total, parked at the limit of the visit

Form 7 was rebuilt unchanged: 2884 bytes, 2372 different, 1232 marked lines.

| Total | Change | Bytes | Different | Marked |
|---|---|---|---|---|
| 10 | category test in a static function `filtersCollide`; `isEmptyFilter` tests | 2880 | 2376 | 1183 |
| 11 | as 10, `(first == 0 \|\| second == 0) && same group` as one condition | 2868 | 2365 | 1181 |
| 12 | as 11, empty filters in two `if`s; second mask test in a `return` behind the first | 2856 | 2339 | 981 |
| 13 | as 12, mask tests in a small inline predicate, empty filters compared directly | 2812 | 2338 | 1079 |
| 14 | category and mask tests in a static function `filtersMatch`, the 999 tests in the caller; filters through references | 2840 | 2339 | 1231 |
| 15 (**patch**) | as 14, the character, vehicle and carrier tests in a static function `ignoresOwner` | 2852 | 2315 | 1187 |

Attempt 12 has the lowest count of marked lines, but its block order at the start is wrong. Attempt 15 is kept because its estimates and the order of the first
blocks are retail's; the count rises through later blocks that moved.

**What the calls that vanish are.** A static function that is not declared `inline` and has one caller is inlined only after the branches are predicted. Until then it is a
call. With `ignoresOwner` behind the second null test, that test gets 22 percent. This is the value of 21.65 that round 32 derived from the retail order.

Causes confirmed by the dumps and the listing:

- The first mask test needs 39 percent for the second one. `if (mask test) return (second mask test) != 0;` gives it, but only when the function that holds it is inlined
  late. An early inlined predicate loses the estimate (attempt 13), and a `return` with `||` puts it behind the second test (attempt 12).
- `if (category && group && mask all zero) return false;` in the function itself gives 39 percent for the last test. With the predicate `isEmptyFilter` it stays 50.
  The filters must be read through references; otherwise GCC reads group and mask as one word (attempt 13).
- The group comparison appears twice in retail because the block order pass copies it. One comparison in the source is enough. This corrects round 34.

Remaining differences of attempt 15 in the first part:

1. The second mask test and the second copy of the group comparison (retail 0x7c to 0x92) stand further back.
2. Retail sets the result to 0 before the compare of the second 999 test (0x66) and has separate zero results for the carrier tests. Ours shares one.
3. The frame is 420 bytes against 428, and retail spills the upper height of the second object (0x15c).

Next step: start from the patch. Find what separates the zero results. Then look at the live ranges of the heights and bounds, which decide the frame.
The function names and the split into functions are inferred.

## Round 37, 2026-12-26 (r37-w2): five attempts, 20 in total, parked

Attempt 15 was rebuilt unchanged with dumps: 2852 bytes, 2315 different, 1187 marked lines.

| Total | Change | Bytes | Different | Marked |
|---|---|---|---|---|
| 16 | as 15, the mesh pointer declared at the start and assigned at its old place | 2852 | 2315 | 1187 |
| 17 | all filter tests in `filtersCollide` with early returns; category and mask tests in `filtersMatch` as an `extern template` with a repeated mask test | 2892 | 2374 | 1111 |
| 18 (**patch**) | filter tests as one `collide` condition in the function; `__builtin_prefetch` before the second mask test and after the first null test; `ignoresOwner` as in 15 | 2844 | 2360 | 1161 |
| 19 | as 18, the second 999 test assigned to `collide`, then `return collide` | 2856 | 2323 | 1141 |
| 20 | as 18, the condition in a scope with an object that has an empty destructor | 2844 | 2357 | 1157 |

**Remaining difference 1 of round 36 is solved.** The simulator, run on the dumps of attempt 15 with consistent frequencies, gives the order of retail's first
blocks only if the edge from the first mask test to the second has about 29 or 39 percent. The other estimates then have to be near those of attempt 18
(28 for the group comparison, 72 for each 999 test). In attempt 18 the prefetch gives that edge 29 percent, and the second category test,
the copy of the group comparison and the second mask test stand where retail has them (+0x7c to +0x92). The matched West Coast Hustle function needs prefetches in
the same places. They are artificial: they stand for calls that vanish after the prediction, and the original calls are still not known.

Other results:

- `filtersMatch` as a plain static function with one caller is small enough to be inlined early, in attempt 15 too. As an `extern template` it needs a body above
  the cost of the call; the repeated mask test is enough. The static `filtersCollide` around it was still inlined early and lost its early return estimates.
- A call in the block after the second category test changes the estimate of the second empty filter test to 71 percent and breaks the order there (attempt 17).

Remaining differences of attempt 18:

1. The zero result of the second 999 test. Retail sets it before the compare (+0x66), so its block had one predecessor. Ours is shared with the empty filter tests.
   `return collide`, a mesh pointer with a wider scope and an object with an empty destructor do not separate them.
2. The frame is 420 bytes against 428 and the GOT base is in r6 instead of r7. Attempt 17 had the GOT base in r7.
3. The blocks after +0x3f0: retail tests the vehicle and walks the pairs for the second arrangement earlier than ours.

Tools checked: call targets (88 of 88 in attempt 18), aligned listing, profile dump, inline dump, block order simulator. The simulator explains only the order; it does
not name a source form for points 1 and 2. The sixth attempt stays unused, because no form was predicted to change them.

Next step: start from the patch and replay the blocks after +0x3f0 in the simulator in the same way. Then look for the source of point 1.

## Round 38, 2026-12-26 (r38-w6): no attempt, 20 in total

Only the open form in the unit was measured, inside objects built for `ContactListener::Persist`: 2884 bytes, 2372 different, as before. The patch was not rebuilt.

Two methods from that function may help here. Retail's spill slots can be turned into block frequencies with a simulator, which could explain the frame of 428 bytes, and an object with
an empty constructor in front of a block keeps the block's frequency from the prediction. See round 38 in `ContactListenerPersist.md`.

## Round 40, 2026-12-26 (r40-w3): four attempts, 24 in total, parked

Attempt 18 was rebuilt unchanged with dumps (2844 bytes). The marked lines come from a script of this visit (exact text, and text without register numbers and stack offsets), and the different bytes are counted
before relocation. Neither can be compared with older rounds.

| Total | Form | Bytes | Different, before relocation | Marked, exact | Marked, masked |
|---|---|---|---|---|---|
| 18 | rebuilt for comparison | 2844 | 2778 | 1205 | 1196 |
| 21 | as 18, `if (!collide) { __builtin_prefetch(first + 1); return false; }` | 2852 | 2735 | 1206 | 1181 |
| 22 | as 21, the tests of `ignoresOwner` in the function itself, with a prefetch behind the second null test | 2856 | 2735 | 1236 | 1262 |
| 23 (**patch**) | as 21, an object with an empty constructor and a prefetch directly behind the filter test | 2848 | 2470 | 1202 | 1168 |
| 24 | as 23, `if (sensor \|\| (info1->owner && info2->owner)) return overlap && !ignored;` in front of the static geometry part | 2864 | 2580 | 1140 | 902 |

**The separate zero results are solved.** This was point 1 of round 37.

- With a prefetch in the block of this `return false`, the block gets its own zero result, which is then set before the compare of the second 999 test (+0x66), as in retail. The probable reason is that GCC
  joins equal results of several edges when it leaves SSA form, but not those of blocks that hold more statements. That was not checked in the source of GCC; the effect is in the object code.
- The other zero block is then a block of its own for the block order pass, and the pass copies it behind the two carrier tests (retail 0x4a2 and 0x65c). The simulator predicted this before the compile.
- The GOT base moves to r7 and the result to r6, as in retail.

**The order up to the end of the function's common exit is solved.** Retail needs the block behind the filter test to be more frequent than the shared zero block and to stay below 50 percent of the
entry. In attempts 18, 21 and 22 that block has only 933 of 10000 left, because GCC merges it with the copy that jump threading made. The label of an empty constructor prevents the merge, and the block keeps 4968.
Attempt 23 has the predicted order: the first 49 blocks agree with retail, against 11 in attempt 18.

Remaining differences of attempt 23:

1. The static geometry part (the eight bounds) has frequency 193, against 1861 for the overlap test. Two independent facts ask for more. The simulator gives far fewer inversions with a factor of about 3
   (and 20 to 30 percent for the arm where the first object has no owner). And retail keeps the address of the bounds in r9 and the overlap in fp, and spills the upper height of the second object; the allocation
   priorities of attempt 23 (62 for the address, 266 for the overlap) need a factor above 4 for that. So the test "one of the two has no owner" has about 40 to 50 percent in retail, not 15.
   The frame of 428 bytes was not simulated.
2. Attempt 24 tried an early return for this and does not raise the frequency: the return of an expression gets no early return estimate. It has the lowest count of masked lines, but it makes a second copy of the final test
   that retail does not have, so it is not kept.
3. The second type test of the first shape (block 68 of the dump, frequency 479) has to pass the limit of 500, so all frequencies behind the filter test are about 5 percent higher in retail.

The prefetches and the empty object are artificial. They stand for calls that vanish after the prediction, and what they were in the original source is not known.

Tools checked: call targets (88 of 88), aligned listing, profile dump, block order simulator, allocation dump (priorities and spill slots). Two attempts of the visit stay unused, because no form was predicted to give
40 to 50 percent for the owner test of point 1. Next step: find that form. It should also fix the registers of the bounds.

## Round 42, 2026-12-26 (r42-w5): five attempts, 29 in total, parked

The rebuild of attempt 23 gave the known 2848 bytes and 1202 marked lines. The masked count of this visit comes from another script than the one of round 40, so only the rows of this table compare with each other.

| Total | Form | Bytes | Marked, exact | Marked, masked |
|---|---|---|---|---|
| 25 | as 23, one joined flag `isStatic = !sensor && (!info1->owner \|\| !info2->owner)` | 2844 | 1216 | 1053 |
| 26 | as 25, an inline helper for each half of the sensor test, a function template for "character and vehicle" that takes the owners, prefetches in the arms of `usesEnterFlags` and the two carrier tests | 2836 | 1514 | 1342 |
| 27 | as 25 with the prefetches of 26; the character and vehicle helper is a member of an extern class template | 2824 | 1339 | 1162 |
| 28 | as 27, the helper takes the `PhysicsBodyData` pointers and reads the owners itself | 2836 | 1250 | 1087 |
| 29 (**patch**) | as 28, a prefetch in front of the second sensor test and one in its failing arm | 2832 | 1238 | 1076 |

No attempt has fewer marked lines than attempt 23. Attempt 29 is kept because its block order is the nearest to the simulated target, not because its bytes are nearer.

**The cold static part (point 1 of round 40) is explained.** Retail's order needs frequency 540 for the block of the bounds, which is 29 percent of the 1861 of the overlap test. That is the estimate of a branch
to a block that starts with a call. It appears when the sensor test and the owner tests are joined in one flag. All attempts since 25 have exactly 540 in the dump.
The overlap then also stays in fp, as in retail. The address of the bounds in r9 is not solved.

**Estimates that retail's order needs, from the simulator** (blocks of attempt 25). "Reached" means seen in the dump of attempt 29.

| Test | Needed | Reached |
|---|---|---|
| first object is a character, then the vehicle test | about 39 percent (36 to 45) | yes, with a helper that GCC inlines after the prediction |
| the vehicle test behind it | 45 to 56, 61 is marginal | 61 |
| `!driver`, then `usesEnterFlags` | 4 to 10 | yes, 7 |
| type 19, then the carrier test (both) | 13.7 | yes |
| second type test of the first shape | frequency 500 or more | yes, 501 |
| `flagB` clear (both halves) | 55 to 61 | no, 50 |
| margin by `isVehicle` (both halves) | 13.7 to 20 | no, 50 |

The estimates of the pair part are uncertain. The frequencies there are very small, and in 2700 simulated combinations with equal estimates in both halves the best one still misses 13 of retail's block pairs.
No combination, equal or not, gave the complete order: the pairs around the shared `return true` of the carrier tests and the last part of `ignoresOwner` stay wrong.

Findings about the compiler:

- A static member of an extern class template was not inlined early here, while the function template of attempt 26 was. Only the late one gives the "early return" estimate to the tests inside it.
- A helper that takes the owners makes GCC join their loads. Retail reads each owner again, so the helper must take the `PhysicsBodyData` pointers.
- An inline helper for each half of the sensor test gives a joined result with a stale frequency (349 instead of the 500 needed), so the test must stay one expression.

Remaining differences of attempt 29: the frame is 420 bytes against 428; at +0x5a to +0x64 and from +0x94 the reload registers rotate differently (retail r6, r0; ours r0, r1); the pair part has another order.

Artificial source in the patch: the prefetches and the empty object. They make no code, and what they stand for in the original source is not known.

Tools checked: call targets (88 of 88), aligned listing, profile dump, block order simulator. One attempt of the visit stays unused, because no simulated form gives retail's order. Next step: find the source of the
pair part's estimates, probably one helper for both halves that GCC inlines late, and simulate it before a compile. Then look at the two missing stack slots.

## Round 43, 2026-12-26 (r43-w6): six attempts, 35 in total, parked

The rebuild of attempt 29 gave the known 2832 bytes, 1238 marked lines and 1076 masked lines. All rows come from the same script.

| Total | Form | Bytes | Marked, exact | Marked, masked |
|---|---|---|---|---|
| 30 | as 29; `if (!info1->owner) return false;`, the carrier tests as one condition each, the second sensor prefetch removed, a class template with two members for the height test and the margin | 2794 | 1084 | 916 |
| 31 | as 30, function templates for the height test (`flagB` first) and the margin | 2840 | 1065 | 892 |
| 32 | as 29; one prefetch in front of a joined `m_collision` condition, joined carrier tests, the `flagB` test as a conditional expression, the margin as `if`/`else` with a prefetch | 2892 | 977 | 809 |
| 33 | as 32, the height test as a function template that tests `!pair.flagB` first; both owners are read from the info objects each time instead of through two locals | 2860 | 693 | 526 |
| 34 | as 33, the character and vehicle helper fills two references; the pair is not const; the whole height update as one function template per half | 2864 | 716 | 550 |
| 35 (**patch**) | as 34 without the height update function; the helper's second copy assigns the vehicle before the character | 2860 | 680 | 511 |

**The pair part is mostly explained.**

- `flagB` does not need 55 to 61 percent. At 50 percent GCC lays out the block that follows in the source, so the clear case has to come first: `if (!pair.flagB) { ... } return !segment;`. With a const pair GCC keeps the
  negation as a value (`eors`), so the pair must not be const.
- The arm behind the height test has 29 percent, as a branch to a call. The margin has 29 percent too.
- As a conditional expression in the `if` itself, the test is computed as a value with `rsbs`/`adcs`. Retail does not do that.

**Operand order of three compares, and what it says about the source.**

- `cmp r2, fp` (carrier against second owner, +0x49c) needs `info1->owner->carrier == info2->owner`, with the owners read again from the info objects.
- `cmp r0, r3` (vehicle of the character against the vehicle, +0x250) needs a vehicle variable that gets its register name after the inlining. That is the case when a helper fills it through a reference. The same form
  puts the two assignment blocks in their natural place, which the reload registers of retail ask for as well.
- Retail reads the owner of the first info object first in both assignment blocks (+0x224 and +0x63c). The patch does this with a test of the template argument. How the original source did it is not known.

**Retail's order list was corrected.** Retail has four separate blocks that read both owners again: +0xd2, +0x26e, +0x660 and +0x6a8. Ours merges some of them, because their registers are equal. On the graph of attempt 33 the
simulator misses 19 block pairs of retail's order. With retail's four blocks and frequencies 5 and 6 for the two arms of the `flagC` test in the half without a first owner, 12 pairs are left. Attempts 34 and 35 were not simulated.

Remaining differences of attempt 35:

1. The reload registers from +0x5a. GCC hands them out in rotation (r0, r1, r2, r3, r6) in the order of the blocks before the reordering. Retail is one step behind ours: r6, r0 at +0x5a and +0x62, r3 at +0x98, r1 at +0xac.
   So retail had another number of reloads in front of these places, and the additional ones left no code. What they were is not known. Most register differences up to +0x230 probably follow from this, and some of the merged blocks too.
2. The `m_collision` and `driver` tests share one block for the failing case in retail (+0x26e). Retail also keeps the vehicle in r2 from +0x254 to +0x260, so no other block stood between the two tests. Ours has one block for each test.
3. The `flagC` arms in the half without a first owner have frequencies 6 and 6. Retail needs 5 and 6, so the block in front has 11 instead of 12. A total that is 2 to 5 percent lower for the static part would do.
   A height function per half (attempt 34) got 39 percent instead of 29, because a void function that ends behind the `if` gets the early return estimate, and it also moves the vectors to other stack places. It is not the answer.
4. The frame is 420 bytes against 428. Retail keeps the last bound of the second box in r9 and the `flying` value of each half in a byte on the stack; ours does the opposite. Retail also has other slots for `floating` and `flying`
   in the two halves (0x30/0x50 and 0x50/0x54); ours shares them. The spill order in the allocation dump decides this. It was not simulated.

Artificial source in the patch: the prefetches, the empty object, and the test of the template argument in the character and vehicle helper. The helpers `PairTest` and `setsHeightLimit` and the flag `isStatic` are inferred.

The simulator `bbro_fixed.py` drops edges that the dump prints without a percentage (probability 0). With a corrected parser it gives the real order for all 67 functions of this unit, this function included.

Tools checked: call targets (88 of 88, no difference), aligned listing, profile dump, block order simulator, allocation and reload dump. All six attempts of the visit are used. Next step: find the reloads that vanish in front of
+0x5a and between +0x64 and +0x98, because the registers and the merged blocks depend on them. Then point 2, then point 3.

## Round 45, 2026-12-26 (r45-w4): attempts 36 to 40, parked

The dumps of attempt 35 from round 43 were used again without a rebuild. All rows come from the same script. The last column is a second script that aligns by structure and masks registers and slots.

| Total | Form | Bytes | Marked, exact | Marked, masked | Structural |
|---|---|---|---|---|---|
| 35 | saved form of round 43 | 2860 | 680 | 511 | 388 |
| 36 | the filter test as an inline helper `filtersMatch` with a bool result, joined with the two tests of group 999 in one flag; no prefetch and no empty object at the top | 2860 | 788 | 574 | 428 |
| 37 | as 36 with the empty object, `prefetch(first)` and `prefetch(first + 1)` | 2860 | 668 | 511 | 388 |
| 38 | as 37 without the empty object | 2860 | 671 | 521 | 390 |
| 39 | as 38; the sensor and static tests as one condition, without the two flags and without the sensor prefetch | 2860 | 651 | 494 | 430 |
| 40 (**patch**) | as 39 with the prefetch in front of the second sensor test | 2856 | 630 | 476 | 410 |

By the structural count attempts 35 and 37 are better than 40, because blocks from about +0x25e on stand in another order in 39 and 40. The patch holds 40 for its lower exact and masked counts and its more natural source.

**Confirmed causes.**

- Registers at +0x5a (point 1 of round 43): the first test of group 999 has to stand at the end of the insn chain before the blocks are reordered. The bool helper gives a flag, the jumps are threaded, and the copy for "false" is made at the
  end and joined with the first group test. Reload then gives r6 and r0 as retail. The prefetch in front of the second mask test is no longer needed.
- Registers at +0x94: an allocation order, not the rotation. The block that reads the second info object needs more than twice the frequency of the first body block. Without the empty object that is the case, so the object is not needed.
- `prefetch(first + 1)` in the failing return is still needed: it keeps that zero result apart from the others (+0x66). `prefetch(first)` gives the body its 61 percent.
- The flags `sensor` and `isStatic` are not needed. The natural joined condition gives a lower count.
- Reload hands out spill registers in the order r0, r1, r2, r3, r6. An insn that reloads ip starts the rotation again at r0. Live registers and outputs are left out.

**What is left.**

1. Block order. From +0x25e retail has a short forward branch to a failing block, ours has a branch around a jump to a block at the end. The small blocks at +0x27a and +0x280 are swapped: two equal frequencies (650 in the dump of attempt 38) in the
   simulator, where a difference of 1 decides. Several other blocks from +0x48e on also stand elsewhere.
2. The failing blocks of `m_collision` and `driver` (+0x26e). Retail's two blocks both have the registers r3 and r0, so they are merged. Ours differ by one step. Retail therefore has one more reload (r1) between the first block and the load of
   `driver`, or the block at +0xd2 stands elsewhere in the chain. No source form is known for either.
3. +0x1b2: retail loads the first owner with r1, ours with r0 (the same rotation, one step).
4. The frame. Retail keeps the last bound of the second box in r9 and the `flying` values in stack bytes, and has separate slots for `floating` and `flying` per half. The cause is not known. In the allocation dump the
   eight bounds have equal costs, so the order of the spill candidates decides.
5. The `flagC` arms (5 and 6 against 6 and 6) were not examined.

Artificial source in the patch: the prefetches (`first + 1`, `first`, `info1`, in front of the second sensor test, `vehicle`, the two carrier tests, the two margin arms) and the test of the template argument `Side`. Inferred: the helpers
`filtersMatch`, `PairTest`, `setsHeightLimit` and `ignoresOwner`. Gone since attempt 35: the prefetch at the mask test, the empty object, and the flags `sensor` and `isStatic`.

The old patch was made against an older version of the file. The new one is merged onto the current file, and the rebuild of the merged file gave the same listing as attempt 40.

Tools checked: call targets (88 of 88), aligned and structural listing, block order simulator, allocation and reload dumps. One of the six attempts of the visit is unused, because no further form is predicted by the dumps.
Next step: simulate the reload sequence for point 2, starting from the graph of attempt 40, then the spill order for point 4.

## Round 46, 2026-12-26 (r46-w2): attempts 41 to 45, parked

Attempt 40 was rebuilt with dumps from the current file plus the patch: 2856 bytes, 630 / 476 / 410, as recorded. The simulator gives its real order. The columns are those of round 45.

| Total | Form (each one is attempt 40 with the change named here) | Bytes | Marked, exact | Marked, masked | Structural |
|---|---|---|---|---|---|
| 41 | helpers `isCarriedBy` and `blocksEntry` (one joined expression) instead of the two carrier prefetches and the vehicle prefetch | 2872 | 937 | 808 | 459 |
| 42 | helper `canBeEntered` with separate returns instead of the vehicle prefetch; and `goto done` instead of the `found` flag in both search loops | 2876 | 1207 | 1078 | 668 |
| 43 | the two type tests of `PairTest` as `if (a && b) { ...; return true; } return false;`; and a helper `hasCollision` with a null test (vehicle prefetch kept) | 2860 | 1172 | 1035 | 587 |
| 44 | the two type tests as `if (!a \|\| !b) return false;` | 2844 | 1165 | 1006 | 578 |
| 45 | the first type test as an early return, the second as `if (b) { ...; return true; } return false;` | 2856 | 630 | 476 | 410 |

Attempt 45 gives the same object file as attempt 40. Attempts 42 and 43 each changed two things, so their totals say nothing about one change alone. The patch stays at attempt 40.

**What the forms showed.**

- `isCarriedBy` is inlined before the estimates are made. Its test gets 28 percent instead of the 14 percent that is needed, so it cannot replace the carrier prefetches. Enter flags in a returned expression become values with `eors`.
- A helper that is inlined late can replace the vehicle prefetch: both tests keep 85/15 with `canBeEntered` if the enter flags stay outside as statements. It was only compiled together with the `goto`, so it should be tried alone. It does not change the
  registers of the two failing blocks (r3, r0 and r1, with r2, r3 behind them).
- A null test in front of `m_collision` (attempt 43) does not give the missing reload either.
- Joined type tests (43 and 44) give the second call 29 percent instead of 39. The second test of the first arrangement then moves from +0x218 to about +0x356. Retail needs the 39 percent of two early returns.

**Reload rotation around +0x26e (from the dumps and retail's registers; no match proves it).**

- The blocks that read both owners again are made by RTL gcse, each behind its source block in the insn chain. Low spill registers rotate through r0 to r3. Registers that the insn sets or uses are skipped, and an insn that reloads ip starts again at r0.
- Retail has r1 in the second `isVehicle` block (+0x630). That follows if the block at +0xd2 is not behind the `isCharacter` test but near the end of the chain, where jump threading in vrp1 puts its copies. In attempt 40 this join is threaded only in dom1.
- Attempt 43 agrees: there the failing block is at the end of the chain (block 193), and the second `isVehicle` block has r1, then r2, r3 and r0, as retail. It loses the 39 percent, however. So the form that is needed has the estimates of 40 and the copy of 43.
- One further step (r1) is missing between the failing block of `m_collision` and the load of `driver`. Its reload left no code. No source form is known.

**The `flagC` arms.** With 5 and 11 instead of 6 and 12 for the arm and the block in front, the simulator gives the same order on the graph of attempt 40. Scaling all blocks behind the filter test by 0.94 to 1.05 does not change it either. So this
point does not explain any of the remaining order differences of attempt 40. The swapped blocks at +0x27a and +0x280 do follow from a difference of 1 in one frequency (651 and 649 instead of 650 and 650).

**The frame.** The last bound of the second box (r191 in the allocation dump, cost 640, priority 9) is spilled because the addresses of the first vector box are coloured earlier and take r9: r777 (second half, cost 1232, priority 68) and r780 (first
half, cost 224, priority 11). In retail the bound has r9 and the box address of the second half is spilled to [sp, #0x30]. That pushes the `flying` byte onto the stack and accounts for the 8 bytes. So the box address of the second half
must become cheaper than the bound, or the bound must not conflict with it. No form was compiled for this.

Artificial source in the patch: unchanged from round 45. src is unchanged and keeps form 7.

Tools checked: aligned and structural listing, block order simulator, reload sequence per block, allocation dump. The call targets are those of round 45 (88 of 88); they were not compared again. One attempt of the visit is unused, because no further
form is predicted. Next step: `canBeEntered` alone; then a form of `PairTest` with two early returns whose zero results are constants already in vrp1; then the box address of the second half.

## Round 47, 2026-12-26 (r47-w3): attempts 46 to 51, parked

Attempt 40 was rebuilt with dumps: 2856 bytes, 630 / 476 / 410, as recorded. The columns are those of round 45.

| Total | Form | Bytes | Marked, exact | Marked, masked | Structural |
|---|---|---|---|---|---|
| 46 | attempt 40; `PairTest` takes the addresses of the two results and starts with two early returns on null addresses | 2748 | 1021 | 835 | 798 |
| 47 | 46 with `PairTest` as a plain static function template instead of a member of an `extern template` class | 2824 | 785 | 623 | 597 |
| 48 | 47 with the null test of `character` only | 2856 | 738 | 575 | 548 |
| 49 | 46 with the null test of `character` only | 2856 | **616** | **464** | **406** |
| 50 | 49 with two early returns on the owners in `ignoresOwner` | 2856 | 779 | 609 | 535 |
| 51 | 49 with the late inlined helper `canBeEntered` instead of the vehicle prefetch | 2860 | 854 | 724 | 424 |

**Point 1 (the second type test) has a form.** In attempt 49 both type tests keep the 39 percent of an early return, and the block at +0xd2 is the copy that jump threading makes in vrp1, near the end of the insn chain. The second `isVehicle` block (+0x630 to +0x64a) now has retail's registers. The code before +0x25c does not change.

- When every edge into a join is threaded, the target of the first edge keeps the old block and the other target gets a copy at the end of the chain. The success edge therefore has to be the first one.
- Edges are removed without keeping the order: the last edge fills the gap. One dead early return in front of the type tests leaves the order success, fail, fail. Two dead ones leave a fail edge first (attempt 47, seen in the vrp1 dump).
- The dead test must disappear when the helper is inlined. The address of a local does that. Retail does not show such a test, so it is inferred and artificial. A constant argument with a dead arm might do the same; this was not compiled.
- With two null tests the helper is estimated at 36 insns and the member form is no longer inlined (`max-inline-insns-single limit reached`). With one it is estimated at 34 and is inlined after the estimates. The plain static form with one test is
  inlined before the estimates (71/29 and 50/50 instead of 61/39 and 39/61).

**Forms that are ruled out.**

- Early returns on the owners scale the pair tests by 1.19, so the block at +0x218 gets 837 instead of 706 and the order of the first half changes. The simulation that favoured this form had assumed that the dead test also lowers that block; it does not.
- `canBeEntered` alone keeps 85/15 for `m_collision` and `driver`, but the test `current == vehicle` changes from 30/70 to 15/85 and the enter flags from 39/61 to 50/50. The vehicle prefetch stays.

**What is still open.**

- The missing reload turn between the failing block of `m_collision` and the load of `driver` (+0x260). Counted by hand on the reload dump of attempt 49, one more turn (r1) there gives retail's registers in all following blocks up to +0x6b0: r2 for `driver`, r3 and r0 at +0x26e,
  r1 at +0x674, r2 and r3 at +0x660, r0 at +0x67e, r1 and r2 at +0x6a8. The two failing blocks then have equal registers and can be merged at +0x26e, and the failing block of the second `isVehicle` can share +0x660, as in retail. No source form is known.
- The frame. The addresses of the two boxes of the second half (r777 and r776) have the same spill cost (1232), and the box of the second shape gets r6. Retail has them the other way round, so that the last bound can share r9 with the address of the box of the first shape. No form was compiled for this.

Artificial source in the patch: that of round 45, and the null test of `character`. src is unchanged and keeps form 7.
Tools checked: call targets (88 of 88), aligned and structural listing, block order simulator (gives the real order for all six forms), reload and allocation dumps. Next step: a source form for the missing reload turn, simulated on the graph of attempt 49; then the tie between the two box addresses.

## Round 48, 2026-12-26 (r48-w1): attempts 52 to 54, parked

Attempt 49 was rebuilt with dumps: 2856 bytes, 616 / 464 / 406, as recorded. The columns are those of round 45.

| Total | Form | Bytes | Marked, exact | Marked, masked | Structural |
|---|---|---|---|---|---|
| 52 | attempt 49; `aabbox3d` gets a constructor from six floats, and all four boxes of the two pairs use it | 2888 | 663 | 561 | 643 |
| 53 (**patch**) | as 52, but only the two boxes of the second half; the first half keeps the two temporary vectors | 2872 | **441** | **358** | **287** |
| 54 | as 53; both search loops as `!found && it != end`, without `break` | 2872 | 611 | 449 | 406 |

The patch only adds two comments to the compiled file of attempt 53. The commented file was rebuilt and gave the same listing.

**Box addresses and frame (points 2 and 3) have a form.** The result of attempt 53 was predicted from the dumps of 49 and 52.

- Equal spill candidates are not ordered by pseudo register number but by allocno number: the lowest is pushed first and gets its register last. Allocnos are numbered from the last block of the insn chain to the first, and backwards inside a block.
  So the order in which the boxes are declared does not decide.
- In attempt 49 the block with the constructor call is scanned before the block that builds the boxes. The first box of the pair then has the lower number and loses the tie. That is right for the first half and wrong for the second.
- Jump threading copies the test of `found` to the end of the chain. If the box block starts with a label (the end label of an inlined vector constructor), the copy is empty and the box block stays in place. If it starts with a store, it is joined with the copy and
  stands at the end of the chain. Its own insns are then scanned first, and the second box gets the lower number. The six floats do that.
- Second half in attempt 53: first box r6, second box r9, last bound of the second box also r9. First half: second box r8, first box on the stack. All of this is retail's. The `flying` values then live in stack bytes, and all stack slots have retail's offsets.
- Slot 0x2c is never used in retail. It is padding, because the slot at 0x28 was first made for a byte value and is aligned to 8.

That the two halves are written differently is artificial. Any other source in which only the second box block starts with a store would do the same. The constructor is inferred.

**What is left.**

1. The missing reload turn in front of the load of `driver` (+0x260). No source form was found. The two failing blocks (+0x26e and +0x660) and the merged block at +0x8ee depend on it. These insns were examined as the origin of a turn without code:
   - a second reload of a spilled value in the same block: it is inherited and takes no turn;
   - a copy between equal stack slots: constant and copy propagation remove it before the allocation;
   - constants, global addresses and bit tests: their reload stays visible;
   - copies between equal high registers: no turn;
   - operands of a prefetch: removed before the allocation;
   - a load in front of a branch whose two arms become equal and are merged after the reload: possible, but no natural source is known.

   It is also possible that a block with one more reload stands between the two tests in the insn chain and elsewhere in the final code.
2. The block at +0x48c (reads the first owner again) stands before the box block in retail and behind it in attempt 53. The frequencies are 230 and 235, because the joined box block takes the 235 of the edge that leaves the loop. In the simulator 229 is enough.
   Attempt 54 has 229 and retail's order there, but its box block is not joined with a copy, so it loses the registers. A form needs both.
3. The four enter flag tests (+0x670) stand before the block of the second half's `flying` value (+0x6b4) in retail. The frequencies are 59 and 64. In the simulator a factor of 1.09 on the enter flag blocks gives retail's order, 1.05 does not.
4. The blocks from +0x7de on: retail continues with the `flagC` arm, ours with the other one (6 and 6 in the frequencies). The blocks at +0x9c8, +0xa68, +0xa90 and +0xb16 follow from that. A scale factor for the whole static part does not repair it: at 0.92 and below other blocks move.

Artificial source in the patch: that of round 47, and the difference between the two halves. Shared declaration: `aabbox3d` gets the constructor from six floats, only in the patch. src is unchanged and keeps form 7.
Tools checked: call targets (88 of 88 in attempt 53), aligned and structural listing, block order simulator (it gives the real order of attempts 52 and 53, except for the numbers of the copied blocks), reload and allocation dumps, stack slot listing. The simulator explains only the order, and the dumps show no source for the
missing turn. Three attempts of the visit are unused, because no further form is predicted. Next step: a search loop whose box block is a copy with frequency 229 or less (point 2), then the estimates of the enter flag tests (point 3).

## Round 49, 2026-12-26 (r49-w3): six attempts, 60 in total, parked

Attempt 53 was first rebuilt unchanged with dumps and gave the same listing. Each attempt was simulated before it was compiled.

| Total | Form | Bytes | Marked, exact | Marked, masked | Structural |
|---|---|---|---|---|---|
| 55 | attempt 53; everything behind the null tests moved to a static function | 2852 | 591 | 454 | 411 |
| 56 | attempt 53; the null tests as nested `if`s, a prefetch and `return true` at the end | 2872 | 441 | 358 | 287 |
| 57 | as 56, the driver tested as an integer, a prefetch in front of `usesEnterFlags` | 2880 | 458 | 344 | 340 |
| 58 | as 56, a helper `EnterTest<1>::isEntering` (member of an `extern template` class) with two early returns instead of the vehicle prefetch | 2896 | 442 | 334 | 292 |
| 59 | as 58, the end of the helper as `if (...) return true; return false;` | 2900 | 445 | 335 | 293 |
| 60 (**patch**) | as 56, `setsHeightLimit` returns an int that is compared with 1, and an unused vector with an empty constructor in front of the calls | 2876 | **348** | **265** | **193** |

Predicted against actual:

- 55 and 56: the predicted estimates of the null tests (85 and 70 percent) came out. 55 also changed the numbering of the temporaries and spilled a bound. 56 keeps the counts of 53; only the order of some late blocks differs.
- 57: 29 percent was predicted for the empty driver, 7 came out. The compiler removes the cast to int, so the pointer estimate stays and is combined with the call estimate.
- 58 and 59: the predicted estimates came out (`m_collision` 90 percent, empty driver 22 percent, block of the `usesEnterFlags` test 87). But the flag tests of the helper are compiled with an exclusive or (`eors` with 1), which is not in retail. The cause was not examined.
- 60: 28 percent was predicted for the height test, 13.7 came out. The empty constructor does not hide the calls: the call estimate (29) is still combined with that of the comparison (28).
  The listing is nearer to retail all the same. The simulator does not give retail's order for 13.7 percent, so this estimate is probably not the original one. The unused vector had no visible effect on the estimate; the form was not compiled without it.

Findings from the simulator (block numbers of attempt 53). None of them is proved by a match:

- The block at +0x48c (point 2 of round 48) is not a separate cause. Retail merges it with the failing block behind `isOnWater`, which raises its frequency from 230 to 246, above the 235 of the box block. The merge needs equal reload registers, so it depends on the missing reload turn (point 1).
- With retail's merges put into the graph, three values are enough for retail's complete order:
  - null tests at 85 and 70 percent (attempts 55 and 56 reach this);
  - the block of the `usesEnterFlags` test between about 75 and 110, if that test passes at 50 percent. At 61 percent 90 was too low and 113 enough with the `m_collision` estimate of 53. With the estimates of attempt 59 (90 and 22 percent) the order is right at both 50 and 61 percent;
  - the height test at about 28 percent. 27, 25, 20 and 13.7 fail, and 29 fails as well.
- The missing reload turn (r1) in front of the load of `driver` (+0x260) does not follow from the first two hints: it is still missing in all six attempts. Its source is unknown. Without it the merges of the failing blocks do not happen.

Artificial source in the patch: that of round 48, the nested null tests with the prefetch at the end, the comparison with 1 and the unused vector. The nested blocks are not indented, to keep the difference small. The comment text of the patch was changed after the compile, without changing the number of lines; the patch itself was not compiled again.
Inferred shared declaration, unchanged since round 48: the constructor of `aabbox3d` from six floats, only in the patch. src is unchanged and keeps form 7.
Tools checked: aligned and structural listing, block order simulator, profile, reload and block order dumps.

Next step, both untested: (a) attempt 60 with a height test of 28 percent. The block behind the test must not contain a call when the branches are estimated; an inlined constructor that really stores something (`aabbox3d()`, see attempt 8) may leave the needed label.
(b) attempt 60 with the helper of attempt 59 and its flag test written as `!(a && b && c && d)`, to avoid the exclusive or. After both, only the reload turn should be left.

## Round 50, 2026-12-26 (r50-w2): six attempts, 66 in total, parked

Each attempt changes one thing and was simulated before it was compiled. The dumps of all six are in `build/r49/a61.d` to `a66.d` of this worktree (not committed).

| Total | Form | Bytes | Marked, exact | Marked, masked | Structural | First structural difference |
|---|---|---|---|---|---|---|
| 61 | attempt 60; a helper that returns null or `getCollisionMesh()` in front of the `driver` test | 2876 | 366 | 278 | 210 | not recorded |
| 62 | attempt 60; the vehicle prefetch replaced by two separate `if (character && vehicle)` in `ignoresOwner` | 2876 | 258 | 168 | 151 | +0x3ae |
| 63 (**patch**) | as 62, the two boxes of the first half built from six floats as well | 2872 | **160** | **130** | 156 | +0x7a0 |
| 64 | as 63, `setsHeightLimit` returns a plain bool again, no comparison with 1, no unused vector | 2876 | 218 | 196 | 216 | +0x7de |
| 65 | as 64, a helper `!pair.flagB \|\| !segment` in the condition, joined with `(!segment \|\| segment->type != 10)` | 2876 | 218 | 196 | 216 | +0x7de |
| 66 | as 65, but the first part is a `const bool` local instead of a helper | 2872 | 366 | 333 | 364 | +0x6dc |

Predicted against actual:

- 61: the driver block was predicted at the end of the insn chain. It did not move. `vrp1` threads only conditions of integral type; a pointer test is threaded only in `dom1`. Rejected.
- 62: predicted and confirmed: the `m_collision` block goes to the end of the chain, `driver` is loaded into r2, and the failing blocks merge at +0x26e and +0x660. This solves the missing reload turn at +0x260 (open since round 48) and the order of the enter flag tests, without a helper and without a prefetch.
- 63: the registers from +0x37e to +0x73e became retail's, and all differences before +0x7a0 are gone. The second missing reload turn was the box block of the first half. It has to be joined with the copy of the `found` test, as round 48 found for the second half.
  The difference between the two halves in the old patch was therefore wrong; both halves are now written alike.
- 64: the order was predicted complete at 29 percent. It is not. The simulation had assumed 5 for one block that really gets 6 (see below). The two differences at +0x7a0 are gone. It has more marked lines than 63 although it needs less artificial source.
- 65: 27.25 percent was predicted, 29 came out, with the listing of 64. A condition that contains an inlined call is first stored in one temporary, so its parts lose their own estimates.
- 66: 27.25 percent was predicted, 36.9 came out. The call estimate counts only if the tested block dominates the block with the call. The block of the type test does not, because the null test of the segment also leads there; so `!= 10` keeps its 72 percent.

**The cause that is left, by calculation (attempt 64, blocks 109 to 111 of its bbro dump).** Behind the margin of the first half, retail continues with the arm for `flagC` set.

- In the simulator the whole function has retail's order if the block of that arm has frequency 5 and the block of the other arm 6. Attempt 64 has 6 and 6.
- The other arm is a block inserted on an edge. Its frequency is computed from the rounded 11 of the block before: 11 * 0.5 = 5.5, rounded to 6. The `flagC` arm has the exact value, half of 39.13 * 0.29 = 11.35, that is 5.67, rounded to 6.
- So the exact frequency of the first half's height body must be at least 10.5 and below 11. With the 39.13 in front of the test this is a height test between 26.8 and 28.1 percent. The second half needs about 27.3 percent or more (block 168 of the dump has to keep 6).
- A plain bool in front of a call gives 29 and misses by one rounding step. A comparison with a constant that is not combined with the call estimate gives 28 and fits.
- The other way, a lower frequency in front of the height test, does not work: if everything behind the null tests is scaled, only a factor of 0.966 gives the order; 0.97 and 0.96 fail. If only the part from `ComputeAABB` on is scaled, no factor does.

The comparison with 1 and the unused vector: neither is needed for any address or register. The comparison gives 13.7 percent instead of 29, and that fails in the simulator as well. The patch keeps both only because attempt 63 has the lowest counts; attempt 64 shows that they can go.

Artificial source in the patch: the prefetches in `ShouldCollide` (filter result, null tests, sensor test, margins, end) and in the carrier tests, the comparison with 1 and the unused vector. The prefetch of the vehicle and the difference between the two halves are gone.
Inferred: the repeated `if (character && vehicle)`, `PairTest`, `setsHeightLimit`. Shared declaration: `aabbox3d` gets the constructor from six floats, only in the patch. src is unchanged and keeps form 7.
The patch only changes comments against the compiled file of attempt 63. The commented file was rebuilt and gave the same listing.
Tools checked: aligned and structural listing, block order simulator (it gives the real order of attempt 64), profile, `vrp1` and `dom1` threads, reload and allocation dumps.

Next step: start from attempt 64, not from the patch (in the patch let `setsHeightLimit` return `bool` with `true` and `false`, and remove ` == 1` and the unused vector). It needs one source form of the height test between 27.3 and 28.1 percent. Conditions that were calculated with the domination rule and do not fit:

- `(!flagB || !segment) && (!segment || type != 10)`, joined or nested: 42.5;
- `!segment || (!flagB && type != 10)`: 40.3;
- `flagB ? !segment : (!segment || type != 10)` without a helper: 45.6;
- the same with the water test as a bool local: 14.5 to 30.

An equality test with a constant whose block does not dominate the calls would give the 28 percent. An estimate slightly below 50 percent for the `flagC` test (up to 48.3) would do the same for the first half, but no heuristic with such a value is known.
