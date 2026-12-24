# GS3DStuff::drawShape (0x2933c8, 1080 B), nonmatching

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
