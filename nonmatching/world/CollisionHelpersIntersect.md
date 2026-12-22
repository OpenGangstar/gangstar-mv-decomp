# CollisionHelpers::intersect research

Inactive source for `_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2`
(0x29c91d, 704 bytes). No credit and no WCH counterpart. This is a Box2D-style 2D segment intersection.
Flags: default Miami set. Externals: PLT `__aeabi_fsub/fmul/fadd/fdiv/fcmpgt/fcmplt`.
Segment2D layout: +0 unknown word, +4 start, +12 end.

## Attempts (6)

1. Initial reconstruction with b2Abs as a ternary: the abs branch differs.
2. Use `__builtin_fabsf` (the retail `ands 0x7fffffff`): this fixes the abs.
3. Move the fabs test after the uNum/vNum computation: no change.
4. Compute uNum/vNum before denom (**kept source**): the compare operand order in both sign branches now matches retail (`u < denom`).
5. `t = inv * uNum`: no change.
6. Compute `inv` before the sign tests: worse.

## Remaining difference

- Bounding-box spill slots: retail keeps aMaxX at sp+16 and bMinX at sp+20; ours swaps them, and likewise the Y pair at sp+32/36.
- `t = uNum * inv`: retail passes uNum in r0 and inv in r1; ours passes inv in r0.
- After the `point` store, retail reloads `*t` into r4; ours uses r5.
- The instruction stream is otherwise the same.

## Next hypothesis

Retail may compute the box with scalar locals rather than b2Vec2 min/max temporaries, which would change the spill-slot order. The t/s/point tail may come from an inlined helper that takes `float&` parameters.
