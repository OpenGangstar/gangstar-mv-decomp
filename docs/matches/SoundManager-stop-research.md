# SoundManager::stop (0x36f650, 216 bytes)

## Update 2026-12-25 (r30-w8): matched

The saved body is exact in `tu-sound-manager`, without a new attempt on it. The copy helper of the vector must have five or more calls in the file, so that the
early inliner leaves it alone. The matched `playEx` supplies them; see `SoundManager-stopAllSounds-research.md`.

The history below is from before the match. The candidate files it names were removed (see Git history).

**Update 2026-12-25 (r29-w8):** the saved body gives retail's code without a change when the copy helper has five or more calls in the
file. See `SoundManagerStopAllSounds.md`, which has the cause, the patch and what still blocks the selection. No attempt was made on
this function itself; it was compiled as a neighbour of `stopAllSounds`.

- Flags: calibrated GCC 4.4.0 flags. No stack protector is needed.
- Size: 216/216. The harness reports `non_reloc_diff=8`, with the first difference at +0xb2.
- The only difference is in the STLport-style `vector::erase` tail:
  - Retail sets up memmove's arguments as `mov r1,r8; adds r0,r4,#0`. The object sets them up as `adds r0,r4,#0; mov r1,r8`.
  - After the memmove, retail reloads `finish` with its own `mov r8,r3` and branches to the shared `subs r3,#4` block. The object crossjumps into the `mov r8,r3` of the size==0 path.
- Erase forms tried, all giving the same tail:
  - `copyTrivial` with a conditional return;
  - an `if (size) memmove` form;
  - a templated `copyPtrs` wrapper;
  - an explicit `next` and size inside erase;
  - `end()` instead of `finish`;
  - a static inline helper.
- The same erase helper is involved in the nonmatching stopAllSounds (0x36fb0c). A fix for one probably fixes both.

## Diagnosis r19-diag2 (saved form recompiled unchanged; no new form compiled)

Both differences have one cause. Retail keeps the `mov r8,r3` after memmove in its own block; in our build the
crossjump pass (csa) merges it into the size==0 path. With that instruction still in the memmove block, the copy
`r1 = r8` has one more anti-dependent and is scheduled before `r0 = r4`, as in retail. So in retail the size==0 copy
block stood directly before the join and the memmove block jumped to it; ours has the copy block in front of the
memmove block. memmove is already declared as returning `void*`, so a return type is not the reason.

No source form was found that gives this block order. There is no proposal.

Free recheck 2026-12-25 (not counted), `SoundManager::stop` (0x36f650): `SoundManagerStop.cpp` in today's `tu-sound-manager`: 216/216, 8 differing bytes.

## Visit of 2026-12-25 (r29-w8): no new attempt, 6 in total

Traced in the dumps of the unchanged form. The copy `finish = old finish` for size 0 gets its block from
`split_edge` on the critical edge size test -> join. `split_edge_bb_loc` puts such a block directly after the size
test when the block in front of the join also leads to the join. Here that is the memmove block, so the chain is
test, copy, memmove, join. Retail's chain is test, copy, join, with the memmove block somewhere else. So in retail
the memmove block was not in front of the join when the edge was split. All erase forms listed above put it there.

To look for next: a form where the memmove block is made late, for example copied by jump threading (such blocks go
to the end of the function). Check the block order in the `crited` dump before counting on a form.
