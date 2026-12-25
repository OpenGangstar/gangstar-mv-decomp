# ContactListener::Persist research

## Update 2026-12-26 (round 40): matched

Attempt 30 is exact in `src/game/world/PhysicAttributes.cpp` (unit `tu-physic-attributes`, 0x2aab18, 6116 bytes), together with every
other selected function of the unit. Attempts 27 to 30 were used in this visit, 30 in total.

| Attempt | Change | Bytes | Different |
|---|---|---|---|
| 27 | lines passed as temporaries, `intersectLine(makeLine(from, to), ...)`; wall condition kept in a flag that is tested twice, without `contactShapeType` and `isPolygon` | 6116 | 8 |
| 28 | as 27, `const b2Vec2 normal = point->normal` in front of `box`; `getHeight(box)` instead of `getExtent().Z` | 6116 | 6 |
| 29 | as 28, the second test written as `if (!climb1) {} else {...}` | 6116 | 6 |
| 30 | as 29, the flags are `bool` instead of `const bool` | 6116 | 0 |

**Scheduling at 0x2b0 (attempt 27).** In the second scheduling pass a store to a compiler temporary through its address depends on every access to a
spill slot; a store to a named local does not. Retail's order needs these dependences, so its lines are temporaries.

**Slots 32, 36 and 44 (attempt 27).** The slot simulator needs one more test with 50 percent in front of the whole wall body. A flag that is tested twice
gives it, and GCC removes the second test after the estimates.

**Operand order of the four products of `box` (attempts 28 to 30).** The operand with the lower SSA version comes first. The early scalar
replacement pass (`esra`) gives the members of `box` the names that `ccp1` and `forwprop1` released, in the order of that list. The needed positions
were calculated from the `ssa`, `ccp1`, `forwprop1` and `esra` dumps:

- A copied `b2Vec2` in front of `box` takes two names in each wall.
- `getExtent()` takes three names per call for a vector of which only Z is used. The helper `getHeight` takes none.
- Each wall must release one more name before `esra`. The negated flag does that, but only if the flag is a plain `bool`: with `const bool` the types
  differ and `forwprop1` does not fold `!climb1` into the condition.

**Neighbours.** `GetRandomDestination` changed four bytes because its locals `bestDistance` and the second `i` were on both sides of a multiple of
127 (`DECL_UID` 14601 and 14607; 14605 = 115 * 127). The declaration of `aabbox3d::getExtent()`, which the Irrlicht header has and which nothing
in the unit uses, moves them to 14607 and 14613. From there the numbers can fall by 2 or rise by 118 before the order changes again. Check the remainder after
every change of declarations in front of the function. `CollisionMesh::intersectLine` stays exact with the final declarations.

**Inferred.** Retail keeps no trace of the names or forms of `getHeight`, `makeLine`, `ContactTrace`, `contactTrace`, `isClimbable`, `checkedObject`, `ContactScope`,
`canPlayerClimb`, the second test of `climb1` and `climb2`, and the override `Character::getBoundingBox`. They are marked in the source.

The text below is the earlier history. The patch it mentions was removed.

**Current state (round 38, 2026-12-26, 26 attempts in total):** `ContactListenerPersist.patch` holds attempt 26, against the present source of the unit:
6116 bytes, the size of retail, 170 bytes different, block order equal to retail's. Attempts 13 and 20, which earlier rounds saved as patches, are in the history at
`23b6a73a`. See "Round 38" at the end; the text up to there describes the older forms.

Inactive patch against `src/game/world/PhysicAttributes.cpp` for
`_ZN15ContactListener7PersistEPK14b2ContactPoint` (0x2aab18, 6116 bytes). No credit. The
function is complete.

Measured on the object file, not linked: 6100 bytes against 6116, 4184 bytes different, the
first at +0x22. Most of that count is code that moved: with registers and stack offsets masked,
2638 instructions against 2646 have a similarity of 0.818.

## Facts

- Retail handles, in order: the two rotor contacts, climbing or hurdling a wall as shape 1's
  owner and as shape 2's owner, climbing onto a vehicle, corners, the player contact counter,
  and vehicle collisions.
- A wall can be climbed when it is 40 to 110 units above the player (210 when the player is in
  water), the camera and the player face it, and it is thicker than 0.15. Up to 1.1 thick it is
  hurdled when the ray behind it finds free ground.
- `b2PolygonShape` holds an oriented box at +0x38: rotation, centre, half sizes. The user data
  of a body holds its top height at +8.
