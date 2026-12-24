# CharacterAnimator::updateAnimation(int) (0x334d4c, 1560 B) - nonmatching

`CharacterAnimator.cpp.patch` applies to
`src/game/characters/CharacterAnimator.cpp` (unit `tu-character-animator`,
standard flags). It is attempt 5: 1568/1560 bytes, non_reloc_diff 840, 70
differing instructions. The other functions of the unit stay clean.

The operations agree. Retail differs in where four cold blocks sit and in two
exchanged registers (sl and r9).

Attempts (6, limit reached):

| # | Change | Size | nrd |
|---|---|---|---|
| 1 | first form, `finished = !changed && (...)` | 1604 | 1177 |
| 2 | `changed ? false : ...`, inline `isContactIdle()` | 1564 | 866 |
| 3 | locked axes in a named local | 1568 | 862 |
| 4 | nested ternary for the axes, `mode == 9` compared directly, inline handle around the scene node | 1544 | 1069 |
| 5 | handles around both virtual calls that choose the axes, bool for the vertical test | 1568 | 840 |
| 6 | `mode == 9` in the outer test, bool in the inner one, `if (vertical) ...; if (!vertical) ...` | 1556 | 1101 |

What each part of retail needs, from the compiler dumps:

- The updateAbsolutePosition block and the sl/r9 choice match in attempt 4.
- The resetMotion block matches in attempt 6: nested ternary with a handle
  around the virtual call.
- Retail keeps `mode == 9` in r2 as a bool. Attempt 6 gives that bool through
  the direct compare in the outer test, but its second `if` reverses the
  `mode == 7` branch.

Not tried: attempt 6 with `if (vertical) ... else ...` in the inner test.

Slot names in the patch (`v68`, `Handle`, `Timeline`, `ContactSurface`) are
descriptive guesses. Offsets and call targets come from the listing.

## Diagnosis, round 21 (2026-12-24, r21-d16)

Attempt 5 was recompiled unchanged from its original base (blob 5e376752; the patch no longer applies to the present file). The block
order simulator reproduces its layout, so the retail layout was searched by changing branch estimates in it.

- `resetMotion` block: retail tests `v68()` first and `mode == 8` second, with 4 placed in line. This is the nested ternary with a handle
  around `v68()` (50%), as in attempt 6.
- Inner `updateMotion(..., v68() ? 4 : 2)`: the 2 is in line in retail. This needs an estimate of 29 to 39% for the 4, which the
  call predictor gives without a handle around this `v68()`. Attempt 5 has the handle and 50%.
- `updateAbsolutePosition` block: retail has it out of line, behind the sound block. With 29% (no handle on the scene node) and an
  even estimate for `looped`, the simulator moves it there. Attempt 5 has 50% and 29% for these.
- The best set of estimates still leaves 3 of 64 block neighbours wrong, all around the `updateMotion(..., 4)` arm for mode 9, which
  retail has before the sound block. Applying the three source readings above together leaves 8. They are therefore hints,
  not a complete form, and no proposal was written.

Free recheck 2026-12-25 (not counted), `CharacterAnimator::updateAnimation` (0x334d4c): `CharacterAnimator.cpp.patch` in today's `tu-character-animator`: 1568/1560, 840 differing bytes.
