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
