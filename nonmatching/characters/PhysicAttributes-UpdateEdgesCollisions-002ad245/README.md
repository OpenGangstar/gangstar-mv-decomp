# PhysicAttributes::UpdateEdgesCollisions research

Inactive patch against `src/game/world/PhysicAttributes.cpp` for
`_ZN16PhysicAttributes21UpdateEdgesCollisionsEi` (0x2ad244, 636 bytes). No credit. The body
teardown is adapted from gangstar-wch 69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/characters/PhysicAttributes.cpp:586 (see src/game/world/WCH-LICENSE.txt).

Measured on the object file, not linked: 624 bytes against 636, 293 listing lines against 301,
86 lines that differ after register numbers are masked and 51 that differ only in registers.
The frame (68 bytes), the slots, the teardown loop, the fan walk and the tail agree in
structure. With the patch every other selected function of the unit keeps its retail bytes.

## Facts from the listing

- The function removes the twelve bodies of the record, adds the shapes of its own three corners,
  adds the outer corner of each neighbour, and walks the triangle fan around each corner.
- The division of the record's surface is unsigned and cut to 16 bits; the division inside the
  walk is signed. The walked surface is therefore an int and the record's a ushort.
- After a step the walk continues with edge 1, without testing the edge count.

Ghidra gave the same control flow; the types above come from the listing.

## Attempts (6, the limit)

1. WCH-shaped walk with `if (++j > 2) j = 0` (worker audio).
2. Interleaved `vertices[]` stores, unsigned int packed values (audio).
3. `for (;;)` around a counted edge loop (audio): 660 bytes, the edge reset is if-converted.
4. The outer loop as `while (surface != kNoSurface)`: 632 bytes, no if-conversion.
5. The outer loop as `while (!finished)`, int surfaces, region compared before surface:
   624 bytes, the walk agrees.
6. **Kept:** as 5, with the own corners read from `vertices[]` instead of three locals: same
   bytes as 5, and the unit's GetRandomDestination no longer changes.

## Findings

- GCC 4.4 merges the header of the outer loop into the inner loop when it only holds PHI nodes
  (mergephi1 and mergephi2). The reset `j = 0` then has one predecessor and becomes branchless.
  A loop condition that only vrp1 or dom1 can remove keeps the header, and if-conversion then
  stops because the branch leaves the inner loop.
- The exits through the flag also give the outer loop several back edges. Without them GCC
  predicts the edge from the edge test to the outer header as a loop branch (86%), and the
  `ble`/`b` pair comes out inverted.
- fold-const turns `a && b` over plain locals into `a & b` and the operands come out reversed.

## Open

- The first corner test: retail compares `own[surface]` with the candidate, this source the
  candidate with `own[surface]`. The order follows SSA version numbers; here the preloaded value
  gets a new, higher number.
- Retail keeps the record's region in r7 and spills the s_neighbors value over the corner loop.
  This source keeps that value in r5 and the region in r8. The schedule of the corner loads and
  of the first division follows from the registers.

## Round 29 (r29-w1): attempt 7, miss

The patch no longer applies to the present unit because the unit has gained `b2World::DestroyBody`, `~Box2DUserInfo` and `Free`; the function body
still compiles there unchanged and gives the same 624 bytes, 418 of them different.

- Attempt 7: the first link read in the statement order of the matched `GetHeight` (`ownNeighbors = s_neighbors[ownRegion]`, then the
  index, then `ownNeighbors[edge][index]`). Same bytes.
- Retail loads `s_neighbors[region]` before the division and ours after it, but this is not the expansion order. In our RTL the load stands before
  the call as well. The row gets the low register r7, and the second scheduling pass moves the load behind the call. In retail the row gets
  r8, which needs a copy from r0 before the call.
- So the whole middle part has one cause: in the loop over the corners of the neighbour, retail gives r7 to the own region, r8 to the third
  corner's address, and leaves the `s_neighbors` value in memory (sp+0). Ours gives r7 to an address, r5 to `s_neighbors` and r8 to the region.
  In the allocator's order for that loop our `s_neighbors` value is taken before the region and the surface; retail must take it after them.
- The first corner test compares the preloaded corner first in retail, so its SSA name comes earlier than the candidate's.

Next: look for a source difference that lowers the weight of the `s_neighbors` value over the corner loop. Attempts so far: 7.
