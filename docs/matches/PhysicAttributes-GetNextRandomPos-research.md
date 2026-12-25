# PhysicAttributes::GetNextRandomPos research

## Update 2026-12-25: matched

0x2b0ab0, 1,874 bytes, exact in `tu-physic-attributes` together with every other function of the unit. 27 attempts, six of them in round 35
(r35-w6, attempts 22 to 27).

| Attempt | Change | Size | Bytes different |
|---|---|---|---|
| 22 | Form 21 with the wrong-way tests of the second loop written directly, each with its own `continue`, and a repeated `if (next == previous) continue;` behind them | 1878 | 228 |
| 23 | As 22, `chosen` used on in place of the local `edge` | 1886 | 1194 |
| 24 | As 22, the triangle of the turn-round branch from `info.pathSurface / 3`, not from `oldSurface / 3` | 1874 | 39 |
| 25 | As 24, the new surface in an `int` before it is stored, and `pathSurface + pathEdge` in the return | 1874 | 9 |
| 26 | As 25, the repeated test in front of the two wrong-way tests | 1874 | 0 |
| 27 | As 26, `getLaneCount` and `limitLane` as free functions in place of members of `PhysicInfo` | 1874 | 0, unit exact |

What each step settled:

- **The registers r8, r9 and sl.** Round 32 had calculated that the second loop must be left with 37.2 to 39.1 percent. Three tests of 28 percent, each with its own `continue`,
  give 37.3. The listing shows only two. The third is a test that is already known to be false; a pass behind the profile removes it. **This repeated test
  is inferred**: it leaves no code, and nothing but the block frequencies shows it.
- **Its place.** When a redundant test is removed, its block is merged with the next one, which loses its lower frequency. Behind the two real tests this made
  `chosen = i` too frequent (1269 in place of 914). In front of them the frequency is right. `mode` is then sorted before `chosen` when the stack
  slots are given out, so the triangle shares a slot with `mode`, as in retail.
- **The block at +0x64a.** `edge + 1` is the first operand of the comparison and was expanded before the division in the second operand. With the same
  expression in the condition and in the branch, the division has two uses and is a statement of its own in front of the comparison.
- **The constant 0x1fff.** Stored directly, the expression is computed in 16 bits and the constant is loaded before the link. Through an `int` the link comes first.
- **The order of the last sum.** The surface has to be read first, so that the edge has the higher version and becomes the first operand.
- **`CollisionMesh::intersectLine`.** The two member functions in `PhysicInfo` changed 109 bytes of it by their declarations alone. As free functions they do not.
  Three more builds with the text of attempt 26 tested only the place of declarations and are not in the table: the declarations without the function (`intersectLine` still changes),
  `limitLane` defined outside the class (one byte of `CappingCollisionManager::pairExist` changes instead) and the helpers moved up in the file (`intersectLine` still changes).

The text below is the earlier history. The inactive source it mentions was removed.

Inactive patch against `src/game/world/PhysicAttributes.cpp` for
`_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE` (0x2b0ab0, 1,874 bytes).
No credit. The edge scans and the lane arithmetic are adapted from gangstar-wch
69988911f45f44aa0abe5305ed57be7161e1d984, src/game/characters/PhysicAttributes.cpp
(see src/game/world/WCH-LICENSE.txt).

Measured on the object file, not linked: 1,890 bytes against 1,874, 849 listing lines against
851, 136 lines that differ after register numbers are masked and 146 that differ only in
registers. With the patch every other selected function of the unit keeps its retail bytes.
The frame size, the walk over the three edges, the fallback and the lane arithmetic agree with
retail apart from register names and spill slots.

## Facts from the listing

- A neighbour link packs the region in the upper three bits and a third of the surface below.
  Retail shifts it logically in every place.
- The walk evaluates `i + 1` once at the end of each round, before the tests: a `for` loop with
  `++i` as its increment and `continue` in the body gives that code. Separate increments do not.
- `(info.lane * 2 - 1)` is multiplied by the direction and divided by `lanes * 2`; the lane is
  clamped to the lane count before that.
