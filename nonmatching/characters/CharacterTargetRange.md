# Character::isTargetInRange (0x3145c8, 336 B) - nonmatching

Source: `CharacterTargetRange.cpp`, 336 / 336. Attempts: 6 (limit reached).

## Round 21 diagnosis (r21-d1; the proposed form was not compiled)

**Attempts corrected: 25.** 6 by earlier workers. In round 21 r21-d1 compiled nineteen snippet bodies with the null test, the length test, the clamp or the angle tests. These count as attempts under the snippet rule.

- The clamp: `glitch::core::clamp(dot, -1.0f, 1.0f)` gives retail's layout in a snippet; the clamp through pointers in the saved form gives the opposite one.
- r5/r6: the pseudo with the higher total block frequency is coloured first. `direction.Z` has 4 * f3 and `&direction` 3 * f3 + 3 * f4, where f3 is the
  block with the length and f4 the block after `getLength() <= range`. Retail needs f4 < f3 / 3. The saved form has 39% because of
  the `return` in the inner block. A `bool within` with one return after the block gives 29%, and the same instructions at the end.

Form proposed (medium).

Free recheck 2026-12-25 (not counted): `round21-misses.patch` in today's `tu-character`: 336/336, 53 differing bytes.
