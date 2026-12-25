# Character::meleeHit (0x31704c) research

## Update 2026-12-25: matched

Unit `tu-character`, 840 bytes, exact (round 30, r30-w2, first attempt of this visit, 9 in total).

The body after the animation test stands inside `if (!isCurrentMainAnimation(103) || isMainAnimationEnded()) { ... }` instead of following a
`return` for the opposite condition. GCC computes the condition through a temporary. With the positive form the passing edges are threaded away from the test block, except the one from
`isMainAnimationEnded()`, so the `meleeHits > 0` test is merged into a block with the left-over frequency 565 and not 3333. That gives retail's block order and
the registers r0 for `meleeHits` and r2 for `meleeCombo + 1`. The woosh for a miss is the last block, in the `else` of `isInMeleeRange()`.

## Earlier notes (from the near-miss README)

| `meleeHit()` | 0x31704c | 840 / 840 | 20 instructions | 6 |
- `meleeHit`: two differences. Retail places the `weaponType == 1` block after the `isLocked` test
  and ours before it, and retail holds `meleeHits` in r0 and `meleeCombo + 1` in r2 where ours
  swaps the two. The layout dump suggests that retail gives the weapon test a block frequency near
  2900 of 10000 (ours 2378), so an earlier branch probably has another predicted probability. The
  velocity store matches: `const b2Vec2 velocity = 1000.0f * b2Vec2(front.X, front.Y);` as a
  separate statement, with an implicit `b2Vec2` copy in `SetLinearVelocity`.
- `meleeHit`: the order of the cold blocks fits retail if the `!isInMeleeRange()` block has more than 44% (ours 39%: 587 against 666 for the
  `weaponType == 1` block). Without the `return` in that block (an `if / else`) it gets 50% and all five blocks are in retail's order by calculation.
  The exchange of r0 and r2 for `meleeHits` and `meleeCombo + 1` is not explained, so this is an idea, not a proposal.
- Free recheck 2026-12-25 (not counted): `meleeHit`: `CharacterTuNearMisses.cpp` in today's `tu-character`: 840/840, 42 differing bytes.
- `meleeHit` (0x31704c), attempts 1 and 2 of 6 in this visit (8 in total), both 840 / 840 with 42 differing bytes, the same bytes as the saved form:
  the range test as `if / else` with the woosh first, and with the woosh block last plus an inline member for `isCurrentMainAnimation(103) && !isMainAnimationEnded()`.
  - Correction: an `if / else` does not give the woosh block 50%. It keeps the early return heuristic (39%) as long as it goes to the return block and is not
    the last block of the function. With the woosh block last it gets 50% (frequency 753).
  - Both remaining differences have one cause: the block with the `meleeHits > 0` test is too hot. It has frequency 3333, because after the threading of the
    animation test it is merged into an empty block with that frequency. The simulator gives retail's complete block order for 500 to 1950 (with the woosh block last).
    The register exchange needs less than 1493: the combo value (two references at 1736) must be coloured before the address and the value of `meleeHits`
    (two references in that block and one at 486 each). So retail's block has a low left-over frequency from a value test that was threaded in more than one step,
    as in `parkVehicle`. Next: a form of the animation test with two nested value tests. It is not known which inline members the original had there.
    `meleeKick` has the same first part, but its bytes do not depend on this.
