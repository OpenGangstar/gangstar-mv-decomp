# Race::evaluate

## Update 2026-12-25: matched (r36-w7, attempts 11 to 14, 14 in total)

`_ZN4Race8evaluateEv` (0x2e73e0, 1384 bytes) is exact in `src/game/meta/Race.cpp`, unit `tu-race`. The unit now has `-fstack-protector`, because retail's function has the
`__stack_chk_guard` check; the other 15 functions of the unit stay exact with it.

One statement was missing: a redundant null test with an early return behind the text, `if (!this) return false;`. GCC removes it after it has estimated the branches.
Pointer (85%) and early return (61%) give 89.9%, so every block behind the test gets that share of its frequency.

| Attempt | Form | Result |
| --- | --- | --- |
| 11 | null test around the position arm, early return behind the text at 80.8% | 1384 bytes, 362 differing; without a call in front the first test falls to 50%, block order wrong |
| 12 | as 11, the null test through a helper that is inlined late | 1388 bytes; r5 and r6 right, but the arm is too cold (constant 0x59c gets fp) and r4/r7 are exchanged |
| 13 | arm at 85%, nothing behind the text | 1388 bytes; r5 and r6 right, arm still too cold |
| 14 | arm unchanged, `if (!this) return false;` behind the text | exact |

**Correction of the notes below.** The weight of the GOT pointer is 2230, not 1980: the use in the last block (stack check, 250) was not counted. So `this` had to lose only 69
weighted references, not 318. Attempt 13 showed this, because `this` already falls behind the GOT pointer at 2201. The windows are: position arm at 1880 or more,
blocks behind the text at more than 86% (otherwise r4 and r7 are exchanged), and at least 69 references less in total.

**Inferred source.** Nothing in retail shows the test itself. Another redundant pointer test with an early return at this place would give the same code.

Everything below is the research before the match.

## Research before the match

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

## Round 33 (2026-12-25, r33-w1): attempt 9, 9 in total, parked

The saved form (form 3) was rebuilt with dumps: 1384 bytes, still only r5 and r6 exchanged. All 58 calls go to the same functions as retail's.

Attempt 9 is form 3 with a redundant second test in the first loop:
`if (player < opponent) { ++place; } else if (player >= opponent) {...}`. The second test is gone in the final code. Result: 1396 bytes, worse.
The profile gives 50 percent for the first test and 29 percent for the second, so the position arm falls from frequency 2175 to 1087.

- The register order becomes retail's: the GOT pointer gets r5 and `this` r6. This confirms the weights above. The round 13 remark that a redundant test is ruled out
  was wrong about the frequency; the arm does get colder.
- A second register is lost by it. Retail keeps the stack address `sp + 160` in fp and loads the constant 0x59c from the literal pool in each iteration. In attempt 9
  the constant gets fp and the address goes to the stack. That causes the 12 extra bytes and the other slots.

So the arm has two bounds. The spill order in the IRA dumps compares cost over conflicts. In form 3 the constant has cost 7496 (priority 159) and the four stack addresses
have cost 8440 (priority 228 and up). In attempt 9 the addresses have cost 4952 (priority 115 and up). Interpolated, the addresses stay ahead only while the arm has a frequency of
about 1380 or more. `this` falls behind the GOT pointer through the arm alone only at about 1110 or less. **The arm alone can therefore never give retail's registers.**
The arm has to be between about 1380 and 1550, and `this` must also lose about 80 to 130 weighted references after the loop. These bounds are estimates, not tested by a compile.

Tools of round 33 checked against this:

- A helper inlined late with an early return gives the arm 20.7 percent (1552), which is inside the range, but `this` must then lose about 130 after the loop.
- A joined flag for `path && currentCheckpoint` gives about 48 of them, a second redundant test of `path` a similar amount. Neither is enough, and there is no evidence for either.
- `const int` with a comparison with zero: attempts 7 and 8, folded for two integers.
- Order of the arms, `goto` and early exits: forms 3 and 6, no change of the estimate.
- Switch cases, constructor labels, class arguments by value and constant tables: nothing in the function corresponds to them. The unit flags are supported by the other functions.

Next step: a source for a path test of about 50 percent after the loop, together with a comparison helper that is inlined late. Without both, no form is worth a compile.

## Round 34 (2026-12-25, r34-w2): attempt 10, 10 in total, parked

The saved form (form 3) was rebuilt unchanged with dumps and `-fstack-protector`: 1384 bytes, 48 differing, only r5 and r6 exchanged.

Attempt 10 is form 3 with an inferred static that is never written, `if (s_evaluationDisabled) return false;`, between the text and the path test. Result: 1384 bytes, 52 differing. The test leaves no code. It
lowers every block behind it to 61%, so `this` loses about 364 weighted references.

- **r5 and r6 are retail's in the whole function.** So the arm in the first loop does not have to change, and 0x59c keeps its place.
- What differs now: the block `++playerRank; state = 3` stands after the block for an empty first loop (0x2e75cc), r4 and r7 are exchanged between the text and the end of the distance test (the address of `s_player` against the
  constant 0x5f0), and r9 and fp in the distance block. The last two follow from the lower frequencies behind the test.
- The simulator reproduces form 3. It gives retail's block order only when the `++playerRank` block has a frequency of 500 or more (683 in form 3, 417 here) and the final `playerRank = 0; state = 3` block has about 1000 or more
  (375 is too low).
- `this` needs about 318 less. The blocks behind the text hold about 850: 212 for the `currentCheckpoint` test, 205 for `++playerRank`, 95 for `playerRank <= 0`, 338 for the final block. With the lower bound of
  500 a common factor for all of them can be 0.73 at the least, which removes about 230. A test before the final block or before the vehicle test, on top of that, comes close to 318 only with two or three such statics. That is not a
  plausible source, so no such form was compiled.

Tools checked: static that is never written (attempt 10); joined flag (the final block then keeps only the frequency of its first incoming edge, 375 or less, below the bound); early returns and separate copies of the final
block (same sum); redundant tests (attempt 9); late inlining (185 less from the arm, no third caller known).

Next step: a form that lowers the arm of the first loop to 1380 to 1550 (185 less) together with a factor of about 0.85 behind the text, for example one pointer test that is removed later. Both bounds of this note then hold.

## Round 35 (2026-12-25, r35-w8): no form compiled, 10 in total, parked

The saved form (form 3) was rebuilt unchanged with dumps and `-fstack-protector`: 1384 bytes, 48 differing, only r5 and r6 exchanged.

Two more ways to take the missing 318 weighted references from `this` were calculated:

- **A higher estimate for `playerRank <= 0`** (13.1 percent: comparison with zero together with the call in the next block). Without the call estimate it would be 27 percent. The final block would lose only about 26
  weighted references. The code behind the test would run twice as often, and there `this` has about 177 references against about 98 of the GOT pointer. The balance becomes worse by about 50.
- **A lower estimate for the path test** between 0.65 and 0.85. The `currentCheckpoint` test, `++playerRank` and `playerRank <= 0` lose about 120, but the final block gains about 30, and `++playerRank` reaches its lower bound of 500 at 0.65.
  The result is about 90 less. Together with the late comparison helper (185 less) that is 275, still short of 318.

A static function with one caller is only inlined after the estimates when it is large (`LevelObject-TestRay-research.md`, form 18). A comparison helper is too small for that, so the 185 of the late helper have no known source either.

Next step: unchanged.
