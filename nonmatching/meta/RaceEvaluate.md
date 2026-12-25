# Race::evaluate() (nonmatching)

- Symbol: `_ZN4Race8evaluateEv`, retail 0x2e73e0, 1384 bytes, unit tu-race.
- Source: `RaceEvaluate.cpp`, the whole translation unit. It needs `-fstack-protector` in the unit's
  flags; the other selections of tu-race still measured non_reloc_diff=0 with it.
- Status: 5 of 6 attempts used. 1384/1384 bytes, same instruction sequence throughout. The one
  difference is that r5 and r6 are swapped: retail keeps the GOT pointer (and the loop counters
  that share its register) in r5 and `this` in r6, ours the other way round. Not linked.

## Attempts

| Form | Result |
| --- | --- |
| 1. Player fields through the `characterContext()` cast, trivially copyable vector | 1372 |
| 2. `Player : SavePrimaryInterface, Character`; vector3d with a user copy constructor; path test split into two arms | 1384, operand orders and the second loop differ |
| 3. Inline accessors for the compared fields; the `== getSize()` arm written first (this file) | 1384, only r5/r6 swapped |
| 4. Form 3 with `opponents[2]` and a separate pointer at +0x20 | 1384, r4, r5 and r6 rotate (GOT r4, `this` r5, loop counter r6); worse |
| 5. Form 3 with the comparison of one opponent in an inline member that returns bool | 1392, frame and registers differ throughout; worse |

## Findings

- The Player members must be reached through a real second base at +4, or GCC adds 4 first.
- The user copy constructor makes `GetPosition()` take the address of the local, so the cleared
  `Z` is reloaded as in retail.
- Accessors decide the operand order of the integer comparisons (SSA version order).
- The register swap comes from the allocation order. In the IRA dump the GOT pointer (r214) is
  pushed before `this` (r213), so `this` is popped first and takes r5. Estimated from the block
  frequencies, `this` has about 2300 weighted references and the GOT pointer about 1980.

- The last three allocnos (GOT pointer, `this`, the first loop's counter) are pushed when all of them
  are colourable, lowest reference frequency first, so the most frequent one gets r4. Retail needs
  counter > GOT pointer > `this`. Form 3 gives counter > `this` > GOT pointer. The array bound sets
  the guessed loop probability (75% for three elements, 67% for two), and with two elements the
  order becomes GOT pointer > `this` > counter. Three elements is therefore right.
- `this` has to lose about 320 of its 2300 weighted references. The position arm of the first loop
  holds about 650 of them. A probability near 14% for that arm (now 29%, the call heuristic alone)
  would be enough.

## Next hypothesis

A source form with the same code but other branch predictions, so that `this` weighs less than the
GOT pointer. The largest contributions of `this` are the position arm of the first loop (predicted
29%), the two loads at the top and the final `playerRank = 0; state = 3` block. The array bound of
`opponents` also matters, because it sets the predicted iteration count of both loops.

## Uses of the two registers per block (worker r13-regs, no new form)

Form 3 recompiled unchanged. Weights are uses times REG_FREQ, that is the block frequency / 10.

| Blocks | `this` | GOT pointer |
| --- | ---: | ---: |
| entry and loop preheader | 687 | 1437 |
| position arm of the first loop (frequency 2175 of 10000) | 650 | 0 |
| after the first loop | 961 | 543 |
| total | 2298 | 1980 |

- The two uses in `playerRank = 0; state = 3` (frequency 1691) weigh 338. The arm is the join of four
  failed tests, so changing one of their predictions only moves the weight to other uses of `this`.
- The position arm therefore has to fall to a frequency near 1070 or below, a probability of 14.7% or less.
  Two "not taken" predictions together give that: call (29%) with opcode-positive (27%) gives 13.1%, call
  with call or nonequal about 14%. One alone does not.
- The branch is a signed register compare (`cmp`, `bge`), so the test itself gets no opcode prediction.
  A difference compared with zero would get one, but GCC 4.4 does not fold it back to a compare.
- A redundant second test in the else arm was ruled out on paper: its block keeps the frequency of the
  first test after the merge, and the block layout would change.

- Tested in small programs with unrelated types: an inline comparison function whose result is
  compared with zero (`compare(a, b) < 0`) does change the prediction, but gives `bpl` where retail
  has `bge`. A `continue` in the arm does not change the prediction.

No form that predicts retail in every point was found, so the sixth attempt is unused.

## Weights (round 21, still 5 of 6 attempts)

`this` must lose about 320 of its 2,300 weighted references to get retail's register. A helper with an early return that is inlined
late would give the position branch 20.7 % and remove only about 185. No form was found, so the last attempt was not used.

## Round 30 (r30-w8): read again, no form compiled

The saved form was rebuilt unchanged with dumps. A helper for the place comparison that is inlined late would leave `this` with about 2,110 weighted references
against 1,980 for the GOT pointer, which is still the wrong order. Attempts: 5, unchanged.

## Round 31 (r31-w6): sixth form, 6 in total, parked

Form 6: the position arm written first and ended with `goto next`, `++place` after it. 1384 bytes, the same as form 3. The idea was the predictor for `goto`
(70 percent not taken), which with the call heuristic would give 14.9 percent. The dumps show no predictor statement at all: this GCC 4.4.0 C++ front end emits
none for `goto` or `continue`. So neither can move a branch estimate, here or in any other function.

The first test after the loop also counts. `this` weighs about 165 less if the path test there is estimated at 45 percent and not at 85. A late-inlined comparison
helper (20.7 percent, 185 less) together with such a test would be just enough. No source for the second estimate is known.

## Round 32 (2026-12-25, r32-w5): attempts 7 and 8, 8 in total, parked

Attempt 7 is form 3 with `const int behind = player < opponent; if (behind > 0) ++place; else {...}` in the first loop. The comparison with zero together with the call
estimate would give the position arm about 13 percent, which is what the weights above ask for. Result: 1384 bytes, 48 differing, the same as form 3. The two integer
comparisons are combined before the branch estimates, so the arm keeps 29 percent.

A test program with unrelated types tried 14 spellings of an integer comparison that is stored and tested again (int, `bool`, `unsigned char`, inline functions by value and by reference,
`>= 1`, `== 1`, negations, `+=`). Three survive until the estimates: `cond ? 1 : 0`, `int x = 0; if (cond) x = 1;` and a stored float. The first two give 86.9 percent there, but jump threading then
leaves 50 percent for both arms; the float version gets only the call estimate and also ends at 50. So the comparison with zero works for the result of a real call and for float comparisons,
as in the other matches, but not for two integers in place.

A joined flag for `path && currentCheckpoint` after the loop would remove only about 48 of the 318 weighted references that `this` has to lose (computed, not compiled).

Count: the last snippet of this visit had a loop shaped like the first loop here, so it counts as attempt 8. The visit used 2 attempts.
