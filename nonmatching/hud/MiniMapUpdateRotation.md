# MiniMap::update (nonmatching)

| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_ZN7MiniMap6updateEd` | 0x2bbae5 | 204 | [MiniMapUpdateRotation.cpp](MiniMapUpdateRotation.cpp) |

Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. Zero match credit.

The source is adapted from the WCH match, with the Miami field layout. The speed and
scale interpolation matches retail.

Retail keeps `this` in r5 and reuses it as the list sentinel (`adds r5, #92`). Its
tracked-marker loop is not rotated: the top test is `cmp end, link; beq`, and the
`flag != 0` call block is placed out of line. Both arms end in a duplicated
`link = link->next; b top`.

GCC rotates the loop in every form tried. It keeps `this` in r4 and copies it to r5, so
the size differs by 4 bytes.

Attempts: 3.
1. The WCH loop with `link != end`.
2. `end != link`. Same result. This is the form kept here.
3. `__builtin_expect(node->flag, 0)`. Worse: `elapsed` was spilled.

Next idea: write the loop with STLport `std::list` iterators, or as an explicit `while`
with the test at the top.

The earlier committed research for this function is in MiniMapUpdate.cpp and
MiniMapUpdate.md. Its C3 specimen has the equal-size retail loop. That research is left
unchanged.

## Round 21 (r21-d20)

The saved form was compiled again without a change: 208 bytes. The interpolation agrees except for the exchange of r4 and r5. The remaining
difference is the list loop: GCC copies its header, and retail does not. The exact list functions of the unit use the STLport iterator, whose
user-written constructor prevents the copy, and they have retail's compare order. A complete proposal with this iterator exists
(rollout/r21/proposals/0x2bbae4.md). It has not been compiled. `update` is the key function, so with it the unit emits the MiniMap vtable.
Attempts: 6 or more, limit reached.
