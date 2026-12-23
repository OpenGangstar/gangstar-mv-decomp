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
