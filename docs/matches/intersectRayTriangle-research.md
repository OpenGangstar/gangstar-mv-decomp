# intersectRayTriangle research

## Update 2026-12-25: matched

Byte-exact (1020 bytes) in `src/game/world/PhysicAttributes.cpp` without hints, attempt 11 (1 in round 30).

**Cause of the last 6 bytes.** `edge2.dotProduct(qvec)` puts the lower SSA version first. The merged Z, Y and X components of `qvec`
get recycled versions, last released name first. The first ccp pass walks each block backwards and releases dead names on the way, so
names that die in the last block *before* `out = orig + dir * t` are reused before the address temporaries of that statement. The
published Moller-Trumbore code ends with `u *= inv_det; v *= inv_det;`. Both results are dead here, they leave no instruction, and
they release exactly the two low versions that retail shows.

The text below is the earlier history. The inactive source it mentions was removed.

Inactive source for `_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_`
(0x2a8dc9, 1020 bytes). No credit. Reconstructed from Miami retail assembly:
two-sided Moller-Trumbore test (deferred division) with EPSILON 1e-6,
writing `t` and the hit point `orig + dir * t`. Externals: PLT `__aeabi_fsub`,
`__aeabi_fmul`, `__aeabi_fadd`, `__aeabi_fcmplt`, `__aeabi_fcmpgt`, `__aeabi_fdiv`.

The vector type uses the WCH-established native-expression `crossProduct`
(signed products plus adds) and the user-defined copy constructor/assignment.

Kept source: same size (1020), same call sequence and block layout. The only
remaining differences (68 normalized lines) are commutative operand order:
- `u = tvec . pvec` in both branches: retail `fmul(tvec.c, pvec.c)`, ours
  `fmul(pvec.c, tvec.c)` (writing `pvec.dotProduct(tvec)` changes nothing);
- the tail `t`/hit-point block allocates r6/r7 the other way round.

## Attempts (6)

1. Straight M-T, `vert[i] - vert[0]` operands, Irrlicht subtraction cross product: cross products use fsub; 385 vs 419 instructions.
2. WCH `crossProduct` and copy ABI: call sequence matches, layout differs (branch-1 continuation inline).
3. `__builtin_expect(u < 0 || u > det, 1)` in branch 1: continuation moved to the end, but only the first compare stays inline.
4. **Layout kept:** `u < 0.0f || __builtin_expect(u > det, 1)`: block layout identical to retail.
5. **Kept:** `const vector3df v0 = vert[0], v1 = vert[1], v2 = vert[2]` copies: prologue loads identical, size matches, 68 lines left.
6. `pvec.dotProduct(tvec)`: no change.

## Next hypothesis

Retail puts tvec first in the u products, which suggests pvec components are
reloaded from memory (later SSA versions) rather than kept as SRA scalars.
Try keeping pvec addressable (e.g. pass it by reference to an inline
accessor/`operator[]`, or declare it at the top and assign it with the
member-wise `operator=`), and check the tail r6/r7 order afterwards.

## Diagnosis r20-regs1: cause confirmed, no proposal

The saved form was recompiled unchanged with tree dumps. GCC puts the SSA name with the lower version first in a
product. The components of `pvec` have versions 79, 87 and 95, those of `tvec` 110, 113 and 116, in the order
in which the calls are inlined. Retail needs `pvec` above `tvec`, and `tvec` above `edge1` as here. One possible
reason is that `crossProduct` is inlined in a later pass than `operator-`. This is a guess, it was not tested, and it
does not explain the exchanged r6/r7 in the tail. The form also still contains `__builtin_expect`.

## Round 21 (r21-d2)

GCC 4.4.0 inlines a function early only if the estimated unit size does not grow. `vector3d::crossProduct` as
`return vector3d<T>(..)` is just inside that limit. Written with a named result (`vector3d<T> result; result.X = ..; return result;`)
it is outside, so the call is still there when the branch probabilities are set, and its values get later SSA versions.
With that change alone all functions now in PhysicAttributes.cpp keep their exact bytes.

