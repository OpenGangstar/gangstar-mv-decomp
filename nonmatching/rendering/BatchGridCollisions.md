# removeCollisions, buildCollisions and createCollisions

Source: `BatchGridCollisions.cpp`. They are free functions of
CCustomBatchGridSceneNode.cpp (unit `tu-batch-grid`):

- removeCollisions, 0x2d3a14, 500 B
- buildCollisions, 0x2d5340, 692 B
- createCollisions, 0x2d55f4, 608 B

Status: nonmatching, 6 attempts each (limit reached). All three compile to exactly
the retail size.

## removeCollisions

The source is exact (`--measure`: no non-relocation difference) while buildCollisions is in the
same translation unit. Without it 18 bytes differ: the operands of the comparison in
`std::min(g_collisionIterations, count)` are exchanged, and with them the stack slots sp+0 and sp+4.
Both results were repeated on 2026-12-24 in the current `tu-batch-grid` source; no new form was compiled.

Cause, from the inliner dumps of the two builds: `std::min` is inlined early in both and plays no part.
`queue<void*>::size()`, `queue<void*>::pop()` and `aabbox3d<float>::intersectsWithBox` differ. With one
caller in the file, GCC's early inliner takes them. With a second caller it answers "Not inlining: code
size would grow" and the later inliner takes them. The value `count` comes from `size()`, so this is
probably what changes the operand order. A legitimate context is therefore a second caller of these
helpers, and in this file only buildCollisions and createCollisions use the queues that way.

buildCollisions as an uncredited extra definition compiles to its retail size, leaves every selection of
the unit without a difference, and makes removeCollisions exact at object level. The verifier refuses it:

    extra-only bindings are allowed only on legacy units, not in miami_tu_v1:
    _Z18isCollisionSegmentP25CCustomBatchGridSceneNodePv, _ZN11SSegmentExt7RestoreEv,
    _ZN25CCustomBatchGridSceneNode16CreateCollisionsEPv

createCollisions would need extra-only bindings too (isCollisionSegment, buildCollisions,
g_criticalCollisions, gMutexCreateCollision). The matched static CreateCollisions uses neither the queue
nor the box test.

Once buildCollisions matches, select both: the source of removeCollisions needs no change.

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
