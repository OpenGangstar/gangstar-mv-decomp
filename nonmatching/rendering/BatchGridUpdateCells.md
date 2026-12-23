# CCustomBatchGridSceneNode::updateCells (0x2d5a04, 1336 B)

Source: `BatchGridUpdateCells.cpp`, a copy of the unit `tu-batch-grid` with the candidate
added. The unit's other 23 functions stay equal at measure.

Status: nonmatching, 6 attempts (limit reached). A seventh compile, before attempt 1, had
a wrong signature (const position) and produced no candidate.

| attempt | size | bytes that differ, relocations excluded | form |
|---|---|---|---|
| 1 | 1678 | 878 | SViewRectSub inlined |
| 2 | 1300 | 921 | SViewRectSub noinline |
| 3 | 1322 | 881 | rectangles returned by an inline helper |
| 4 | 1336 | 172 | rectangles from four arguments, `view` copied after `last` |
| 5 | 1336 | 95 | user copy constructor, position in named locals |
| 6 | 1320 | 794 (shifted) | `view(x, y, radius, node)`, named copies |

The preserved form is attempt 6. The three loops and the end are equal from attempt 4 on.

## Remaining difference

In attempt 6 the operand order of the grid size multiplication in `last` and `outerLast`
is wrong: retail has (size, difference), ours (difference, size), which is 8 bytes
shorter per rectangle. Some spill slots of the grid origin and extent are also swapped.
GCC puts the lower SSA version first, so the size from `view` must be older than the
difference in `last`. Both rectangles must therefore be computed at the same inline depth.

Next form: attempt 6 with `last` and `outerLast` returned by the inline helper of
attempt 3, `getViewRect(lastPosition.X, lastPosition.Y, radius)`. Expected, not tested.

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
