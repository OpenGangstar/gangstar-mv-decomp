# PhysicAttributes::AddCollisionForTri research

Inactive source for
`_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt`
(0x2b02bc, 1020 bytes). No credit. Uses the PhysicAttributes.cpp class views plus:

- `static void CCustomBatchGridSceneNode::CreateCollisions(const vector3df&, const vector3df&,
  const vector3df&, bool, void*, std::vector<b2Body*, GameAllocator<b2Body*> >*,
  const vector3df&, int, bool)`

Measured diff: 1020 code bytes against 1018, 501 normalized lines. The frame size, the call
sequence and the operand order agree. The differences are the register and spill slot
choice from the first instruction on, and the placement of three blocks: retail moves the
CreateCollisions call and the last comparison of the second vertex test out of line, and
keeps the last comparison of the third test in line; this source does the opposite.

## Attempts (6)

1. All three vertex tests retest both vertices: 1042 bytes, one more saved flag.
2. Each nested test only adds the new vertex: frame size as retail.
3. The CreateCollisions offset passed by reference (its mangled name requires it).
4. Early returns after the area test and the first slope test: same bytes as 3.
5. The slope test as an inline helper returning bool: same bytes as 3.

## Next hypothesis

GCC gives the edge to CreateCollisions 39% (early-return and call heuristics combined). The
block only moves out of line below one third, so retail does not see an early return there.
Look for source in which the blocks after the slope test do not lead straight to the
function's return.

## Round 21 (r21-d2, no attempt used)

GCC 4.4.0 inlines a function early only if the estimated unit size does not grow. `vector3d::crossProduct` as
`return vector3d<T>(..)` is just inside that limit. Written with a named result (`vector3d<T> result; result.X = ..; return result;`)
it is outside, so the call is still there when the branch probabilities are set, and its values get later SSA versions.
With that change alone all functions now in PhysicAttributes.cpp keep their exact bytes.

This function calls `crossProduct` before the area test, so the named form should be part of the next attempt. Its effect on the three
moved blocks was not examined. Attempts: 6 of 6.

## Round 21 (r21-d14, no attempt used)

The saved form was compiled again unchanged in the unit (1022 bytes with its pool against 1020). A profile dump answers the question
above: the late-inlined `crossProduct` does not explain the moved blocks. The call heuristic only applies to a block that is dominated
by the test and starts with the call. The block with `crossProduct` has four predecessors and is not dominated by any of the
early-return tests, so its probabilities stay the same. The named form can still change SSA versions and with them registers.

The edge to CreateCollisions is at 39% because the early-return heuristic (61%) is combined with the call heuristic (29%). Without the
early return it would be 29%, below the third that keeps the block in line. What removes the early return in retail is not known.
Retail also has the third vertex test in line and the second one out of line, which needs different frequencies for the two. One
possibility is that retail tests the first vertex again and GCC threads that test, but this was not shown. Attempts: 6 of 6.