- The instance has a timer at 0x38 that is set to 5000 with the intersection flag.

The call arguments and the record's stride (0xd0) were also read in Ghidra; the points above come
from the listing.

## Attempts (6, the limit)

1. and 2. Standalone files with three-float values (C1, C2, in the history of this directory):
   1,896 bytes, masked similarity 0.639.
3. The function in the unit's class views: 1,878 bytes, 0.893.
4. One shared increment around nested conditions and inline link helpers: 1,884 bytes, 0.762.
5. **Kept:** the walk as a `for` loop, the side offset before the row load, `edge + 1` first in
   the second wrong-way test, `lanes < 1`: 1,890 bytes, 0.920.
6. As 5, with `MATERIAL_TYPE_INTERSECTION` as the first operand and an unsigned link in the
   intersection test, and the lane count as a conditional expression: 1,874 bytes, 0.913.

## Findings

- The intersection test of form 6 agrees with retail except for one spill slot. Its lane count
  does not. The two were not measured apart, so form 5 with only that test is still untried.
- Retail keeps the update of the best edge inside the first loop; ours moves it behind the
  function. In the block reordering dump the update has frequency 210 and its latch belongs to a
  longer trace. The source that makes the update likelier is unknown. The registers of that loop
  (distance in a slot, edge number in fp) depend on it.
- The block `lanes = 1` stands before the first loop in retail and near the end in ours. Its
  frequency is 346 with `lanes < 1`; the reordering pass would need about 403.
- Retail adds the edge before the surface for the base vertex. Writing the sum in that order does
  not change the operands, which follow the SSA names.
- The side offset uses a byte pointer cast. That is a device to order the operands, not evidence
  of the original source, and in the walker's `else` branch it did not change the operand order.

## Round 29 (attempts 7 to 10; 10 in total, two of this visit unused)

The patch now holds form 10 and applies to the present source. Form 5 merged into that source and
rebuilt unchanged gives 1866 bytes, 1442 of them different (literal pool words included).

7. Vertices read through a `HeightmapVertex` reference, plain `s_neighbors[region][side][triangle]`
   without the byte pointer cast, the intersection test of form 6: 1890 bytes, 1435 different.
8. As 7, `info.pathSurface + (info.pathEdge + 1) % 3` for the far vertex and `lanes == 0`: 1874
   bytes, 1383 different.
9. As 8, `const int side`, the second neighbour read with `info.pathEdge` and an unsigned shift,
   an inline helper with an early return for the lane count, another one for the smaller distance:
   1870 bytes, 859 different.
10. **Kept:** as 9 without the distance helper, the lane helper with the table read inside, and the
   wrong-way helpers with two return statements: 1870 bytes, 858 different.

Causes that these forms confirmed:

- Partial redundancy elimination does not carry a pointer over the lane clamp if the source casts
  the vertex to `const short*`, because `&vertex->x` is an address expression. With a reference to
  the struct it carries the loads, and the final sum is computed and stored X, Y, Z as in retail.
- The reassociation pass puts the operand with the higher SSA version first when the ranks are
  equal. The surface index must therefore be read before the edge at the first use. This gives
  `edge + surface` in both base vertices and the load order after the timer store.
- In the branch for a known edge both row offsets are formed at their use, after the division.
  That needs two conversions that value numbering keeps apart: an `int` local in the first
  statement and the `unsigned short` member in the second. The bytes from +0x2e to +0x70 agree
  apart from register names.
- `lanes == 0` has no opcode prediction (comparisons with 0 are skipped), so it gets 50 percent and
  the block `lanes = 1` is placed inline. `lanes < 1` gets 27 percent and the block comes too late.

What is left is block order, and with it the registers. The block reordering simulator reproduces
all forms. It gives retail's order exactly if two values change:

- the block `lanes = 1` (entered from a block of frequency 1281) needs a probability between about
  32 and 47 percent; 39 percent, an early return in a helper that is inlined late, would fit, but
  the helpers of forms 9 and 10 are inlined early and give 50;