- `Vehicle`: +0x280 driver, +0x344 collision data, +0x348 collision mesh.
- `Character`: +0x452 follows walls, +0x455 hurdling, +0x456 climbing, +0x457 high climb,
  +0x45d and +0x6f1 unknown flags, +0x4bc climbed vehicle. `Player`: +0x718 heading in degrees.
- `g_collisionUpperDistance` (125) and `g_collisionFrontDistance` (75) place the two mesh rays.
- Ghidra gave the branches, calls, offsets and constants. It did not resolve the large frame,
  so the vector arguments came from the listing.

## Attempts (6, the limit)

The similarity is the masked one.

1. Complete body, user data read through conditional expressions, limits compared directly:
   6160 bytes, 0.763.
2. User data read inside `if` blocks, box copied to a local, mesh ray results tested in nested `if`s, function
   moved to its place in address order: 6104 bytes, 0.651. The vehicle block moved away because
   of a comma expression in its condition.
3. Vehicle condition in the order data, owner, data, owner: 6088 bytes, 0.776.
4. `b2Mul` written with a local vector and `Set`, results of the mesh rays not `const`: 6100
   bytes, 0.818. This is the form in the patch.
5. Form 4 with the rotor blocks as an else-if chain instead of returns: no measured change (same
   size, difference count, first difference and similarity).
6. Form 4 with the driver field declared as an integer: 6100 bytes, 4183 bytes different, 0.818.

One more compile before form 1 was rejected by the front end (a duplicate class) and produced
no object. Form 4 was compiled again after a change of braces and indentation and gave the same
size, difference count and first difference.

## Remaining differences

- At 0x2aab8a retail continues with the test of the second object and places the type test of
  the first object at 0x2aaff2. The patch has these two blocks the other way round.
- In the vehicle block retail keeps the character in `fp` and loads the constant 0.0f each time.
  The patch keeps 0.0f in `fp` and the character on the stack. Most differences between 0x2aac16
  and 0x2aaec6 follow from this.
- The first rotor call, the counter increment and the vehicle/character collision call are placed
  at other positions.
- Retail reaches `numContacts` at anchor offset 36, after the static buffer of LoadArrays. In the
  patch it is the first object of `.bss`.

## Next hypothesis

The blocks before 0x2aab8a and the first blocks of the vehicle part probably have other estimated
frequencies in retail. Block placement and the choice between the character and the constant for
`fp` both depend on them. Compare the block dumps of form 4 for other ways of writing the wall
conditions (an inline helper for "no owner or type 26" is untested).

Free recheck 2026-12-25 (not counted): `ContactListenerPersist.patch` in today's `tu-physic-attributes`: 6100/6116 bytes, 4184 differing bytes.

## Round 29 (attempt 7; 7 counted in total, five of this visit unused)

Form 4 was merged into the present source and rebuilt unchanged: 6100 bytes, 4184 different, as
before. The patch no longer applies directly. Three class views conflict: keep the b2Vec2
operators next to b2Mul, move the contact state fields at +0x3d4 into a separate view derived
from LevelObject, and give b2PolygonShape 12 unnamed bytes before the box.

- 7: the inline helper named in the last hypothesis (no owner, or type 26) for both wall
  conditions: 6076 bytes, 4219 different, masked similarity 0.818 against 0.824 for form 4 by the
  same measure. Rejected; the patch keeps form 4.

With form 4 the code from the start to about +0x1000 has the same order as retail apart from
the blocks at +0x7a and +0x584. The large moves are all in the tail from +0x1068: the counter
increment, the vehicle collision calls and the bodies of the vehicle part.

About +0x7a: the block that tests the type of `first` comes right after the null test in ours,
because the null test goes to it with 72 percent. In retail this block belongs to the chain that
starts at the out-of-line part of the first condition (+0x4c4, +0x4cc, +0x4d8, +0x4da). That chain
is only placed first if its start is more frequent than the block of the null test. In form 4
the two frequencies are 970 and 1530. In attempt 7 the first is still 970, because the threaded
edge keeps the 15 percent of the null pointer test, so a helper cannot give this.

Next: find what makes `second == 0` more likely than 15 percent, for example a condition that is
not a pointer test in the front end. Then look at the tail separately.

Round 30, 2026-12-25: no attempt used (7 in total) and nothing rebuilt. The function stays blocked by the place of
`numContacts` in .bss, and the patch conflicts with three class views of today's source.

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

The patch (same form, no attempt) was adapted to the present unit after the matches of `DestructibleInfo::update` and
`~PhysicAttributes`; the round 30 conflicts are gone. It gives 6100 bytes against 6116, 4184 different.

## Round 32 (r32-w12): six attempts, 8 to 13