This confirms the guess of r20-regs1 that `crossProduct` is inlined in a later pass. It explains the operands of u and makes the
`__builtin_expect` unnecessary, because `return false` then has 61% after `u > det`. The tail (mixed operand order, r6/r7) is still
open. A form is written down as the round 21 proposal; it has not been compiled. Attempts: 8 counted (6 earlier, 2 in round 21). In round 21 one snippet repeated the compare, early return and cross product assignment of its positive arm, compiled in the present and in the proposed spelling. Under the stricter snippet rule these count as attempts, although none was compared with retail and the function itself was not compiled in a changed form.
open. A form is written down as the round 21 proposal; it has not been compiled. Attempts: 6 of 6.

## Attempt 9: `RayTriangleNamedCrossProduct.patch`

Round 21, worker r21-x2; one extra compile allowed by the user. The patch replaces `vector3d::crossProduct` by a form with a named
result and adds the three ray/triangle functions without `__builtin_expect`. Attempts so far: 9 for each of the three
functions (six forms, two compiler snippets, this form).

| Function | Size | Bytes that differ outside relocations |
|---|---|---|
| `intersectRayTriangle` (0x2a8dc8) | 976, retail 1020 | 555 |
| `PhysicAttributes::IntersectRayTriangle` (0x2a91c4) | 984, retail 1036 | 597 |
| `CollisionMesh::intersectRayTriangle` (0x2a9a58) | 920, retail 1056 | 532 |

This is worse than the saved forms. The frames are larger than retail's (0x64 against 0x3c bytes in the free
function, 0x5c against 0x34 in the CollisionMesh one), and in the free function edge1 is also stored in a memory
temporary, where retail keeps only its components. With the three functions in the unit, two selected functions
change as well: `GetHeight(int, ...)` (4234 bytes against 4474) and `AddDynamicCollisionShapes` (600 bytes, 42 differ).
The shared change was therefore reverted.

Free recheck 2026-12-25 (not counted): `IntersectRayTriangle.cpp` in today's `tu-physic-attributes`: 1020/1020 bytes, 40 differing bytes.

## Attempt 10 (round 29, r29-w1): 6 bytes left, no hints

`IntersectRayTriangle.cpp` now holds this form: the body of attempt 9 with the unit's unchanged `crossProduct`, compiled in
PhysicAttributes.cpp together with the two sibling functions, which are matched now. 1020 of 1020 bytes, 6 differ
(0x2ce, 0x2d2, 0x2e0 to 0x2e5). Attempts so far: 10 (1 in this visit). The cause of the block order and of the operands of `u` is
described in `docs/matches/CollisionMesh-intersectRayTriangle-research.md`: more than 15 `crossProduct` calls in the unit keep the calls
until the late inliner, so `__builtin_expect` is not needed.

**What is left.** In `edge2.dotProduct(qvec)` retail has `edge2.X * qvec.X`, `qvec.Y * edge2.Y` and `qvec.Z * edge2.Z`; this form has
`edge2` first three times. The first operand is the one with the lower SSA version. The merged components of `qvec` are made in the
early SRA pass from recycled versions, in the order Z, Y, X, beginning with the version that was released last. In this form these are
168, 175 and 195, the address temporaries of `out = orig + dir * t`, against 69, 66 and 63 for `edge2`. Retail therefore has exactly two
low versions released after them. In `CollisionMesh::intersectRayTriangle` the same effect came from address temporaries of the kind
`&this->member`, which the first forwprop pass releases. So this function should contain exactly two such temporaries (or two other
early released names) that belong to its own body and do not change the code. The plain accesses `vert[1]` and `vert[2]` do not
make any, because they are pointer additions. Making `tvec`, `u` and `v` local to the two arms does not change these versions and was not
compiled.

Next visit: find the two temporaries, then compile that form only.
