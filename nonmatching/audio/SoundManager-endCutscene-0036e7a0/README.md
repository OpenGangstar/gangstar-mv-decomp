# SoundManager::endCutscene (0x36e7a0, 304 bytes): near miss

Symbol: `_ZN12SoundManager11endCutsceneEv`, Thumb 0x36e7a1. Status: nonmatching after 6 of 6
attempts, so the limit is reached. The best result (attempt 6) has retail's 304 bytes and differs in
the place of one instruction. Attempts 1 to 5 were compiled on their own with the flags of
`tu-sound-manager`; attempt 6 was compiled and linked in that unit.

`SoundManagerEndCutscene.cpp` is attempt 4. It is adapted from the WCH source; the file header
names the origin.

| # | Form | Size |
|---|------|------|
| 1 | nested `if` form (first contributor) | 356 |
| 2 | the same with the entries as an array-style struct (first contributor) | 356 |
| 3 | flag trials on form 1 (first contributor) | 272 with `-fno-move-loop-invariants`, 308 with `-fno-gcse` |
| 4 | early returns as in the matched `beginCutscene`, tests inverted | 356, 49 differing instructions |
| 5 | inline channel-volume helpers, a named entry reference and a named `volume` | 356, 55 differing instructions |
| 6 | form 4 with `virtual void Stop(float)` in `CSound` | 304, one instruction in another place |

## Attempt 6 and what is left

`attempt-6.patch` applies to `src/game/audio/SoundManager.cpp` and `config/android-arm.json`.

`CSound::Stop` takes a float (`_ZN6CSound4StopEf`, 0x36d6cc). `Stop(0)` therefore passes 0.0f, which is an
invariant of its own instead of the integer 0 that starts the channel loops. The invariant pass moves it
first, so the offset 596 no longer fits and stays in the latch. That gives retail's registers, frame and
size.

The remaining difference: retail has `movs r4, #0` (the start of the channel loop) before
`cmp r2, r7` at +0x70, ours has it after the `beq`.

Next idea, not compiled: write the radio branch first, `if (id == bigSound) { radio } else { channel
loop }`, as the WCH source does. In attempt 6 the channel loop is the fall-through of the test. With the
radio branch first, the loop's start block should become the jump target with a probability of 72%. This is
the case in which GCC's if-conversion (IF-CASE-2 in the `ce` dumps) moves such a block in front of the
compare. The block reordering pass should then restore the present layout. This needs a seventh attempt,
which only the user can allow.

## Cause of the difference in attempts 1 to 5

These forms have retail's control flow. The difference is one register:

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