- the update of the best edge needs more than 50 percent, or its test needs a frequency of at most
  402 (it has 420) while the first loop keeps 452.

Lowering the overall ratio by dropping the early return prediction at the top does not work: the
block that returns the position would then move forward. The lane shift should be written as
`(flags & 0xc0) >> 6` without a helper that returns int early; form 8 has retail's logical shift
and operand order there, forms 9 and 10 do not have the operand order.

Next: a lane helper that the early inliner refuses, together with a source form that makes the
update likelier.

## Round 30 (r30-w1, attempts 11 to 14; 14 in total, two of this visit unused)

The patch now holds form 12: 1870 bytes against 1874, **739 different** (form 10: 858).

11. A `blocked` flag initialised with `mode == 1 && isWrongWay(...)` in the first loop, the lane count as an inline member
    `PhysicInfo::getLaneCount`, `lanes < info.lane`: 1870 bytes, 743 different. The distance test keeps its frequency of 420.
12. **Kept:** `bool blocked = false; if (mode == 1) blocked = isWrongWay(...); if (blocked) continue;`, and `oldRegion == neighbor`:
    1870 bytes, 739 different. The distance test now has 244, and the update of the best edge stays inside the loop, as in
    retail. The last branch of the wrong-way test is `bne` where retail has `beq`.
13. Form 12 with a `getLaneCount` that reads the table twice, to make it larger: the same bytes as form 12.
14. Form 12 with a default-constructed `destination` that is assigned from the call: 1870 bytes, 780 different. The constructor
    leaves no statement, so its block is merged and the call heuristic still applies.

Confirmed causes:

- The first of the two values in the round 29 list is solved: it was the frequency of the distance test, not the probability of
  the update.
- The profile dump of `getLaneCount` gives the 39 percent that retail's `lanes = 1` block needs, but only in its own copy. The early
  inliner accepts a helper of any size when it has a single caller, because the separate copy disappears. A helper is left to the
  late inliner only if it has more than one call site and is larger than a call. No second user of the lane bits exists in this
  translation unit, and no such symbol is in the library, so a larger helper is not a way forward.

What is left is one block (`lanes = 1`, freq 641, needs about 410 to 602) and the registers r8, r9 and sl, which rotate with it.
The block would also fit at 50 percent if the tail after the fallback had a frequency of 820 to 1204 (it has 1281). That needs
the sidewalk fallback to be entered with about 26 to 49 percent instead of 20.7, for example with only the early-return heuristic (39
percent). Form 14 tried that and failed for the reason given above; a statement that survives between the test and the call of
`GetRandomDestination` would be needed, and the listing shows none.

## Round 31 (r31-w1, attempts 15 to 20; 20 in total)

The patch now holds form 20: 1876 bytes against 1874, **519 different** (form 12: 739). The block order of the
lane count and of the first wrong-way test is solved.

15. Form 12 with the sidewalk material and `destination` as separate locals, `destination` assigned from the call: 1860 bytes,
    1031 different. The return block is split, so neither the early-return nor the call heuristic applies.
16. Form 12 with an unused `vector3df` after the call: 1870 bytes, 745 different. The call heuristic stays alone (29 percent)
    and the tail gets frequency 1147, but `lanes = 1` stays inline. The estimate of round 30 that a tail of 820 to 1204 would be
    enough at 50 percent is therefore wrong.
17. Form 12 with `if (lanes != 0) return lanes; return 1;` in `getLaneCount`: 1886 bytes, 679 different. The block `lanes = 1`
    now stands after the lane store, with its own copy of the lane test, as in retail.
18. Form 17 with two explicit `return true` and a final `return false` in `isWrongWay`, and the lane count written in the
    function body with a conditional expression: 1870 bytes, 1013 different. The helper is right, the conditional expression is
    wrong (it makes two registers of the count).
19. Form 18 with the helper of form 17 again, and a local `lane`: 1882 bytes, 523 different. The lane test still has its operands
    the wrong way round.
