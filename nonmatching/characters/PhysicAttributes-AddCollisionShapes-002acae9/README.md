# PhysicAttributes::AddCollisionShapes research

Inactive patch against `src/game/world/PhysicAttributes.cpp` for
`_ZN16PhysicAttributes18AddCollisionShapesEit` (0x2acae8, 1,884 bytes). No credit. The control
flow and the wall polygon are adapted from gangstar-wch 69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/characters/PhysicAttributes.cpp (see src/game/world/WCH-LICENSE.txt). The Box2D
definitions follow Box2D 2.0 (zlib licence, Erin Catto) and the views in CoverObject.cpp.

Measured on the object file, not linked: 1,884 bytes against 1,884, 827 listing lines against
835, 374 lines that differ after register numbers are masked and 184 that differ only in
registers. With the patch every other selected function of the unit keeps its retail bytes.

## Facts from the listing

- The shape type at polygon+4 is stored as a word. The unit has no `-fno-short-enums`, so the
  view declares it as an int.
- Retail reloads the CLIFF row of `s_heightmapIndex` before each of the three corners. The source
  therefore reads the table every time, through the same vertex helper as GetHeight; a local
  row pointer is wrong.
- The search loop falls into the corner code even when no corner matches, and the index
  `triangle + corner` is computed again there.
- The four vectors are zeroed at entry, in the order first, second, third, direction.

## Attempts (6, the limit)

Forms 1 to 4 were standalone files, measured by a count of bytes; they are in the history of
`physic-attributes-add-collision-shapes-c4`.

1. First WCH-derived form: 1,696 bytes.
2. The type as a word: 1,696 bytes.
3. The neighbour test in both arms of a switch: 1,712 bytes.
4. Minimum and maximum through helpers that return references: 1,868 bytes.
5. In the unit's class views with the shared vertex helper and no row pointer: 1,896 bytes,
   masked similarity 0.697. The exit of the search loop is still duplicated.
6. **Kept:** the index of the search loop as an unsigned sum, `(corner + 1) % 3` before the
   triangle, a reference to the record in the body scan and to the velocity: 1,884 bytes, 0.775.

## Findings

- With an int index in both places PRE computes `triangle + 3` on the exit edge and duplicates the
  corner code. An unsigned index in the loop makes the two sums different expressions and gives
  the retail join.
- The reference to the record in the body scan gives retail's byte offset (0 to 48) in a register.

## Open

- The frame is 316 bytes against 308: two spill slots too many. Retail keeps the direction's
  address in fp and `this` in a slot; ours does the opposite.
- Retail places the first arm of the switch before the second. Ours enters at the end of the
  edge loop, so the blocks up to the body scan are rotated.

Free recheck 2026-12-25 (not counted): `PhysicAttributesAddCollisionShapes.patch` in today's `tu-physic-attributes`: 1884/1884 bytes, 1381 differing bytes.
