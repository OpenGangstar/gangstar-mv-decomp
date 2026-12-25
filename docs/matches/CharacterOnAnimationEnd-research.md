# Character::onAnimationEnd (0x318930) research

## Update 2026-12-25: matched

Unit `tu-character`, 1384 bytes, exact (round 31, r31-w2, 2 attempts in this visit, 15 in total).

- Attempt 14: the `default` case stands last in the source, and its last test is `if (character->isInDeepWater()) ... 134 ... else ... 83 ...`. GCC gives no early return estimate for the last
  block of a function, so the branch for animation 134 gets 39% (frequency 46) and not 50% (59), and its block comes after the `FALL_FREE` block (58). The case for 0x79 is then no longer
  the last one, which raises `reloadMolotov()` as retail needs. 61 bytes were left: the `enterMode()` block (17) still came before the `reloadMolotov()` block (16), and the operands of the
  compare with `clip.clipId` were swapped.
- Attempt 15, matched: `hasFlag(0x40000)` instead of `movementFlags & 0x40000`. The branch to `enterMode()` falls from 29% to 13.7%. The compare changed too; the late SRA pass gives the
  copy of `clip.clipId` a released SSA name, and which name is free depends on the statements before it.

The difference of 59 against 58 that the round 30 note describes was not a matter of rounding.

## Earlier notes (from the near-miss README)

| `onAnimationEnd(Character*, Clip)` | 0x318930 | 1384 / 1384 | 99, order of two blocks | 13, three forms identical |

### Round 29: `onAnimationEnd` (0 attempts, only dumps and the block order simulation)

- `onAnimationEnd` (total still 11): the saved form in today's unit gives 1380/1384, 252 differing. The PRE dump has the flags load of the join in `ANTIC_IN`, and its
  translated value is available on the edge without the store, so the load is partially redundant, but GCC 4.4.0 inserts nothing in the arm with `state__f62 = 2`.
  Retail does have that insertion. The flag tests already have the `hasFlag` form. No form follows from this, so nothing was compiled.

### Round 30: `onAnimationEnd` (r30-w2, 2 attempts, total 13, parked)

- 12, now the saved form: **1384 / 1384, 99 differing bytes** (before: 1380, 252). Case 0x93 tests `if (!hasFlag(0x80000) && !hasFlag(0x100000)) fallDown(); else { ... }`. The insertion of the
  flags load that earlier rounds looked for then happens, and the store of `FALL_FREE` is out of line as in retail. Only the order of two tail blocks is left: retail has the
  `FALL_FREE` block (+0x4b4) before the `setAnimation2(134)` block (+0x4c0), ours has them the other way round.
  Their frequencies are 58 (588 * 50% * 71% * 28%) and 59 (588 * 19.9% * 50%), so the order hangs on rounding. Retail needs 59 to 64 for the first or 33 to 58 for the second.
- 13: cases 0x97 and 0x98 with separate, equal bodies, to change the weight of each case. 1384, 748 differing. The two are merged after the estimate and the merged block gets twice
  the weight, so it is placed first. Retail's jump table has 16 targets besides the default and none that goes directly to the return, so the number of 17 targets is right.
- Next idea: 72% and not 71% for the branch into the `else` part (59.3), or an estimate below 50% for the deep water test. No source form for either is known.

- `onAnimationEnd`: in case 0x93 retail places `fallState = 2` out of line and keeps the flags word
  loaded across it; ours has it inline and loads the flags again (4 bytes shorter). The blocks of
  cases 0x79 and the default case after it are therefore in another order.

- `onAnimationEnd`: retail loads the flags again only in the arm that stores the state (partial redundancy elimination), so in the original the
  compiler could not tell the two members apart either. Ours loads them again after the join. In a snippet with plain members there is no
  second load at all. The shape that triggers the insertion was not found.

- Free recheck 2026-12-25 (not counted): `onAnimationEnd`: `CharacterTuNearMisses.cpp` in today's `tu-character`: 1380/1384, 252 differing bytes.
