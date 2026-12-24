# Lock::update (0x323234, 196 B), nonmatching

Candidate: `LockUpdate.cpp`. Under got-tools-v2 `--measure`, the size
matches (196 B) and `non_reloc_diff` is between 49 and 80. All remaining
differences are basic-block placement in the blink-timer section.

Retail compares `now` with `blinkStart + 750` first:

- **`now < blinkStart + 750`:** test `now >= blinkStart + 1000`; if true,
  reset the timer through block B. Otherwise call `setColor(false)` inline
  and fall through to the visibility update.
- **`now >= blinkStart + 750`:** test `now < blinkStart + 1000`; if true,
  call `setColor(true)`, placed out of line at the end. Otherwise fall
  into block B, which sets `blinkStart = timer->getTime()` and branches
  back.

Six structures were tried, from plain nested ifs to `__builtin_expect` on
each test. None gave this layout. The flat reset/750/else chain changes the
size to 184 B.

The rest of the function is settled:

- Drop the target during a cinematic, and when the target's health is not
  positive (that path also hides the node).
- After the timer section, hide the node while
  `Player::s_player->isInVehicle()`.

## Attempt count: 7 (limit 6)

Six structures and the flat chain (184 bytes) are recorded above.

## Diagnosis, round 19 (no new attempt)

The block orders below come from a simulation of GCC 4.4's block reordering on the CFG in the `-fdump-rtl-bbro`
dump of the saved form, recompiled unchanged. The simulation gives the real order of the saved form. The proposed
form itself has not been compiled.

The simulation gives retail's order for the saved form when `now < blinkStart + 750` has 71% to 78% instead of 50%,
with the other two tests unchanged. Other combinations that work:

| `now < +750` | `now < +1000`, false colour | `now < +1000`, true colour |
| --- | --- | --- |
| 61% | 61% to 85% | up to 15% |
| 71% | 50% to 61% | up to 27% |
| 73% | 50% to 61% | up to 29% |
| 85% | 61% to 73% | up to 39% |

Comparisons of two unsigned values get no prediction of their own. The West Coast Hustle chain
(`>= 750 && < 1000`, then `< 1000`, then the reset) should give 50%, 50% and 29%, which is not in the table.

What is missing is a reason for more than 70% on the first test. No proposal.

## Round 21, second pass (r21-d21): cause found, proposal written

The missing reason for more than 70% on the first test is jump threading. The first dominator pass threads the edge from the
first test past the repeated `now < blinkStart + 1000` test and then rescales the remaining probabilities. With the West
Coast Hustle chain (`>= 750 && < 1000`, then `< 1000`, then the reset) the values become 50%, 29% and 85.5%, and the
block reordering simulator gives retail's order. Reload hands out r1 and r2 in rotation, which confirms that the second test
stands before the third in the source. Full text: round 21 proposal for 0x323234, confidence high. No new form was compiled in this round; the attempt count is unchanged.
