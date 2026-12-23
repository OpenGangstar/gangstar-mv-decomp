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
