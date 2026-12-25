# CollisionMesh::intersectRayTriangle research

## Update 2026-12-25: matched

Byte-exact (1056 bytes) in `src/game/world/PhysicAttributes.cpp` without hints, 3 attempts in this visit, 12 in total.

**Shared cause.** `vector3d::crossProduct`, in the form that PhysicAttributes.cpp already has, costs one instruction more inline than
as a call. GCC 4.4.0 therefore inlines it early only while the growth over all calls that are still open is not above the size of the
function itself (15 instructions). With more than 15 calls in the unit the calls stay until the late inliner. A call after `u > determinant` then gives `return false` a probability of 61%, which is retail's block order. No
`__builtin_expect` is needed, and the named result of attempt 9 is refuted. The two functions
`PhysicAttributes::IntersectRayTriangle` and `CollisionMesh::intersectRayTriangle` bring the unit from 12 to 18 calls; with only one of
them the unit has exactly 15 and neither is exact. They were therefore added in one commit.

Two more causes were specific to this function:

- Attempt 10 copied the triangle. `Triangle` has a user destructor here, so every return passes a cleanup block and GCC makes no early
  return prediction. Reading the three indices into integers (attempt 11) left 8 differing bytes.
- The last 8 bytes were the operand order of `edge2.dotProduct(q)`. The merged components of `q` get recycled SSA versions, taken from
  the most recently released names. Reading the arrays through `GameVector::operator[]` creates address temporaries that the first
  forwprop pass releases last. `q` then gets their low versions and becomes the first operand (attempt 12, exact).

The text below is the earlier history. The inactive source it mentions was removed.

Inactive source for `_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_`
(0x2a9a59, 1056 bytes; the third parameter is an `unsigned int` triangle index). No credit.
Flags: default Miami set. Externals: PLT `__aeabi_fsub/fmul/fadd/fdiv/fcmpgt/fcmplt`.

Note: the ledger entry was claimed with a wrong symbol spelling (`...RKNS0_8TriangleERfRS3_`). The address 0x2a9a58 is correct.

## Layout and behaviour

- CollisionMesh +0x0c: vertex array (vector3df*).
- CollisionMesh +0x18: triangle array of three u32 indices.
- The function is the two-sided, division-deferred Moller-Trumbore test (EPSILON 1e-6). Its body is the same as the free `intersectRayTriangle` at 0x2a8dc8, which is owned by the rendering worker.
- Retail copies the triangle and all three vertices by value. The `Triangle tri = triangles[i]` and `vector3df vN = ...` copies are required for the prologue to match.

## Attempts (6)

1. Const references to the vertices: much larger.
2. Vertex copies: prologue closer.
3. **Kept source:** triangle copy as well. Same size (1056 bytes), and every instruction up to +0x13c matches.
4. Negative branch first in source (`if (!(det > EPSILON))`): worse.
5. Separate `if` per return condition: same as attempt 3.
6. Block-scoped tvec: same as attempt 3.

## Remaining difference

Only the basic-block order differs:
- Retail places the shared `return false` block straight after the positive branch's u-checks.
- Next comes the negative branch, then the shared tail. The positive branch's qvec/v continuation is out of line at the end.
- Ours keeps the positive continuation inline, and the false block is at the end.

## Next hypothesis

The cause is likely the branch-probability tie-break in bb-reorder. Compare with the rendering worker's free-function result at 0x2a8dc8, which shares the body.

## Round 21 (r21-d2)

GCC 4.4.0 inlines a function early only if the estimated unit size does not grow. `vector3d::crossProduct` as
`return vector3d<T>(..)` is just inside that limit. Written with a named result (`vector3d<T> result; result.X = ..; return result;`)
it is outside, so the call is still there when the branch probabilities are set, and its values get later SSA versions.
With that change alone all functions now in PhysicAttributes.cpp keep their exact bytes.

The late call after `u > det` turns the probability of `return false` from 39% to 61%. The block-order simulator then gives retail's
complete order, and the u product gets retail's operand order. The operand order of the tail (retail `qvec.c * edge2.c`)
is still open. A form for the unit is written down as the round 21 proposal; it has not been compiled. Attempts: 8 counted (6 earlier, 2 in round 21). In round 21 one snippet repeated the compare, early return and cross product assignment of its positive arm, compiled in the present and in the proposed spelling. Under the stricter snippet rule these count as attempts, although none was compared with retail and the function itself was not compiled in a changed form.
is still open. A form for the unit is written down as the round 21 proposal; it has not been compiled. Attempts: 6 of 6.

## Attempt 9: `RayTriangleNamedCrossProduct.patch`

Round 21, worker r21-x2; one extra compile allowed by the user.
Attempts so far: 9. A miss, worse than the saved form. The result is in `IntersectRayTriangle.md`.

Free recheck 2026-12-25 (not counted): `CollisionMeshRayTriangle.cpp` in today's `tu-physic-attributes`: 1056/1056 bytes, 464 differing bytes.
