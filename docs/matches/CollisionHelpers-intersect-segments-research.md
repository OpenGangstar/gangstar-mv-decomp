# CollisionHelpers::intersect(Segment2D, Segment2D) research

## Update 2026-12-25: matched

The function is exact in `tu-collision-helpers` (704 bytes, attempt 8). Two changes were needed.

- Attempt 7: the unit's current `b2Vec2` operators (empty constructor, member stores), and the
  cross products written out in the function. This fixed the tail and `t = uNum * inv`. Only the
  spill slots still differed (12 bytes).
- Attempt 8: the bounds use STLport's `std::min(a.start.x, a.end.x)` and `std::max(...)`, which take
  and return `const T&`, instead of Box2D's by-value `b2Min` and `b2Max`. The `phiprop` pass turns
  the selected addresses into new PHI nodes, whose SSA versions come from the released names. That
  changes the pseudo numbers, and so the order of spill slots with equal frequency.

A hint that pointed there: retail compares `end < start` for the minimum and `end > start` for the
maximum. `std::min(start, end)` tests `b < a` and `std::max(start, end)` tests `a < b`, which GCC
swaps, so the plain argument order gives both. With `b2Min` the arguments had to be reversed.

The rest of this note is the earlier research. The saved source file it names was removed.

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

## Round 21 (r21-d23)

The saved form was recompiled unchanged: 696 of 704 bytes, as recorded. No changed form was compiled.

- **Tail (the eight missing bytes), explained.** The saved form's operators call the two-argument constructor. With the
  operators of the unit `CollisionHelpers.cpp` (empty constructor, member stores) `a.start + t * d1` computes both
  products before both sums. The exact `canGoToPoint` shows this order, and its y store before the x store is
  retail's order here as well.
- **`t = uNum * inv`, likely cause.** GCC puts the operand with the lower SSA version first. `inv` belongs to the function, while
  `uNum` takes the name of the inlined `b2Cross` result and is numbered later. If the cross products are written out in the function,
  `uNum` should be numbered before `inv`. Not tested.
- **Stack slots, open.** The allocator sorts the spilled values by frequency. The x and y bounds of each comparison tie,
  and the lower pseudo number gets the lower slot. The saved form numbers them bMax, bMin, aMax, aMin. Retail needs aMax before bMin,
  with bMax still before aMin. How another way of writing the bounds would number them could not be predicted.

There is no complete proposal because of the last point. The first two changes belong in any later attempt.
Attempts used: 6 of 6.

Free recheck 2026-12-25 (not counted): `CollisionHelpersIntersect.cpp` in today's `tu-collision-helpers`: 704/704 bytes, 169 differing bytes.
