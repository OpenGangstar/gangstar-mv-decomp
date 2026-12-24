# CollisionHelpers::Segment2D::getClosestPoint

Miami `_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf`, a
306-byte Thumb function at 0x29c794 (GOT-free). It is the 2D sibling of
`CollisionHelpers::getClosestPoint` (0x29c638), which is EXACT in
src/game/world/CollisionHelpersClosestPoint.cpp. Both share the same clamp
structure, which flips with the sign of the squared length.

Flags: the default Thumb set (`-O2 -march=armv5te -mthumb -fPIC
-ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables
-fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`). The
externals are the soft-float PLT helpers `fsub`, `fmul`, `fadd`, `fdiv`,
`fcmplt` and `fcmpgt`.

Best result: 298 bytes against retail's 306, with the first difference at
0x24. The control flow and all three return blocks match. Two differences
remain:

1. The registers for direction.x and direction.y are swapped (r7/r5 here,
   r5/r7 in retail).
2. The interpolated result. Retail computes both `ratio * d` products before
   both additions and keeps the first sum live. That accounts for the 8 extra
   bytes. GCC instead finishes y (multiply, add) and then x.

Six attempts:
1. Ternary conditions on the sign (this was larger).
2. Explicit nested if/else, the archived form.
3. Box2D named-return operators.
4. Scalar dx/dy locals.
5. Computing the offset vector before the direction.
6. `start + ratio * direction`.

Next hypothesis: the result was built through a separate `b2Vec2` temporary
or a non-inlined Box2D helper. Alternatively, direction comes from
`b2Vec2 d = end; d -= start;`.

## Round 21 (r21-d23)

The saved form was recompiled unchanged: 298 of 306 bytes, as recorded. No changed form was compiled.

The saved form uses `b2Vec2` operators that call the two-argument constructor. The unit
`src/game/world/CollisionHelpers.cpp` now uses operators with an empty constructor and member stores, and the exact
`canGoToPoint` in it ends in the same expression, `radius * direction + swept.center`. Its code has retail's
order: both products, then both sums. The empty constructor ends the basic block, so GCC
cannot merge a product into its sum. That accounts for the eight missing bytes.

Retail stores x before y. sched2 explains this: after the last `fadd` it prefers the store that does not use the
call's result. The saved form shows the same exchange (tree order x, y; code order y, x). Retail's order
therefore needs the tree order y, x, which a copied local gives and a direct return does not.

A complete proposal is in `rollout/r21/proposals/0x29c794.md` of the pool. Attempts used: 6 of 6.
