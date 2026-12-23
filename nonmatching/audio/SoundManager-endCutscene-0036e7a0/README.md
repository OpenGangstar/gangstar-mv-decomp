# SoundManager::endCutscene (0x36e7a0, 304 bytes): near miss

Symbol: `_ZN12SoundManager11endCutsceneEv`, Thumb 0x36e7a1. Status: nonmatching after 5 of 6
attempts. The best result is 356 bytes against 304. Compiled on its own with the flags of
`tu-sound-manager`; nothing was linked.

`SoundManagerEndCutscene.cpp` is attempt 4. It is adapted from the WCH source; the file header
names the origin.

| # | Form | Size |
|---|------|------|
| 1 | nested `if` form (first contributor) | 356 |
| 2 | the same with the entries as an array-style struct (first contributor) | 356 |
| 3 | flag trials on form 1 (first contributor) | 272 with `-fno-move-loop-invariants`, 308 with `-fno-gcse` |
| 4 | early returns as in the matched `beginCutscene`, tests inverted | 356, 49 differing instructions |
| 5 | inline channel-volume helpers, a named entry reference and a named `volume` | 356, 55 differing instructions |

## Cause of the difference

All forms have retail's control flow. The difference is one register:

- `loop2_invariant` hoists every constant of the outer loop: the offsets 592, 552, 560 and 596
  and the masks. The offset 596 (`soundCount`) is the last one it takes.
- In the IRA dump the mask 0x400000 has memory cost 3128 and the offset 596 has 6256, so the
  mask is the one spilled to the stack. Retail keeps the mask in fp.
- With 596 in r9 the loop latch is short, and block reordering duplicates it three times. That
  is the whole size gap.
- Retail rebuilds 596 in the latch (`movs #149; lsls #2`). It was therefore either not hoisted
  or not given a register.

A form that matches probably has at least one more value that is defined before the outer loop
and used in it. That would make the invariant pass stop before 596. The source style of the
conditions does not matter: forms 1, 4 and 5 give the same result.
