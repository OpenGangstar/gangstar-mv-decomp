# GS3DStuff::IsAllStreamingDone (0x290db0, 140 B), nonmatching

Source: `GS3DStuffIsAllStreamingDone.cpp` (generic GOT unit,
`miami_got_generic_v1`). Globals: `gMutexCreateCollision` (GOT slot
0x675884) and `gCollisionSegmentHandles` (GOT slot 0x6764c4, STLport deque
of 4-byte handles, 32 per node).

Best result: same size (140 B), 12 differing instructions out of 59, all in
the deque `size()` block after `Lock()`. Retail loads `start.node` (+0xc)
early into r0 and `finish.cur` (+0x10) into r4. We load `finish.cur` into
r0 and load `start.node` last, reusing the base register r3.

Tried, without effect:
- all 18 orderings of the three STLport `_M_subtract` terms, with three
  forms of the node term;
- a by-value iterator argument and a `size_t` buffer-size local;
- unsigned arithmetic, an open-coded size and `empty()`.

`__builtin_expect(size != 0, 1)` fixes the retail branch layout (the
non-empty path is inline); this is included in the best source.

Harness attempts: 1 (`MISMATCH at +0x48`), then local objdump comparisons.

## Diagnosis, round 20 (2026-12-24, r20-regs2): the size block explained, the layout not; nothing compiled

The attempt count is unchanged (used up).

**1. The `size()` block (explained).** The exact `removeCollisions` in
`src/game/rendering/CCustomBatchGridSceneNode.cpp` (retail 0x2d3a14) has the same loads in the same order
(+0, +8, +16, +20, +12, +28, with +16 in r4). There the deque iterator has a user-defined copy constructor
and `size()` is `const iterator first = start; return finish - first;`. The proposal for this part is to
use that `std::deque`/`std::queue` view with `extern std::queue<void*> gCollisionSegmentHandles`.

**2. The branch layout (not explained).** The saved form needs `__builtin_expect`. Without it GCC puts the
block that returns 0 from the loop out of line. The simulator (rollout/bbro-sim) was run over a grid of
probabilities for the loop exits and the final test. No natural value gives the retail order. The block
that returns 0 has 48.9% of the entry frequency in the saved form, and the retail order needs it at 50%.

No complete form can be proposed. With part 1 alone the hint is still needed.

## Diagnosis r21-d18 (no changed form compiled; attempts unchanged: 6)

**Correction.** `__builtin_expect` does not fix the whole layout. Retail ends with `Unlock; return false`, the loop's
`return false`, the epilogue, and `Unlock; return true`. The saved form has the epilogue before the loop's
`return false`.

**Layout.** The simulator gives retail's order without a hint if the Lock block has 39% of the frequency before it
(343 of 880), the loop's `return false` has 430, and the queue test is even (171 each, under the 20% limit of the
second placement round). `return texturesLoaded() && collisionsCreated();` gives these numbers when both predicates are
inlined before branch prediction: the `&&` test gets 61% for leaving and stays that way after jump threading, and the
queue test has no early return of its own, so its two call predictions cancel out.

By the estimates in the inline dump the queue predicate is too large for the early inliner (about 66 instructions,
limit 40), so the proposal needs `always_inline`. With late inlining the simulated order is wrong.

Together with the size block of round 20 this makes a complete form: round 21 proposal 0x290db0 (confidence medium).
Not proven: which arm of the even queue test GCC takes first.
