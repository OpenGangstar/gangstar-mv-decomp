# Static CCustomBatchGridSceneNode::CreateCollisions (0x2d094c, 1100 B)

The overload with nine arguments, which builds the body of one collision triangle or quad.
Source: `BatchGridCreateTriangle.cpp`, a copy of the unit `tu-batch-grid` with the
candidate added. The unit's other 23 functions stay equal at measure.

Status: nonmatching, 6 attempts (limit reached). Ours has the retail size, 1100 bytes.

One instruction differs. For the x coordinate of a quad's centre, retail adds
`d.X + (a.X + b.X + c.X)`, ours `(a.X + b.X + c.X) + d.X`:

    retail 0x2d09c8   adds r1, r0, #0 / ldr r0, [sp, #28]
    ours              ldr r1, [sp, #28]

The byte count that `--measure` gives (632) is only the shift of two bytes that follows.

| attempt | bytes that differ, relocations excluded | change |
|---|---|---|
| 1 | 155 | first form |
| 2 | 126 | shape type stored as int, not as a short enum |
| 3 | 75 | the static counter counts quads only |
| 4 | 551 | centre as b2Vec2, arms of the oneSided test swapped |
| 5 | 551 | extern template std::min: bytes identical to attempt 4 |
| 6 | 632 (one instruction, then shifted) | arms swapped back, `d != vector3d(0, 0, 0)` |

## Next form

GCC puts the older SSA name first. In attempts 1 to 5 `d.X` was read in the function itself,
was older than the sum, and this addition was right. In attempt 6 it is read in the inlined
operator and is newer. Expected to work, not tested: for the first test only, a local
`const bool quad = d.X != 0.0f || d.Y != 0.0f || d.Z != 0.0f; if (quad)`, and the operator
for the second test.

## Findings

- The test on `d` must be made through a merged 0/1 value. That gives the quad a
  probability of 50 percent, not 87.5, which fixed all stack slots and registers.
- IRA orders spill slots by the summed frequency of the pseudos that share a slot.
- A triangle is one-sided: with the flag set the heights are -999999 to max(z), else
  min(z) to 999999, and the winding is reversed.