"Lines" are the lines of the aligned diff. The call targets agree with retail (305 calls, no different target).

| Attempt | Change | Bytes | Differing | Lines |
|---|---|---|---|---|
| form 4, rebuilt | saved form unchanged | 6100 | 4184 | 1277 |
| 8 | both wall conditions and the vehicle condition nested | 6176 | 4649 | 2288 |
| 9 | walls as before with a null-safe predicate, vehicle condition nested | 6088 | 4474 | 1303 |
| 10 | predicate with early return for null (true), collision tests nested | 6112 | 4472 | 1137 |
| 11 | `!owner \|\| isClimbable(owner)`, predicate returns false early for null | 6108 | 4554 | 660 |
| 12 | null flags in local variables, `Character::getBoundingBox` | 6120 | 4624 | 2576 |
| 13 | as 11, with `Character::getBoundingBox` | 6108 | 4392 | 559 |

Causes that the listings confirm:

- **Vehicle part.** The tests of the shape and the vehicle stand in an outer `if`, the state of the character in an
  inner one. The character then gets `fp` and 0.0f is loaded each time, as in retail.
- **Vehicle collisions.** `if (!sensor && a && isVehicle(a)) { if (!sensor && b) { ... } }` in both directions. The
  range 0x434 to 0x474 and 0x4ec to 0x534 has retail's instructions and order.
- **Bounding box.** `getBoundingBox` is called through `Character`. GCC 4.4 uses one temporary for equal receiver
  expressions; with the declaration in LevelObject the call overwrites the receiver of `TestRay`, which was
  evaluated before it. An override in the class view of Character gives the second expression.
- **Wall conditions, partly.** The type test must not get the 28 % of a comparison with a constant. When the
  predicate returns the comparison as a value after an early return, the test gets 50 %.

Remaining differences:

1. The branches to 0x4c4 (second object missing or climbable). bbro must visit the block at 0x4c4 before the one at
   0x72, but connect the block at 0x6c with 0x72. This needs equal probabilities for both edges at 0x6c, with the
   block at 0x4c4 more frequent. In attempt 11 the edges are 1062 against 744, because the removed null test of
   the predicate is subtracted on one side; in attempt 10 they are 875 against 1250. A call that disappears after the
   estimates would give exactly this; small predicates are always inlined before them, up to nine callers tested.
2. The first round-corner call, the counter increment and one `persistCollision` call (0x1068 to 0x10bc) and the first
   rotor call (0x57e) stand at other places. Probably a consequence of 1.
3. The spill slots 32 to 68 are exchanged, and the stores for the first ray in the vehicle part (0x2b0 to 0x2ea) have
   another order.

Falsified: null flags computed at the start (12), nested wall conditions (8).

## Round 34 (r34-w7): no attempt used, 13 in total, parked

Attempt 13 was rebuilt unchanged with dumps at commit `d1292551`, where the patch applies: 6108 bytes, 394 marked lines without
the branches. It does not apply to the present source, because `ContactListener::Add` and shared class views are now in the unit.
The first difference is still the branch at +0x5c, as described in round 32, and the spill slots 40 to 68 follow it. No new form
of the wall condition is supported by the dumps.

Two facts for the next visit: `ContactListener::Add` is matched and stands behind this function in the file, and a form of exactly 6116 bytes could
be kept in the unit as an uncredited open extra (docs/BUILDING.md), which puts `numContacts` in its place for `FillPointsFromZone`.

Tools checked: aligned listing and the block order dump. The simulator was not run again.

## Round 35 (r35-w7): one attempt, 14 in total, parked

Attempt 13 was merged into the present source and rebuilt unchanged with dumps: 6108 bytes, 4392 different, 170 marked lines without register numbers. The members of
`Character` keep the names of the unit (`unknown455` is the hurdling flag, `enterFlags[0]` climbing, `enterFlags[1]` the high climb).
With this patch `CollisionMesh::intersectLine` keeps its size but changes some bytes. This must be solved before the function can stand in the unit.

- 14: the predicate `isClimbable` as a `switch` over the type with one case, without the null test: 6100 bytes, 4515 different, 786 marked lines. The listing now agrees up to 0x74
  (attempt 13: up to 0x5a), but the blocks behind it move. GCC turns a switch with one case into a comparison before the prediction pass, so the
  test has 28 percent again. Rejected.

The condition from round 32 still holds: equal probabilities at 0x6c, and the block at 0x4c4 more frequent than the one at 0x72. By the frequencies, a
null test with 15 percent and a type test with 50 percent, without a merge of the two results, would give both. A comparison with a constant always gets
28 percent, unless its value comes out of a call that is inlined after the prediction pass. `UpdateManagedBroadPhase` needs such a call too.

