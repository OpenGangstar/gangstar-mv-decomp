# AchievementManager::evaluateRule (0x2ccc50, 172 B): nonmatching

Source: [AchievementEvaluateRule.cpp](AchievementEvaluateRule.cpp), the best
form at 20 diff lines, 73 vs 77 instructions. Use the base GOT flags.

Jump table at 0x5bac68 (9 entries):
- cases 0, 6, 7 and anything above 8: false
- case 1: ==
- case 2: <
- case 3: <=
- case 4: >
- case 5: >=
- case 8: `(threshold & ~value) == 0`

Each case falls into a shared tail: `if (r3) flags |= 2; return r3`.

Every load, compare and the dispatch match. The difference is the bool
truncation (`lsls/lsrs #24`). Retail truncates the results of cases 3, 4
and 5 and shares a `movs r3,#0` between cases 2 and 4. GCC 4.4 truncates
only case 5.

Tried:
- all 32 operand orders of cases 1-5 (canonicalised, no change)
- an int result: worse
- the West Coast Hustle break/return-false form, with and without
  `__builtin_expect`: 62 and 64 diff lines

## Diagnosis, round 21 (2026-12-24, r21-d8): explained

Two differences, one cause. GCC merges equal block tails under five instructions only when the block that comes earlier in the
source is matched as a whole. The order of the cases therefore decides which tails merge. With the cases in the order 3, 5, 1, 2, 4, 8
the merges and the block order simulator give retail's layout exactly. The complete text is in the round's proposal file `rollout/r21/proposals/0x2ccc50.md`. No changed form was compiled; the attempt count is unchanged.
