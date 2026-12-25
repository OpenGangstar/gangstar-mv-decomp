# createCollisions (0x2d55f4, 608 B)

Free function of CCustomBatchGridSceneNode.cpp (unit `tu-batch-grid`), called with the node, a position, a radius and a box.

## Update 2026-12-25: matched (r29-w5)

The function is in `src/game/rendering/CCustomBatchGridSceneNode.cpp`. Attempts: 7 (1 in this visit).

The saved form differed in 58 bytes, all in the inlined `getSourceSegment`: retail loads the group entry, the group table, the
index, the stride and last the segment array, ours loaded the array first. In the tree dump the array load was the first
statement, because `segments + (...) * segmentStride` evaluates its pointer operand first. Attempt 7 computes the byte offset
into a named local and adds it in the return statement. The array is then loaded last, as in retail, and the function is exact.
`removeCollisions` uses the same helper at once and stays exact; `buildCollisions` keeps its size and its differing bytes.

`buildCollisions` was matched later the same day (BuildCollisions-research.md). `createCollisions` now calls `isCollisionSegment` as well, so that name is no longer listed
under it.

## Findings from the earlier attempts

- `deque::size()` copies only the start iterator: `const iterator first = start; return finish - first;`.
- The box corners are computed as two named vectors, all subtractions first.
- An `int` counter with `static_cast<unsigned int>(i) < count` gives `cmp count, i`.
