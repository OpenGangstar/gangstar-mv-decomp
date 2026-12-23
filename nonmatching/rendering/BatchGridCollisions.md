# removeCollisions, buildCollisions and createCollisions

Source: `BatchGridCollisions.cpp`. They are free functions of
CCustomBatchGridSceneNode.cpp (unit `tu-batch-grid`):

- removeCollisions, 0x2d3a14, 500 B
- buildCollisions, 0x2d5340, 692 B
- createCollisions, 0x2d55f4, 608 B

Status: nonmatching, 6 attempts each (limit reached). All three compile to exactly
the retail size.

## removeCollisions

`tryunit --measure` reported no non-relocation difference for this source while
buildCollisions and createCollisions were in the same translation unit. With those two
removed, 18 bytes differ: the operands of the comparison inside
`std::min(g_collisionIterations, count)` are exchanged, and with them the stack slots
sp+0 and sp+4. buildCollisions is the only other user of `std::min<unsigned int>`, so
the likely cause is that GCC inlines a function with one caller differently from one
with several.

Not tried, because the attempt limit was reached: `std::min(count,
g_collisionIterations)`, the argument order buildCollisions uses, and the unchanged
source once buildCollisions matches.

## buildCollisions

82 non-relocation bytes differ, all from one block placement: the
`node->CreateCollisions(segment->index)` block (types 6, 9 and 10).

- retail: `cmp r2, #10; beq <end of function>`, body creation falls through
- ours: `cmp r2, #10; bne <body creation>`, the call falls through

The register choices at 0x1da and 0x236 also differ.

Cause, from the `profile` and `bbro` dumps: GCC predicts the test
`6 || 9 || 10` at 50/50, because both arms start with a call. Jump threading then
takes the edge of type 1 from the body-creation arm and leaves it with
probability 0. Retail fits when only the CreateCollisions arm has a call in its first
block (71 percent for the other arm). Swapped arms, an early `continue` and a
redundant `else if (ext->body)` did not give that result.

## createCollisions

58 non-relocation bytes differ, from 0x128 to 0x18a: the inlined segment lookup.
Retail loads the segment array and the stride (mesh +8 and +112) after the
group and range; ours loads the array first. The registers and stack slots of
those two values are swapped as a result. Everything before and after is equal.

## Findings

- `deque::size()` copies only the start iterator: `const iterator first = start;
  return finish - first;`. The label at the end of the inlined copy constructor keeps
  the loads of `cur`, `last` and `node` out of the size expression.
- `if (!box) continue; if (isCollisionSegment(...)) {...}` puts the segment work out
  of line, after the loop latch and the epilogue.
- The box corners are computed as two named vectors, all subtractions first.
- An `int` counter with `static_cast<unsigned int>(i) < count` gives `cmp count, i`.
- A second view of the segment pool (`SSegmentPool`) stops GCC from reusing the array
  and stride of the first lookup in removeCollisions.
