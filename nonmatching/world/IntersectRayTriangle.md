# intersectRayTriangle research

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
