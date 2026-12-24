# CCustomBatchGridSceneNode::updateCells (0x2d5a04, 1336 B)

Source: `BatchGridUpdateCells.patch`, a patch for the unit's source
`src/game/rendering/CCustomBatchGridSceneNode.cpp`.

Status: object match, not selected and not credited. Attempts so far: 8 (the limit of 6 plus two the user
allowed). A further compile, before attempt 1, had a wrong signature (const position) and produced no
candidate.

Attempt 8 compiles to 1336 bytes and equals retail outside the relocation fields. The other functions
of `tu-batch-grid` stay equal in the same object. The linked bytes were not compared, because the unit
rejects the selection: retail has `updateCells` as a WEAK (COMDAT) function, so it was inline in a
header, and the approved text defines it as an ordinary global function. The missing step is
`inline __attribute__((used))` on the definition and a `kept_weak` entry. That changes the compiled
text, so it needs the user's approval.

Configuration for the unit, already tried up to that check:

- select the symbol (0x2d5a05) and take `SViewRectSub` out of `kept_weak`, since updateCells calls it;
- external functions `doStream` (0x2d58fd), `vector<vector2d<int> >::_M_fill_insert` (0x2d3e45) and
  `__aeabi_ui2f`;
- `local_extras` entry for `_Z17resizeCellsToZeroPSt6vectorIN6glitch4core8vector2dIiEESaIS3_EERKS3_`:
  retail name `_ZNSt6vectorIN6glitch4core8vector2dIiEESaIS3_EE6resizeEjRKS3_.clone.2`, 0x2d3e75, 32 bytes.

| attempt | size | bytes that differ, relocations excluded | form |
|---|---|---|---|
| 1 | 1678 | 878 | SViewRectSub inlined |
| 2 | 1300 | 921 | SViewRectSub noinline |
| 3 | 1322 | 881 | rectangles returned by an inline helper |
| 4 | 1336 | 172 | rectangles from four arguments, `view` copied after `last` |
| 5 | 1336 | 95 | user copy constructor, position in named locals |
| 6 | 1320 | 794 (shifted) | `view(x, y, radius, node)`, named copies |
| 7 | 1324 | 757 (shifted) | all rectangles from `(x0, y0, x1, y1, node)`, one more call level in `toCellX/Y` |
| 8 | 1336 | 0 | as attempt 7, but `last` and `outerLast` come from `getCells`; `view` and `outerView` keep the constructor with the node |

## What attempt 8 settled

Attempt 7 had the operand order of the grid size multiplication wrong for Y0, X1 and Y1 of `last`
and `outerLast`. Its constructor stored `last.X0` before it loaded the grid size again, and that store
may alias the node. `getCells` calculates all four cells before the first store, so GCC reuses the older
size values from `view`, and the older value goes first in the multiplication.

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

## Diagnosis, round 21 (r21-d6, no new attempt)

The saved form was recompiled unchanged.

Only six multiplication operand orders differ. They follow from which size value FRE keeps. A four-float view
rectangle constructor and an inline member that builds `last` and `outerLast` make all sizes load before the first
store. A full proposal exists in the round 21 proposals (0x2d5a04), confidence medium.