Tools checked: aligned listing, call targets (305 of 305), profile and block order dumps. No further form follows from them.

## Round 36 (r36-w2): no attempt used, 14 in total, parked

Attempt 13 was merged into the present source and rebuilt unchanged with dumps: 6108 bytes, 4392 different, 170 marked lines. `numContacts` no longer
waits for this function, because `UpdateManagedBroadPhase` stands in the unit with retail's size.

The block order simulator was run on this dump with other estimates for the two wall conditions. Retail's order at 0x6c to 0x8c and 0x4c4 to 0x4ea appears when
all of these hold (the test of `first` for null is the one at 0x7a):

- the type test of `second` goes to 0x4c4 with 48 percent or less, or with 50 percent if the null test of `second` has 15 percent;
- the null test at 0x7a goes to the test of `second` with about 48 percent or more (28 in attempt 13).

The second condition is new; round 32 looked only at the first. A null test in front of a call that is still there gets about 30 percent instead of 15, and the
removed paths raise it further. So `isClimbable` was probably a call when the branches were predicted, for both conditions. A plain predicate is too small for that
(see round 32), and no natural larger body is known. That is why no attempt was made.

Next step: a larger static function without `inline` stays a call until after the prediction. This gave good results in `ShouldCollide` (its round 36). Look for a
larger part of the wall condition that can stand in such a function.

Tools checked: aligned listing, profile and block order dumps, simulator.

## Round 37 (r37-w2): attempts 15 to 20, 20 in total, parked at the limit of the visit

Attempt 13 was rebuilt unchanged with dumps: 6108 bytes, 4392 different, 170 marked lines (register numbers ignored). `trace` below is an empty function that is
still a call when the branches are predicted (`ContactTrace<int>::event`, an `extern template` member). It is artificial and only shows which estimates are needed.

| Attempt | Change against 13 | Bytes | Different | Marked | First 0x2b0 bytes |
|---|---|---|---|---|---|
| 15 | trace at the start of `isClimbable` and in the counter block | 6108 | 4392 | 170 | differ at 0x5a |
| 16 | nested `if`s for the walls, `checkedObject`, predicate with two returns and two traces | 6084 | 4421 | 1084 | equal up to 0x74 |
| 17 | `&&` as in 13, null gives true in the predicate, helper `isPlayer` with three early returns | 6156 | 4659 | 1631 | differ |
| 18 | null gives false, `isPlayer` with two calls (inlined late) | 6100 | 4513 | 2055 | equal up to about 0x8c |
| 19 | predicate without null test, result in a variable; `checkedObject`; the water and player state tests in `canPlayerClimb(object)` | 5912 | 3435 | 598 | equal, stack offsets aside |
| 20 (**order patch**) | as 19, the water test outside `canPlayerClimb()` | 5972 | 3481 | 598 | equal, stack offsets aside |

The marked lines of 19 and 20 come almost only from `canPlayerClimb`, which GCC did not inline.

**Estimates that give retail's order.** The simulator was run on the dumps of these attempts. All of these are needed (addresses are offsets in retail):

- 0x58, null test of the second object: 30 percent, so a call follows it. Type test at 0x6c: about 39 to 49 percent for the wall object, without an early return.
- The block at 0x72 needs a frequency of at least 500. If the predicate is inlined late and has a null test of its own, the removed paths take it to 0 (attempt 18), and the
  blocks behind it move.
- `isCurrentPlayer` at 0xb0c and 0x5a8: between 375 and 500, the frequency of the first `roundCorner` block and a round limit of bbro. A null test
  with 85 percent and `isCharacter` with 29 give 401. In attempt 13 it is 291.
- The counter block at 0x10a6 below 375: a call behind the null test of `firstData` and one in the counter block give 361. In attempt 13 it is 440.
- The blocks 0x12ec and 0x1300 (`isInWater` in the wall conditions) below 45, and 0x131a and 0x132a (the 110.0f arms) above 7. The second pair is only possible when the
  player state tests are in a helper that is inlined after the prediction: the caller then keeps its 50 percent for the whole group. Written out, the group leaves 1 or 2.

**Why `canPlayerClimb` was not inlined.** With `-finline-limit=72` an `inline` function may have 36 insns by GCC's estimate. The form of attempt 19 has 46. The form of attempt 20 has
29 and is a candidate, but its calls are cold (block frequency below 1000 of 10000). GCC inlines a cold call only if the code does not grow over all callers: 2 * (size - call) - size
must not be above 0. The call costs 12 and one more for each argument, so with two callers and no argument the limit is 24.
The dump `-fdump-ipa-inline` shows the sizes.

