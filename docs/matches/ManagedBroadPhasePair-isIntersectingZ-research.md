# ManagedBroadPhasePair::isIntersectingZ (`_ZN21ManagedBroadPhasePair15isIntersectingZEv`, 0x2a6fc4, 472 B)

## Update 2026-12-26: matched (r42-w3, attempt 23)

The function is exact in the linked `tu-physic-attributes` unit; every other function of the unit stays exact. Five attempts were used in this visit, 23 in total. All
are changes of attempt 17.

| Attempt | Form | Bytes | Different |
|---|---|---|---|
| 19 | `!flagB && !isWater(segment)` with the unit's one-line helper | 472 | 82 |
| 20 | the condition of attempt 17 with the type read through an inline function; also changes `CollisionMesh::intersectLine` | 468 | 217 |
| 21 | as 19, helper `if (!segment) return false; return segment->type == 10;`; also changes the size of `UpdateManagedBroadPhase` | 472 | 196 |
| 22 | a helper of its own with three returns: null, type 10, end | 472 | 127, all registers right |
| **23, landed** | as 22, `top` is the float again instead of a copy of the vector | 472 | 0 |

**Registers.** The earlier rounds looked for one register for the box edge of both arms. That is not needed. The pointer to `position` has a low priority in retail because the block that calls
`getPosition` has a very low frequency there, while the two arms behind it keep theirs:

- a condition with an inline call is stored in a flag and tested once more. The arms get their frequencies from that second test (29% because of the call);
- `vrp1` threads all edges into the test. The block that is kept carries only the frequency of its first incoming edge and is merged with the block of the call;
- with one `return false` for the null segment in front and another one at the end, the first edge is the null test, and the frequency of the call block drops to 0 in the `bbro` dump.

The pointer then costs 1648 against 3024 for a box value (7968 against 3840 in attempt 17), is coloured after the box values and gets r7. Attempts 19 to 21 kept a different
first edge (3810, 3060 and about 1750), which is too much.

**Block order.** With 29% for the arms, the block order simulator gives retail's order if the way behind the first comparison of the boxes has about 16 to 39%. With the float, the call of
`isVehicle` stands in the block behind that comparison and lowers it to 39%. The copied vector of attempt 7 had hidden the call.

