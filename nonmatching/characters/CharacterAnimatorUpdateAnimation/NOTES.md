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