20. **Kept:** form 19 with an inline member `limitLane(int count)` instead of the local, and `unsigned short oldRegion`: 1876
    bytes, 519 different. The lane test and its copy agree with retail apart from register names.

Confirmed causes:

- At an even 50 percent the block layout connects the first successor edge. The edge for the true condition comes first, so
  the sense of the source condition decides which arm stays inline.
- Explicit `return true` / `return false` keep the 28 percent of the second wrong-way comparison, because the flag is then a
  constant on every path and jump threading leaves no test. With `return a == b` threading gives that edge 100 percent and the
  final branch comes out inverted.
- The front end puts a plain variable second in a comparison, and the SSA passes put the operand with the lower version
  first. `lanes` therefore comes first only if the member is read in a function that is inlined after the lane count.
- `int oldRegion` makes a second register for the region, which is spilled and loaded again. With `unsigned short` the shift uses
  the loaded value directly, as in retail (+0x63e). But then both comparisons of the last loop have simple operands, they are
  merged into one condition, and the region is tested first. Retail tests the surface first and the region out of line.

What is left: that condition, the choice of registers in the block at +0x64a (retail keeps the triangle in r3 and the edge in r2,
ours r0 and r6) and the rotation of r8, r9 and sl.

Next: form 20 with the last condition as two nested `if` statements, so that the front end cannot merge them.

## Round 32 (r32-w1, attempt 21; 21 in total)

The patch now holds form 21: 1878 bytes against 1874, **507 different** (form 20: 519).

21. **Kept:** form 20 with the last condition as two nested `if` statements. The front end no longer merges them. Block order and
    instructions now agree with retail, apart from registers and what follows from them.

What is left, from the dumps of form 21:

- The registers r8, r9 and sl are rotated. This also causes one extra pair of moves (+0x450, +0x5d4).
- The stack slots sp+24 and sp+28 are exchanged, and reload picks other registers in the block at +0x64a.
- There is one scheduling pair each at +0x3b6 and +0x4c4.

**One cause explains the registers and the slots:** the blocks behind the second loop are too frequent against the loop. The
allocator has to take the GOT base after `next` and the triangle but before `s_neighbors`, so its cost must lie between about 16,800 and
17,408 (ours 20,656). The slot order needs a frequency for `mode` above that of `chosen` (ours 807 against 838). Both ask for a
frequency of about 1298 to 1345 behind the loop, where ours is 1616 (loop header 10000, function entry 2017). This was calculated, not compiled.

The frequency follows from the chance that the test of the wrong-way flag leaves the loop. It must be 37.2 to 39.1 percent. Ours is 50.
Values that known source forms would give, all outside: one 28 percent test and then a flag 36, a flag compared with `> 0` 27,
the first test at 28 and a flag compared with `> 0` lower still, two direct 28 percent tests 51.8, a helper inlined late 40. Three direct 28 percent tests would
give 37.3, but the listing shows only two.

Next: a source form that gives 37.2 to 39.1 percent at that test. Changes in front of the `mode` test are excluded, because its block must
stay near 2500. The top of the function (19.9 percent) and the sidewalk fallback (20.7 percent) must stay as they are.

## Round 34 (r34-w6): rebuilt with dumps, no attempt used (21 in total)

Form 21 was rebuilt in the present unit: 1878 bytes, 507 different, as before.

- **The patch now changes another function:** `CollisionMesh::intersectLine` keeps its size but gets 109 different bytes. Its predecessor in round 21
  did not do this. A match has to settle it as well, probably by the number or order of the declarations that the patch adds.
- The profile dump confirms that the test of the wrong-way flag has only the neutral `continue` heuristic (50 percent). By the rule that combines
  heuristics, 28 and 61 percent together give 37.8 for leaving the loop, which lies in the window of round 32 (37.2 to 39.1). An early return heuristic alone gives
  39.0, also inside. Both need one side of the test to lead to a `return` when the probabilities are set. The present source has none there, and
  the matched sister function in gangstar-wch has none either; no form was derived.