**What is inferred.** The helper `isWaterSegment`, its name and its three returns, and the two empty `trace` calls (retail holds no code for them; the simulator finds no order
like retail's without a lower estimate behind the second test of each arm).

The rest of this file is the history of the earlier attempts. Its conclusion that one pseudo register for both arms is needed is out of date.

## Earlier notes

Inactive source for `_ZN21ManagedBroadPhasePair15isIntersectingZEv` (0x2a6fc4, 472 bytes).
No credit. Uses the PhysicAttributes.cpp class views plus:

- `bool isIntersectingZ()` and `float PointCollisionDistance(vector3df point)` on
  `ManagedBroadPhasePair`
- `static CCustomBatchGridSceneNode* GS3DStuff::s_batchSceneNode`, whose batch mesh is an
  `intrusive_ptr<BatchMesh>` at +0x12c, read through `getBatchMesh()`
- `BatchMesh::getSegmentExt` as in CappingCollisionManager-arrange-research.md

Measured diff: 468 code bytes against 468, 167 normalized lines, block layout and one
register. After the second box comparison retail falls through to the shared
`return false`; this source falls through to the distance calculation. The position
pointer is in r7 in retail and r5 here.

Six forms were tried, varying the return expressions, the negated comparisons, the
declaration order of the owner values and the nesting of the flagC test.

Next hypothesis: the box comparisons are inline helpers returning bool, which changes the
predicted probabilities and therefore the layout (the operator helper did this in
the clamped `GetHeight`, now matched).

## Round 20 diagnosis (r20-layout; the saved form was recompiled unchanged inside the real unit, no new form compiled)

Built in place in a copy of PhysicAttributes.cpp the saved form has retail's 472 bytes with its pool. Remaining differences:
1. the last part of the arm without flagC (height, `PointCollisionDistance`) is inline in ours and the very last block in retail,
   so retail falls through to `return false`, and the first box test then has the opposite branch (`beq` to the return);
2. retail puts the block that adjusts the margin of a vehicle (`boxB.MinEdge.Z < 1500`) before the flagC arm;
3. the pointer to `position` is r7 in retail and r5 here, and `boxA.MinEdge.Z` / `boxB.MaxEdge.Z` move one register down.

Cause of 1, with dump evidence (`040t.profile`): after the second box test both branches have only the early-return heuristic
(39% for `return false`), although a call follows. The call heuristic only looks at the first block after the
test, and the inlined constructor of `vector3df(0.0f, 0.0f, height)` ends that block with a user label (`<L28>`, the label that
ARM constructors get because they return `this`), which GCC never merges. Snippets with other types show the rule: a call that
takes `base + Rgb(0.0f, 0.0f, 1.0f)` gets 39/61, and the same call with the temporary built inside an inline function
(`base + blueOnly(1.0f)`) gets 61/39, because the label is gone when the wrapper is inlined. The flagC arm has the same
temporary. If both arms build the offset (or make the whole `PointCollisionDistance` call) through one inline function, the prediction becomes
61% for `return false` after both second tests. In the block-order simulator, which reproduces our real order, this puts the block
at the end as in retail. The name of that inline function is not known.

2 is not explained. With the two changed probabilities the simulator gives retail's complete order as soon as the margin block runs
more often than the flagC block. Now they have 1229 and 1847. This needs `getPosition()` reached in less than about 28% of all runs
(now 37%), or 61% instead of 39% for passing the first box test. An inline helper for `type == 10` gives about 31% by the
rules measured in a snippet, which is not enough. No source form was found that does it.

3 may follow from the changed block frequencies; not checked.

Verdict: only part of the differences is explained, so an attempt with the inline function alone would leave difference 2.
Attempts: 6, unchanged.

Free recheck 2026-12-25 (not counted): `BroadPhaseIsIntersectingZ.cpp` in today's `tu-physic-attributes`: 472/472 bytes, 301 differing bytes.

## Round 29 (r29-w1): attempts 7 to 9, block order solved, no match

The class views need `getExt` (the unit's name for `getSegmentExt`) and `CCustomBatchGridSceneNode::getBatchMesh()`.

- Attempt 7: `const vector3df top = boxA.MaxEdge` instead of the float, and `position + vector3df(0, 0, z)` moved into one inline
  function: 472 bytes, 282 different. The copy constructor's label ends the first block after the first box test, so the call
  heuristic no longer applies there and passing the test gets 61%. That puts the margin block before the flagC arm (difference 2 above).
  The sum helper gives 71% for `return false` only in the flagC arm. In the other arm the height is computed in front of the
  constructor label, so the call stays invisible to the heuristic.
- **Attempt 8, now the saved source:** only the offset comes from an inline function (`position + vertical(height)`). Both arms get 71% and
  the block order is retail's in the whole function: 464 bytes against 472 with the pool.
- Attempt 9: the whole `PointCollisionDistance` call in one inline helper, expected to be inlined late: it is inlined early,
  472 bytes, 282 different, the layout of attempt 7.

Remaining differences of attempt 8:

1. In the arm without flagC retail finishes the height before the sums; ours computes it between the Y and the Z sum, because the
   height is a single-use value in the same block and is expanded at its use. Retail therefore has a block boundary (a constructor label)
   between the height and the sums, and still 61% or more for `return false`. That fits a helper that is called in the first block when the
   probabilities are set and inlined after that. With two callers a helper must grow by more than half its size per call for this.
   This compiler does not sink loads, so a height declared before the tests is ruled out.
2. The operands of the last comparison (`boxB.MinEdge.Z <= top - margin`) are exchanged, by SSA version. The form with a float `top`
   had them right.
3. The pointer to `position` is r5 instead of r7 and three values move with it; probably a result of 1.

Next: a natural helper for the offset or the distance that is inlined late, then check 2 again. Attempts so far: 9.

## Round 30 (r30-w1): attempt 10, not better; what the offset helper has to be

The saved form (attempt 8) was rebuilt unchanged: 464 bytes against 472, 177 different, and no other function of the unit changes.

- Attempt 10: the height through a new `aabbox3d::getExtent()` (`boxB.getExtent().Z - margin`) and plain `vector3df(0.0f, 0.0f, z)` offsets: 476 bytes, 318
  different. The arm without flagC now has retail's instructions (height first, then the Y, Z and X sums), because the constructor's label
  separates the height from the sums. `getExtent` is inlined early, so its call is not there when the probabilities are set, and
  both tests go back to 39%, with the wrong block order.

The two conditions, from the profile dumps: the block behind the second test must itself lead to the return block and contain a call when
the probabilities are set (61% and 71% for `return false`), and the height must be in a block of its own later. Only a call inlined
after the profile pass does both, because inlining splits the block at the call, behind the evaluated arguments. So retail has an
inline function that takes the height, or a vector with it, and that the early inliner rejects. That inliner rejects a function when the
growth over all callers in the file, less the size of the function, is positive. A helper with these two callers alone passes the test (attempts 7
and 9). It would fail with more callers, so the helper is probably also used in functions of this file that are not matched yet.

Next: look for the same `+ 0.0f, + 0.0f, + z` sum in UpdateManagedBroadPhase, ContactListener::Add and Persist. Attempts so far: 10.

## Round 31 (r31-w1): attempts 11 and 12, the idea of a helper shared with Persist is ruled out

Both forms were compiled together with the saved body of ContactListener::Persist, merged into the present source (it still gives 6100
bytes and 4184 different). Persist uses the box extent six times and the sum `position + vector3df(0, 0, z)` fourteen times. The saved form stays
attempt 8 (464 bytes, 177 different).

- Attempt 11: attempt 10 (`boxB.getExtent().Z - margin`) with the callers of Persist present: 476 bytes, 318 different, as without
  them. `getExtent` is still inlined early.
- Attempt 12: the sum in a function `raised(position, height)`, used by both arms and by Persist (16 callers): 472 bytes, 282 different,
  the layout of attempts 7 and 9. It is inlined early too.

Cause: the early inliner compares sizes per call. It refuses only if the body is larger than the call that it replaces ("code size would grow by N
insns"); for these two functions the growth is zero, so the number of callers does not matter. The smallest functions of
this file that it refuses are `crossProduct` (1), `GetHeightmapPosition` (2) and `packedVertex` (2). The function that retail has here must
therefore do more than three sums, for example the sum and the call of `PointCollisionDistance`, and must have more than the two callers
seen here, because attempt 9 with two callers was accepted.

Next: none of the saved bodies of UpdateManagedBroadPhase and ShouldCollide moves the point before `PointCollisionDistance`, so no
further caller is known. Attempts so far: 12 (2 in this visit).

## Round 32 (r32-w12): attempts 13 to 15, the late inlined helper is confirmed by a diagnostic build

The saved form was rebuilt unchanged: 464 bytes against 472, 177 different. `callees.py`: 26 of 26 calls; the only difference is the last
comparison, `__aeabi_fcmpge` here and `__aeabi_fcmple` in retail (difference 2 of round 29).

- Attempt 13: one result variable instead of early returns, positive conditions, an inferred `isWater(segment)`, plain
  `vector3df(0.0f, 0.0f, z)` offsets and a float `top`: 472 bytes, 301 different. An edge that goes straight to the return block gets 39% in this
  form too, so the last part of the arm without flagC is inline again. The last comparison has retail's operand order here.
- Attempt 14: attempt 8 with both sums and calls in an inline member
  `float raisedDistance(const vector3df& position, float height) { return PointCollisionDistance(position + vector3df(0.0f, 0.0f, height)); }`
  and two extra dummy callers: 472 bytes, 282 different. Four callers are not enough, the helper is inlined early.
- Attempt 15, **diagnostic only**: the same with seven dummy callers (nine in all). The helper is now inlined after the profile pass: 468
  bytes, 183 different, but the instruction sequence is retail's except for one `adds`. Both arms get 71% for `return false`, the block order is retail's,
  and the height is computed before the sums. The byte count is high only because of shifted literal offsets and one register.
  The dummy callers have no basis in retail, so this form is not saved as source.

So the helper of round 30 exists, and only two differences remain with it:

1. The last comparison. PRE gives the merged `boxB.MinEdge.Z` a recycled SSA name, and `fold` puts the lower version first. In the saved form it
   is 170 against 88, in attempt 13 it is 72 against 93. The number of names released before PRE decides it.
2. The pointer to `position` is r5 instead of r7, which moves r6 and r7 one place. The allocator gives it r5 because the PIC pointer (r5) is dead by
   then. Retail would choose r7 if the PIC pointer were still live there, or if this pointer had a lower priority than the box values
   (826 against 426 now). Which one it is, is not known.

Why the early inliner refuses the helper in retail is open. Generic snippets give the rule: inlining this body grows the caller by 7
instructions, and the function is refused only if this growth over all callers is larger than the body. That needs five or more callers
or a larger body. Retail has only the two calls here with a moved point (the other callers of `PointCollisionDistance` pass
the position unchanged). A helper with a larger body, part of which folds away after inlining (for example an optional
argument), would be refused with two callers. Helpers that only build the sum are always inlined early (nine spellings tested).

Next: find evidence for the larger body, then check 1 and 2 again. Attempts so far: 15 (3 in this visit).

## Round 34 (r34-w6): no attempt used (15 in total)

The function was not rebuilt in this round. A snippet with an unrelated class tested which bodies of the late inlined helper the early inliner refuses with two callers. All eight were
accepted: the plain sum as the argument, the sum in a named point, a copy that is raised with `+=`, the position by value (two forms), a named offset, a
default-constructed point that is assigned afterwards, and an offset whose Z is set separately. Copies that fold away are therefore not enough to
make the body large enough. The helper must do real work besides the sum and the call, or have further callers.

## Round 35 (r35-w6): rebuilt with dumps, no attempt used (15 in total)

Attempt 8 was rebuilt in the present unit: 464 bytes against 472, 177 different, as before. `callees.py`: 26 of 26 calls, the last comparison `__aeabi_fcmpge` here and
`__aeabi_fcmple` in retail. The getter of the batch mesh has to return a reference; by value it adds a reference count and gives 488 bytes.

The matched `ContactFilter::ShouldCollide` in the same file writes the same tests. It was compared with this function and has no helper for the moved point either: it
calls `PointCollisionDistance` with the position and adds the margin to the result.

Tools of the round 35 list that were checked:

- Redundant tests and joined conditions change the probability of the second box test, but the height would still be computed between the sums, because it
  stays a value with one use in the same block.
- A value stays separate if the statement that uses it sets the same variable (the rule found in `UpdateDynamicCollisions`). The height would have to be added to itself (`z += position.Z`).
  The two sums with `0.0f` show that a whole vector is built, and the constructor's parameter is a variable of its own, so this does not apply.
- Constructor labels separate the height but hide the call from the prediction (attempts 7, 10 and 12).
- Late inlining is the confirmed cause (attempt 15); no helper with a larger body is known.

## Round 36, 2026-12-25 (r36-w3): rebuilt, no attempt used (15 in total), parked

Attempt 8 was rebuilt in the present unit: 464 bytes against 472, 177 different, 26 of 26 calls, the last comparison `__aeabi_fcmpge` here and `__aeabi_fcmple` in retail.
The helper `raisedPoint` of the matched `PointCollisionDistance` was considered for the moved point. It takes three vectors and adds twice per component; retail adds once here, so it is not
the helper that is missing.

## Round 37, 2026-12-26 (r37-w1): attempts 16 to 18, only registers left, 18 in total, parked

Attempt 8 was rebuilt first: 464 bytes, 177 different, as before. Every change below is made to it.

| Attempt | Form | Bytes (retail 472) | Different |
|---|---|---|---|
| 16 | the sum and the call in an `extern template` inline helper, so that the early inliner cannot take it | 392 | 297 |
| **17, now the saved source** | plain `vector3df(0.0f, 0.0f, z)` offsets, and an empty event call in each arm behind the second box test | 472 | 29 |
| 18 | as 17, the test of the batch segment in an inline helper that was declared without a body | 472 | 82 |

- Attempt 16: the helper is never inlined. The late inliner refuses growth when the frequency of the call is below a tenth of the entry (here 0.032, dump text
  `call is unlikely and code size would grow`). Late inlining of a helper with a real body is therefore ruled out in these arms, and so is the reading of rounds 30 to 35. The dump did
  show retail's block order, because the arms contain a call while the branches are estimated.
- Attempt 17: a call of an empty function has the same effect and leaves no code. The block order, the calls, the last comparison (`__aeabi_fcmple`) and all
  instructions agree. The device is inferred. It is the one of the matched `WantedLevelManager::update`. No other function of the unit changes.
- Attempt 18 was a mistake in the test source: the helper had no body, so the compiler emitted a call instead of the test, and the result says nothing about the form.
  It also changed 24 bytes of the matched `FillPointsFromZone`.

Remaining difference in attempt 17: the pointer to `position` gets r5 (retail r7), and the values of the boxes and the sums get r6 and r7 (retail r5 and r6).

Cause: the allocator colours the pointer before the box values, by priority (885 against 426 for `boxA.MinEdge.Z` and `boxA.MaxEdge.Z`). r5 is free for it, because the PIC pointer
is dead by then. Retail's registers follow if the box values are coloured first. By hand calculation the pointer costs 2.7 times the frequency of its block (definition, argument, three loads in each
arm), and each box value 1.3 times. Branch estimates alone cannot turn that round. One pseudo register for both box values would cost 2.6 times, but the two arms share no PHI, so two
names stay two pseudo registers.

Next: a reason for the argument of `getPosition` not to use the pointer that the arms use, together with one value for the box edge of both arms. Attempts so far: 18.

## Round 38, 2026-12-26 (r38-w1): rebuilt with dumps, no attempt used (18 in total), parked

Attempt 17 was rebuilt in the present unit: 472 bytes, 29 different, 26 of 26 calls, no other function changed.

One condition of round 37 is weaker than written there. The pointer to `position` also conflicts with `data2`, which holds r6 until the load behind the `getPosition` call. So retail's r7 needs only **one** box value (r5) to be
coloured before the pointer, not both box values and the sums.

In units of the block that calls `getPosition` (1.0), with p for the way into that arm, q for passing its first test and s for passing its second:

- box value: 2p + pq; pointer: 2 plus three times the share of both last parts;
- ours: p = 0.5, q = 0.61, s = 0.39 gives 1.3 against 2.7.

The box value wins only if p is above two thirds and the last parts are almost never reached. The block order rules this out: retail has the last part of the arm without `flagC` behind the `flagC` arm, so
p cannot be close to 1, and with p = 0.8 and q = 0.61 s would have to be below about 0.06. No known estimate gives that. If the argument of `getPosition` were a separate pseudo register, the pointer would cost about 1
less, and p = 0.71 (one more empty event in front of the `flagC` arm) would be enough. RTL redundancy elimination could make such a copy only if the last parts could not be reached in one extended block; here every
block has one predecessor, so `cse1` already joins the addresses. Neither condition has a source form that the dumps justify.

Next: a reason for a second pseudo register for the address of `position`. Attempts so far: 18.

## Round 41, 2026-12-26 (r41-w1): rebuilt with dumps, no attempt used (18 in total), parked

Attempt 17 was rebuilt in the unit with the matched `UpdateDynamicCollisions`: 472 bytes, 29 different, 26 of 26 calls, no other function changed. The only cause left is the register of the pointer to
`position` (r181 in this dump). By hand calculation, not by a compile, the condition of rounds 37 and 38 can be stated more exactly.

- The allocator divides the cost of a value by the number of its conflicts plus one and puts the lowest result on its stack first; that value is coloured last. Pointer: 7968. Box value: 3840 in each arm. When only one box value
  is left the divisors are 9 for the box value and 10 for the pointer, because the pointer also conflicts with `data2` and with that box value. So the box value needs only 90% of the pointer's cost.
- With p, q and s as in round 38 this gives 2p + pq > 1.8 + 2.7 times the share of both last parts. With q = 0.71 and s = 0.21 (call and early return estimates that agree) p has to be 0.81 to 0.87. Today p = 0.5,
  q = 0.61, s = 0.39. That would take at least three artificial estimates, which is not justified. An estimate of 0.71 for p alone is not enough.
- **One pseudo register for the box value of both arms** would be enough with today's estimates: 7680 / 9 = 853 against 7968 / 10 = 796. The box value then gets r5 in both arms and the pointer r7, and the values
  after them follow to r6 and r5, all as in retail. This is the simplest explanation of retail's registers.
- No source form for it was found. Two SSA names share a pseudo register only through a PHI or a copy. A variable that is set before a second test of `flagC` loses its PHI when that test is
  threaded. A load in front of the test of `flagC` stays there, and retail loads inside the arms.

Checked and rejected from the tool list: late inlined helpers and labels (only estimates, see above), the PIC pointer live up to the call (no GOT use behind it, and `flow` removes a dead one), a copy that prefers r7 (the
allocator lists no copy for the pointer or the box values).

Next: a form in which the box edge of both arms is one variable that meets in a PHI behind the arms and whose use there disappears only after expansion. Attempts so far: 18.
