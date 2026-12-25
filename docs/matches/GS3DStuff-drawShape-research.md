# GS3DStuff::drawShape (0x2933c8, 1080 B): research record

Update 2026-12-25: matched in `src/game/rendering/GS3DStuff.cpp` (round 30, attempt 14 in total, the third of this round).

The last difference was the operand order of the two additions of the body position in the vertex loop. GCC puts the operand with the
lower SSA version first, so the two loads of the position need higher versions than the rotated coordinates (72 and 79). In the matching
form the outer position is two plain floats, `positionX` and `positionY`, and the polygon arm reads `body->GetPosition()` once into a
local `b2Vec2` and copies its members. The scalars of that local vector are made by the early SRA pass, after the names of the loop, and get 88 and 106.
FRE then uses them in place of the two floats, and y is loaded before x, as in retail.

| Attempt | Size | Change | Result |
| --- | --- | --- | --- |
| 12 | 1092 | the axis ends through `b2Vec2 operator+` | worse; the operator is inlined early, so `position` is split at the same time as before |
| 13 | 1080 | two floats, `GetPosition()` called for each | x is right, y still gets a recycled lower version (65), because the scalar of the first copy is unused and removed |
| 14 | 1080 | two floats, one local vector | exact |

Declaration order: the new declarations changed the order of two initial moves in `GS3DStuff::TestSegment` (11 bytes), which
depends on declaration numbers. `b2CircleShape` therefore stands directly before `drawShape`.

# Earlier notes (the source file they name was removed)

Source: `GS3DStuffDrawShape.cpp`, with the class view in
`GS3DStuffOpenBodiesView.cpp`. Measured inside the source of `tu-gs3dstuff`,
never linked. 6 attempts (limit reached).

| Attempt | Size | non_reloc_diff | Form |
| --- | --- | --- | --- |
| 2 | 1076 | not recorded | |
| 3, 4 | 1088 | not recorded | |
| 5 | 1088 | 768 | `if` / `else if` on the shape type |
| 6 | 1084 | 718 | `switch` on the shape type, the loop adds `position`; kept |

The shape type is a `switch`. It gives the polygon arm a third of the frequency
instead of 14%, which moves the `z + 200` block behind the block of the last edge
and gives r8 to `shape`, r7 to `z` and r5 and r6 to the temporaries, as in retail.
Lines that a diff of the listings marks fell from 434 to 108. The byte count hides
this because the code is 4 bytes longer from the circle arm on.

What is left:
- the circle arm loads `shape` into a register once more than retail;
- the body position is loaded x first; retail loads y first. Attempt 5, which had
  the same assignment, loaded y first, so this comes from adding `position` in the
  loop instead of `body->m_xf.position`;
- in the loop retail has `fmul(R.col1.x, local.x)` for the first product and
  `fadd(rotated, position)`. Both attempts have the operands the other way round;
- register and scheduling differences in the branch for bodies without an owner,
  from 0x354 on.

Attempts missing from the table have no recorded size.

Free recheck 2026-12-25 (not counted), `GS3DStuff::drawShape` (0x2933c8): `GS3DStuffDrawShape.cpp` in today's `tu-gs3dstuff`: 1084/1080, 718 differing bytes.

## Round 29 (2026-12-25): 1080 of 1080 bytes, four instructions differ (attempts 7 to 11, 11 in total)

The kept form is now attempt 9. It needs `b2Vec2 b2Body::GetPosition() const { return m_xf.position; }` in the view.
Relocations apart, everything is equal except the operand order of the two additions of the body position in the vertex loop:
retail has `fadd(rotated, position)`, we have `fadd(position, rotated)`.

| Attempt | Size | Change | Result |
| --- | --- | --- | --- |
| 7 | 1084 | position through `GetPosition()` by value | y is loaded before x, as in retail |
| 8 | 1080 | circle centre by const reference, not copied | the second load of `shape` is gone |
| 9 | 1080 | `case e_polygonShape` before `case e_circleShape` | all registers of the circle arm and of the last part, and the products of the loop, become retail's; **kept** |
| 10 | 1076 | loop: `rotated` vector and `operator+` | worse, the two additions are merged into the products |
| 11 | 1076 | loop: one `vertex` vector updated in place | same bytes as attempt 10 |

Cause of the rest: GCC puts the operand with the lower SSA version first. The two loads of the body position get versions 48 and 50
(the freed numbers of the two copy statements), the rotated coordinates 64 and 71. Retail needs a load with a higher version, although it stands
before the loop. That is possible when the vector `position` is split into scalars only by the late pass, which happens
if its address is still needed after the early inliner (a const reference to a function that only the main inliner
expands). No natural form of that kind was found; `x`/`y` must stay plain floats that are changed in place.
