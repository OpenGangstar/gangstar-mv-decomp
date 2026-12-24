# isCollisionSegment (0x2cea24, 112 B), nonmatching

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