**The null test at 0x7a** stays only when the first wall condition is one `&&` chain whose failing paths meet in one block until the second DOM pass. Nested `if`s (16) and a predicate that
returns true for null (17) let GCC remove it.

Remaining differences: the helper; the spill slots 36 to 72 and with them the stores at 0x2b0 to 0x334; behind 0x5c0 the registers of the wall bodies, which cannot be judged before the helper is inlined.

Next step: attempt 20 with a `canPlayerClimb` of at most 24 insns, or with more arguments (each lowers the growth by 2). For example the player as an argument saves two loads and adds one
argument, which leaves a growth of 1; the hurdling flag (+0x455) as a second argument would give -2. Then replace the traces by natural calls and compare the stack slots. `CollisionMesh::intersectLine` changes some bytes
with this function in the unit, as noted in round 35.

Tools checked: aligned listing, call targets of attempt 13 (305 of 305), profile, vrp1, dom1, dom2, inline and block order dumps, simulator.

## Round 38 (r38-w6): attempts 21 to 26, 26 in total, parked at the limit of the visit

Attempt 20 was rebuilt unchanged first (5972 bytes, 3481 different). Its helper `trace` is now called `contactTrace`, because the unit has a `trace` of its own.

| Attempt | Change | Bytes | Different |
|---|---|---|---|
| 21 | `canPlayerClimb<Side>(object)`, a template with one caller per instance, water test inside | 6116 | 1982 |
| 22 | as 21, early return and an object with an empty constructor (`ContactScope`) in front of the `movementFlags` test | 6116 | 577 |
| 23 | as 22, `mesh` declared behind `distance` and `hit` | 6116 | 581 |
| 24 | as 23, `lift` declared before `limit`; the shape type tested in a nested `if` through `isPolygon` (two returns) | 6132 | 3389 |
| 25 | as 24, the type also tested in the `&&` chain, as before | 6132 | 3380 |
| 26 (**patch**) | as 25, the type in the chain read by `contactShapeType`, which contains an empty call | 6116 | 170 |

Two instances of a template have one caller each, so GCC inlines them after the prediction also at cold calls. That solved the helper of round 37.

**Block frequencies of the wall bodies, confirmed by attempt 26.** The spill slots are given out by the summed frequency of the values, so retail's slots show the
frequencies. The slot simulator reproduces all 185 slots of attempt 23 exactly. Scaled to 10000, by offset of the block in retail, both walls alike:

| Block | Attempt 23 | Attempt 26 | Retail needs |
|---|---|---|---|
| shape type test | 105 | 61 | 50 to 59 |
| camera direction | 29 | 17 | below 20 |
| facing test | 105 | 53 | as in 26 |
| thickness | 53 | 27 | below 30 |
| first `TestRay` | 91 | 45 | 40 to 49 |
| last climbing `TestRay` | 20 | 10 | below 20 |

So one more test with 50 percent stood in front of the wall body when the branches were predicted, and it left no code. The repeated type test and the empty call are
artificial; they only give these estimates. The last row also explains the use of fp at 0x117a to 0x11f6.

Remaining differences of attempt 26:

1. **Slots 32, 36 and 44** are exchanged in a cycle, in many places of the wall bodies. In the simulator, a frequency of 50 to 59 for the type test block of both walls,
   instead of 61, gives retail's three slots and changes no others. 53 is half of 105, so the extra test probably belongs between the height test and the type test.
2. **0x2b0 to 0x334** (the first `mesh->intersectLine`): the registers are retail's since attempt 23, but the second scheduler orders the instructions differently. Retail
   issues the address `vehicle + 840` and the load of `from.Y` first and the stores to `distance` and `hit` late. A simulation of the scheduler gives our order apart from three
   loads in front of the call. The scheduler makes a barrier of the memory access that fills its list of 32; in our form that is the store of `forward.end.Y`. Other statement orders and other
   places for the barrier were searched (random search and about 27000 fixed orders) and did not give retail's order. The cause is open.
3. The operands at 0x826, 0x82a, 0xd6e and 0xd72, two slots exchanged; not examined.

Adding this function to the unit changes bytes of `GetRandomDestination` (same size), and earlier rounds report the same for `CollisionMesh::intersectLine`. Check the
whole unit before it is put in the source.

Next step: a wall condition whose extra test comes before the type test (item 1), then item 2.

Tools checked: aligned listing, profile, optimized, allocation, scheduler and block order dumps, simulators for block order, spill slots, colouring priority and scheduling.
