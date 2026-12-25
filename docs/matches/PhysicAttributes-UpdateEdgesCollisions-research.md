# PhysicAttributes::UpdateEdgesCollisions research

## Update 2026-12-25: matched

Matched in round 34 (r34-w6) in `src/game/world/PhysicAttributes.cpp`, unit `tu-physic-attributes`, 636 of 636 bytes, after 20 attempts (4 in this round).

| Attempt | Change | Bytes different (always 636) |
| --- | --- | ---: |
| 17 | form 14, `vertices[edge]` in a local before the row pointer of the next region | 1 |
| 18 | form 17 with every link, index row and record field read again in place of the locals | 1, the same bytes |
| 19 | form 17, the row of the neighbour and the first own corner in locals before the corner loop | 1, the same bytes |
| 20 | form 19 with `firstCorner != candidate` | 0 |

- The last byte was the operand order of the first corner test. When PRE lifts the load out of the loop, the value gets a fresh SSA name (399) and `fold`
  puts the older candidate first. Form 18 released 42 more names, but the name stayed fresh. A local in front of the loop has a name older than the
  candidate, so the order of the source survives.
- Attempt 16 failed because its local stood in front of the whole index expression of the neighbour. With the neighbour's row pointer in front of the local, `region * 4`
  is computed first, and expansion moves the single-use row load back to its use, as retail has it.
- That only the first corner has a local is inferred from the code.

The text below is the earlier history. The inactive source it mentions was removed.

**Current state (round 32, 2026-12-25, 16 attempts in total):** the patch holds attempt 14, 636 of 636 bytes with 49 different
(form 8 had 624 bytes and 406 different). Read "Round 32" at the end first.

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

## Round 30 (r30-w1): attempts 8 to 10, structure solved, registers left

The patch is now attempt 8, made against the present unit. Attempt 7 rebuilt unchanged: 624 bytes, 418 different.

| Attempt | Change | Size | Bytes different |
|---|---|---|---|
| **8** | the corner loop reads `s_heightmapIndex[region][surface + k]` and `s_heightmapIndex[ownRegion][ownSurface + 0, 1, 2]` directly, without row pointers | 624 | 406 |
| 9 | as 8, with `previousSurface` and `previousRegion` initialised at the top and used in place of the two own values | 620 | 404, but the values share one register with the walk, which retail does not do |
| 10 | as 8, link and next as `unsigned int`, the corner loop reads `current.region` and `current.surface` | 624 | 406, the same bytes as 8 |

With attempt 8 every block has retail's operations in retail's order: the own row is read before the neighbour's row, and the address of the second corner is added
as in retail. The missing 12 bytes are register copies. Two things are left:

1. Allocation in the loop over the three edges. Taken from the callee-saved registers, retail's order is surface r4, `region * 4` r5, `s_neighbors` r6, own region r7,
   row r8. Ours is surface r4, `s_neighbors` r5, `region * 4` r6, row r7, own region r8. In the allocator dump the
   spill priorities are 20 (surface), 14 (`s_neighbors`), 13 (`region * 4`), 3 (own region) and 3 (row). So `s_neighbors` and `region * 4` are nearly equal,
   and the own region has to rise above the row and the corner addresses. The second corner's address then goes to ip and the third one's to r8 as in retail,
   and the reload of their addresses pushes `s_neighbors` out of r6 to sp+0.
2. The first corner test. All three tests are built with the own corner first. In ours copy propagation puts the value preloaded by the redundancy pass
   into the first test, and that name (393) is newer than the candidate (119), so the operands are exchanged. In retail that name must be a recycled one below the
   candidate's. No name is free at that point in attempts 8 and 10.

Next: a source form that uses the own region once more in the edge loop, or that releases at least 14 names after the loop header copy. Attempts so far: 10.

Round 31, 2026-12-25 (r31-w1): form 8 was rebuilt in the present unit, 624 bytes and 406 different as before. No attempt used (10 in
total); the dumps suggested no new form.

## Round 32 (r32-w12): attempts 11 to 16, parked, 16 in total

| Attempt | Change | Size | Bytes different |
|---|---|---:|---:|
| 11 | form 8, corner test as `if (a or b or c) continue; Add; break;`, and the last branch as `if (none of the vertices) { step } else finished = true;` | 636 | 435 |
| 12 | form 8, the three corner comparisons in an inline predicate | 648 | 426 |
| 13 | form 8 with the exchanged last branch and `int` for `region`, `previousRegion` and `nextRegion` | 636 | 51 |
| **14** | form 13 with `unsigned int` for `link` and `next` | 636 | 49 |
| 15 | form 14 without the local `nextIndices` | 636 | 49, the same bytes |
| 16 | form 14 with `vertices[edge] ==` first and the own first corner in a local before the loop | 632 | 295 |

Confirmed:

- **The regions of the walk are `int`, like its surfaces.** With 16-bit variables the own region has too few uses in the allocator's
  order. With `int` (and the exchanged branch) the allocation of round 30's point 1 is retail's, the third corner's address goes to r8 and
  the `s_neighbors` value to sp+0. Attempt 13 changed both things at once. Attempt 11 shows that the exchanged branch alone does not do it.
- The packed links are unsigned: retail shifts them with `lsrs`, attempt 13 with `asrs`.
- The corner test must stay `if (x != a && x != b && x != c) { Add; break; }`. The other two forms put the call inside the loop.
- A local for the own first corner is wrong: the neighbour's `region * 4` moves behind the own row.

What is left, two causes:

1. 0x2ad39c (`cmp r2, r0`, retail `cmp r0, r2`): as before, the SSA name of the preloaded corner (399) must lie below that of the candidate (119).
2. 0x2ad3f0 to 0x2ad491: retail reads `vertices[edge]` before it loads the row of the next region. Ours loads the row first. The reload registers of
   the following blocks are only shifted by this one place. The order of the operands in the source has no influence (attempt 16).

Next: read `vertices[edge]` into a local before the row pointer, after the comparison with the previous triangle (not compiled).
Call targets (`callees.py`): 11 of 11, no difference.
