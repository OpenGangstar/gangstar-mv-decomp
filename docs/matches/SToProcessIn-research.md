# CCustomBatchGridSceneNode::SToProcess::in (0x2d3dac, 152 B)

## Update 2026-12-25: matched (r29-w5)

The function is in `src/game/rendering/CCustomBatchGridSceneNode.cpp`, unit `tu-batch-grid`. Attempts in this visit: 2.

- First form: `operator+` written as in STLport (`return result += count`). 154 bytes, the negative-offset block moves behind the
  function end. Not used.
- Second form, exact: the form of the extra attempt of 2026-12-24 together with `__builtin_expect(offset < 0, 1)` in
  `_Bit_iterator_base::_M_advance`. Round 13 below had already established that hint for this block.

Each half had only one of the two properties. The iterator's copy constructor puts `visited` in r3. The hint raises the frequency of the
two-instruction block that corrects a negative offset, and with it the priorities of the word pointer and of the offset, which then take r3
and r2 before the sign term gets r1. Without the hint the block order is right, but these three values rotate. It is not known
whether the original source had such a hint. All other functions of the unit that were matched then stay exact with it.

Later the same day updateTexturePool was matched. It uses the same step without the hint, so the hint now sits in
`_M_advance_hinted`, which only this function calls.

With `in` defined in the class, `SToProcess` has no key function and its vtable is emitted here. Its linked bytes and relocations equal
retail, so it is a declared COMDAT referrer like the vtable of `SToDelete`, and the destructors and `out` no longer need `kept_weak`.

The older notes follow.

Former source: `nonmatching/rendering/BatchGridSToProcess.cpp`, removed, in the Git history (same file also holds the EXACT
SToDelete::in, unit `batch-grid-visit-sets`).

Status: nonmatching. Compiled size 154 vs retail 152.

Everything matches except basic-block placement of the inlined
`_Bit_iterator::_M_advance` negative-offset fixup (`n += 32; --p`):

- retail: `subs r2,r2,r1; bpl skip; adds r2,#32; subs r3,#4; skip:` (fixup
  falls through, p in r3, n in r2)
- ours: `bmi fixup` with the fixup block moved after the function tail
  (`adds r3,#32; subs r2,#4; b back`), p in r2, n in r3.

Tried: if/else in both orders, single-armed `if (n < 0)`, unsigned
`_M_offset`, `operator+` via `_M_advance`. None changed codegen.
`-fno-reorder-blocks` produces the retail fixup layout for that block but
still misses on size alone in its own unit, and breaks SToDelete; not kept.
Likely a branch-probability difference in retail's inline source.

## Round 13

`__builtin_expect(n < 0, 1)` on the `_M_advance` fixup reproduces
retail's fall-through fixup layout. The source now has this. The local
diff went down to 6 lines out of 74.

The remaining difference is one register: retail reloads `visited` into
r3 for the `begin() + index` copy; ours uses r0.

Variants tried, all still 6 lines:
- an explicit `_Bit_iterator` local;
- `_M_start + index`;
- the expect with STLport's if/else `_M_advance`: 6 with expect 1, 42
  with expect 0 or no expect.

## Diagnosis, round 20 (2026-12-24, r20-regs2): both differences explained, nothing compiled

The attempt count is unchanged (used up).

**1. The fixup block (what the hint covers).** No hint is needed. The predictions of the single-armed
`if (n < 0)` combine to 36.6% (27% for a negative value, 61% from the early return heuristic); the
if/else form of `_M_advance` gets 19.1%. Block reordering keeps a one-block arm in line from one third
upwards, but only when the block that tests is cold enough to start a trace in a late round. In this
function its frequency is 1450 of 10000. In the retail `operator[]` (0x2cfbd4) it is 10000, which is why
the same code is out of line there. The simulator (rollout/bbro-sim), run on the dump of the saved form
with the hint's probability replaced, gives the retail order for 36.6% and 39%, and the out-of-line order
of the first attempts for 19.1%, 27% and 33%.

**2. The register of `visited` (r3 against r0).** The saved iterator has no user-defined copy constructor,
so `begin()` copies it field by field. The `_Bit_iter` of the merged unit has one.

**Evidence.** A snippet with unrelated names, a cursor type with a user-defined copy constructor and five
early returns has, without any hint, `ldr r3; ldr rN,[r3,#8]; ldr r2,[r3,#4]` and
`bpl; adds rN,#32; subs r0,#4` in line. With no or three early returns the fixup is out of line. Without
the copy constructor the container pointer is not in r3.

**Proposed form (not compiled), in `src/game/rendering/CCustomBatchGridSceneNode.cpp`,** with the
`stlp_priv` iterators as they are there; the same shape as the exact `SToDelete::in` next to it:

    virtual __attribute__((used)) void in(int x, int y, int width, int height)
    {
        if (y < 0 || x < 0 || y >= height || x >= width)
            return;
        int index = width * y + x;
        if ((*visited)[index])
            return;
        *(visited->begin() + index) = true;
        cells->push_back(glitch::core::vector2d<int>(x, y));
    }

The unit's configuration then has to select it as a weak copy, as it does for `SToDelete::in`.

**Prediction.** Equal at 152 bytes, both differences covered, no hint. Confidence about 85%. The risk is
that GCC inlines `_M_advance` early in the merged unit: the branch then has 27% and the block moves out.

## Extra attempt (allowed by the project owner on 2026-12-24)

The proposed form was compiled once and does not match. It is saved as `BatchGridSToProcess.patch`, for
`src/game/rendering/CCustomBatchGridSceneNode.cpp` at commit f9bc4fc8. The size (152 bytes) and the block order are now
retail's. The registers of the inlined iterator advance differ: retail has the offset in r2, the word pointer in r3
and the sign term in r1; ours has them in r1, r2 and r3. The function has used all its attempts.

Free recheck 2026-12-25 (not counted): `nonmatching/rendering/BatchGridSToProcess.patch` in today's `tu-batch-grid`: 152/152, 17 differing bytes.
