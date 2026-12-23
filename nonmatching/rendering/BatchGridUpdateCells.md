# CCustomBatchGridSceneNode::updateCells (0x2d5a04, 1336 B)

Source: `BatchGridUpdateCells.cpp`, a copy of the unit `tu-batch-grid` with the candidate
added. The unit's other 24 functions stay equal at measure.

Status: nonmatching, 7 attempts (the limit of 6 plus one attempt the user allowed). A seventh compile, before attempt 1, had
a wrong signature (const position) and produced no candidate.

| attempt | size | bytes that differ, relocations excluded | form |
|---|---|---|---|
| 1 | 1678 | 878 | SViewRectSub inlined |
| 2 | 1300 | 921 | SViewRectSub noinline |
| 3 | 1322 | 881 | rectangles returned by an inline helper |
| 4 | 1336 | 172 | rectangles from four arguments, `view` copied after `last` |
| 5 | 1336 | 95 | user copy constructor, position in named locals |
| 6 | 1320 | 794 (shifted) | `view(x, y, radius, node)`, named copies |
| 7 | 1324 | 757 (shifted) | all rectangles from `(x0, y0, x1, y1, node)`, one more call level in `toCellX/Y` |

The preserved form is attempt 7.

## Remaining difference

Attempt 7 differs from retail in one thing only: the operand order of the grid size
multiplication for Y0, X1 and Y1 of `last` and of `outerLast`. Retail multiplies (size,
difference), ours (difference, size), which is 2 bytes shorter each time, 12 bytes in all.
Every other instruction is equal, spill slots and additions included.

Cause, from the dumps: the constructor stores `last.X0` through its `this` pointer before it
loads the grid size for Y0. That store may alias the node, so FRE does not replace the later
size loads with the older values from `view`. X0 comes before the first store and is right.

Next form, not tested: keep `view` and `outerView` as they are, and return `last` and
`outerLast` from an inline member that calculates all four cells before it constructs the
rectangle, `SViewRect getCells(float x0, float y0, float x1, float y1) const { return
SViewRect(toCellX(x0), toCellY(y0), toCellX(x1), toCellY(y1)); }`. It must be inlined at the
same (late) stage as the constructor of `view`.

## Findings

- Retail computes `view`, then computes and stores `last`, then stores `view`: the
  rectangle passed is a copy made after `last`. The label at the end of the inlined
  constructor of `view` keeps its values from being moved to the stores.
- The copy must be a named variable. With a temporary, the scheduler does not move the
  loads of the spilled values above the stores.
- The copy constructor stores X0, Y0, X1, Y1 in order; the implicit copy stores in reverse.
- `SViewRectSub` needs `noinline` here; GCC inlines it otherwise.
- The call to `vector<vector2d<int> >::resize` is a local clone (0x2d3e74, size argument
  folded to 0), of the same shape as the one `resizeSegmentsToZero` stands in for.
- `view` needs X + radius but radius + Y. GCC puts the older SSA name first, so the source
  reads X, then uses radius, then reads Y: the arguments are `position.X - radius`,
  `position.Y - radius` and so on, not the plain coordinates.
- The spill slots of the grid origin and extent follow the declaration order of the inlined
  temporaries, and each inline level reverses that order. Retail's order needs three levels
  for the cell calculation (`scaleX` in `toCellX` in the constructor).
