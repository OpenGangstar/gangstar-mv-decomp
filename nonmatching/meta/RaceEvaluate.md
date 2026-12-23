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
