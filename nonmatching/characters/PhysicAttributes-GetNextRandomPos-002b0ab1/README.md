# PhysicAttributes::GetNextRandomPos research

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
