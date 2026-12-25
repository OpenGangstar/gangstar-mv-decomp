# isCollisionSegment (0x2cea24, 112 B)

## Update 2026-12-25: matched (r30-w3)

The function is in `src/game/rendering/CCustomBatchGridSceneNode.cpp` (unit `tu-batch-grid`). Attempts: 11 (3 in this visit).

| Attempt | Form | Result |
| --- | --- | --- |
| 9 | `return g_createCollisions && ext && ext->body && size() == 0 && (type tests);` on the unit's classes | 112, 7 bytes; the copy before `== 9` is there |
| 10 | 9 with the type tests in the inline member `SSegmentExt::isCollision()` | 112, 2 bytes: the tests of 1 and 3 exchanged |
| 11 | 10 with 3 written before 1 | exact |

Causes, from the dumps:

- The single return expression gives retail's copy of the extended type in the block that tests for 9. The path analysis below
  (a second predecessor of the `ext` test) was not needed.
- Registers r2 and r0 for the type: the result has r0, and IRA passes that preference along the copies of the comparison
  with 10, divided by 4 per step. With the tests written in the function each one is an "early return" (19.9 percent), block 9 has
  frequency 477 and a preference of 1 for r0 is left. In the inline member the comparisons are plain ones (28 percent), the
  frequency falls below 320, the preference is rounded down to 0 and the type gets r2.

The research history follows. The old source file was removed.

Source: `IsCollisionSegment.cpp`, intended as a generic GOT unit. Global:
`g_createCollisions` (GOT 0x675a18).

Best result (local opcode diff only; the harness was not run): 52 against
52 instructions, with a 16-line diff.
- Everything up to the type test matches, and so does the comparison
  order (1, 3, 2, 5, 4, 6, 9, then a set-if-equal on 10).
- Retail loads the halfword type into r2 and keeps a copy for the final
  `== 10` test (`adds r2, r3, #0`).
- We load it into r0 and sign-extend it again at the end.

Tried, without effect:
- `int` instead of `short` for the type local (worse);
- reading `ext->type` directly;
- an if/return form for the final test;
- an inline helper taking short or int;
- a switch (worse, 44 instructions);
- several `||` orders.

## Diagnosis, round 20 (2026-12-24, r20-regs2): cause found, source form still open, nothing compiled

The attempt count is unchanged (used up). The function belongs to the retail unit
CCustomBatchGridSceneNode.cpp, whose `SSegmentExt` has `short getType() const`.

**Difference.** Retail has the sign extension once and copies it (`adds r2,r3,#0`) in the block that tests
for 9. Ours extends again in that block, which also moves the halfword from r2 to r0.

**Likely cause.** CSE follows a path of at most ten blocks. Ours starts the path at the first test
(`g_createCollisions`), so it ends after the test for 6 and the extension for 9 is computed again. Retail's
code fits a path that starts one block later, at the test of `ext`: it then ends after the test for 9,
where the extension for the last comparison becomes a copy. This was counted from the listings, not read
from a CSE dump.

**Evidence that the spelling of the list is not the cause.** Snippets with an unrelated class compare a
short with six values through a short getter, an int getter, an `is(int)` helper, a local, one `||`
expression, and a flag. All give one extension, no copy and the same comparisons, because their paths are
short enough.

**What is missing.** A form in which the test of `ext` has two predecessors, or in which the first test
is otherwise cut from the path. No form is proposed.

## Diagnosis, round 21 (r21-d6, no new attempt)

The saved form was recompiled unchanged.

cse1 and cse2 follow the same path of ten blocks here. Retail fits if cse1 splits as it does now and the path of cse2
starts one block later, at the `ext` test, so that the extension for `== 9` becomes a copy while the last block keeps
using the original. No source form known.

Free recheck 2026-12-25 (not counted): `nonmatching/world/IsCollisionSegment.cpp` in today's `tu-batch-grid`: 112/112, 9 differing bytes.

## Round 29 (r29-w5): attempts 7 and 8, parked

Read from the dumps of the saved form: cse1 and cse2 both follow `g_createCollisions`, `ext`, `targets`, `size`, 1, 3, 2, 5, 4, 6 and
then start again at 9. Between them gcse1 shares the left shift (r2 in retail) but not the right shift, so the block of 9 keeps
`asrs`. Retail needs the block of 9 on the path of cse2 (the right shift becomes a copy) and the block of 10 outside it (the copy stays alive).

The idea tested was a comparison that only cse1 can fold, so that a block vanishes between the two passes.

| Attempt | Form | Result |
| --- | --- | --- |
| 7 | 6 listed a second time, paired with 9 | the second test disappears in the tree passes; same bytes as the saved form (9 different) |
| 8 | 1 to 6 in an inline helper that takes `int`, then 9 or 6 on the `short` | the second test stays to the end; 116 bytes, 39 different |

This idea is ruled out in general: all ten blocks before 9 are in the final code, so a vanishing block cannot bring 9 onto a path that starts
at the first test. The path of cse2 must start at the test of `ext` (which then has two predecessors at that point), while the one of cse1
ends before 9. Look only for forms that do this. Attempts so far: 8.
