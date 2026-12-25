# Character::isTargetInRange (0x3145c8) research

## Update 2026-12-25: matched

Unit `tu-character`, 336 bytes, exact (round 31, r31-w2, 1 attempt in this visit, 28 in total). `nonmatching/characters/CharacterTargetRange.cpp` stays because
`docs/matches/cross-game-functions.json` pins it; `round21-misses.patch` was removed.

The function ends with `if (within) return true; return false;` and the whole calculation is inside `if (target)`. The block that joins the calculation then has two successors, so it
is neither the return block nor a forwarder to it, and no edge into it gets the early return estimate. The target test gets 69.83% (pointer 85% and call 29%), the length test 29%, and the body
2025. That number is odd, so the two sides of `dot < -1.0f` are no longer tied. The extra test disappears later: the constant paths are threaded in `vrp1`, and the last one becomes a plain
comparison. This is the form of the source that rounds 29 and 30 looked for.

## Earlier notes

Character::isTargetInRange (0x3145c8, 336 B) - nonmatching

Source: `CharacterTargetRange.cpp`, 336 / 336. Attempts: 6 (limit reached).

## Round 21 diagnosis (r21-d1; the proposed form was not compiled)

**Attempts corrected: 25.** 6 by earlier workers. In round 21 r21-d1 compiled nineteen snippet bodies with the null test, the length test, the clamp or the angle tests. These count as attempts under the snippet rule.

- The clamp: `glitch::core::clamp(dot, -1.0f, 1.0f)` gives retail's layout in a snippet; the clamp through pointers in the saved form gives the opposite one.
- r5/r6: the pseudo with the higher total block frequency is coloured first. `direction.Z` has 4 * f3 and `&direction` 3 * f3 + 3 * f4, where f3 is the
  block with the length and f4 the block after `getLength() <= range`. Retail needs f4 < f3 / 3. The saved form has 39% because of
  the `return` in the inner block. A `bool within` with one return after the block gives 29%, and the same instructions at the end.

Form proposed (medium).

Free recheck 2026-12-25 (not counted): `round21-misses.patch` in today's `tu-character`: 336/336, 53 differing bytes.

## Round 29 diagnosis (no attempt used, 26 in total)

The simulator reproduces the saved form (`round21-misses.patch`), so the clamp order at +0xf6 is only a matter of frequencies. The body behind the
length test has 2272 (78.36% for `target`, 29% for the length). That is above 2000, the limit of the second trace round, so the block starts a
trace of its own and both sides of `dot < -1.0f` (1136 each) are tied afterwards. Retail's order results if

- the body has less than 2000: `target` at 68.5% or less with 29% for the length, or
- the block that loads -1.0f is at least 1 hotter than the other side. With a body frequency of 2465 (85% * 29%) jump threading could give 1233 and 1232.

Nesting everything in `if (target)` gives 69.8% * 29% = 2024, just above the limit, so it does not help. 85% needs a `target` test without
the call heuristic and without an early return. No source form is known for either; nothing was compiled. The clamp itself is right.

## Round 30 (r30-w2): one attempt, 27 in total, parked

Attempt: `bool within = false; if (target) { vector3df direction; direction = target->GetPosition() - GetPosition(); ... } return within;`. 348 / 336 with 222 differing bytes. The default
constructor of `vector3df` clears the vector, and retail has no such stores. The other result is useful: with a body frequency of 3503 the split at
`dot < -1.0f` is 1752 to 1751, and the clamp is then in retail's order. So the order needs only an odd body frequency (or one below 2000), and the clamp itself is
right. The saved form has 2272.

- 85% * 29% gives 2465 and 69.8% * 29% gives 2025, both odd. Both need the target test without the early return heuristic.
- That heuristic applies to every edge that goes directly to the return block, also when the function ends with `return within;`. Nesting the body in
  `if (target)` therefore does not remove it, and it also appears on the length test (39%), which breaks the registers.
- 39% for the target test (no pointer heuristic) is not an option: the `return 0` block would follow the first block.
