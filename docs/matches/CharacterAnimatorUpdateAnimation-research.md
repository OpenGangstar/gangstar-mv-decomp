# CharacterAnimator::updateAnimation(int) (0x334d4c, 1560 B)

## Update 2026-12-25: matched

The function is in `src/game/characters/CharacterAnimator.cpp` (unit `tu-character-animator`) and is byte-exact. Round 30 (r30-w3) used
four new attempts, sixteen in total. The text below this section is the older research; the patch it names has been removed.

| Form, starting from the last patch | Size | Differing bytes | Result |
| --- | --- | --- | --- |
| `const bool vertical`, all tests written as `mainClip.mode == ...`, `vertical` passed as an argument, `end - 1 <= current` | 1556 | 1101 | bool kept, but the front end merges the two outer tests into one |
| the same with `mainClip.isMode(7)` as the second outer test | 1552 | 837 | mode tests right, motion block moved: the call makes a temporary for the whole condition with an estimate of 50% |
| a local `mode` used in the second outer test, `last = getEnd() - 1` in a local | 1560 | 775 | outer tests merged again |
| `mode == 9 \|\| mainClip.mode == 7`, inline `Timeline::getTime()` for the current position | 1560 | 0 | exact |

What the match shows:

- `a || b` with two comparisons becomes a single OR without a branch when both read the same expression, and also when the operand of the
  second one is a local variable. With a local in the first and the member in the second, both remain branches with 28% each.
- A bool that is set before the test and used later as a plain value (here the argument `store`) stays alive until the dominator pass. That
  pass then replaces the direct comparisons `mode == 9` by the bool. The estimates were made before, from the comparison with 9. This
  gives `cmp r2, #0` together with 28%.
- The order of the operands in `end - 1 <= current` follows the SSA version numbers when phiopt builds the value. Names that come from
  an inlined function are numbered last. An inline accessor for the position therefore keeps `<=`, and with it retail's sign registers. A
  direct read of the member turns the comparison into `current >= end - 1`.

`Handle`, `Timeline`, `getTime` and the use of `vertical` as the argument are inferred from the code. Their real names are unknown.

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

## Round 29 (2026-12-25, r29-w8): six attempts, twelve in total

`CharacterAnimator.cpp.patch` now holds the last form of this visit and applies to today's `CharacterAnimator.cpp`. Its size is 1564 of 1560 bytes.
All blocks are in retail's order and all registers agree. Only these instructions differ:

| Place | Retail | Patch |
| --- | --- | --- |
| +0x11c, +0x258 | `cmp r2, #0` and `beq` | `cmp r2, #1` and `bne` |
| +0x37a, +0x38c (`end - 1 <= current`) | sign of `current` in r3, sign bit of `end - 1` in r0 | the other way round, 4 bytes longer with padding |

| Form | Size | Result |
| --- | --- | --- |
| nested ternary for `resetMotion` with a handle; `mode == 9` direct in the outer test; no handle on the inner `v68()` and the scene node; handle on `getRotation()` | 1552 | the two mode tests are merged (`a \| b`), motion block in line |
| the same with the bool in the outer test | 1564 | r9 and sl swapped, contact blocks and the `updateMotion(..., 4)` block misplaced |
| the same, inner test `mode == 9` direct | 1552 | r9 and sl right, but the bool in r2 is gone |
| second form with the handle on the inner `v68()` | 1556 | r9 and sl swapped, the 2 out of line |
| second form with `int vertical`, `vertical == 1` twice, handle on `getBody()` of the idle contact | 1560 | r9 and sl right, block order of the later blocks wrong |
| the same, no handle on `getRotation()`, handles on the scene node and on the first `main->getStart()` | 1564 | the table above |

Branch estimates that retail needs. The block order simulator gives retail's complete order with them, and the last form confirms it:

- `v68()` in the choice for `resetMotion`: 50%, with `mode == 8` tested second.
- `mode == 9` and `mode == 7`: 28% each, and 28 or 29% for the inner test of mode 9. With 50% for the outer test, `looped` becomes more expensive
  than `currentMain` and the two change registers.
- `looped`: 71% for skipping the motion part (call heuristic, so nothing stands before the call of `getRotation()`).
- `updateAbsolutePosition` 50%, idle contact 50% or more, sound map 61% or more (72% here). In these three places an inlined function
  has to stand before the first call, so that the call heuristic does not apply. `Handle` in the patch does that; its real counterpart is unknown.

Next steps:

1. Write both end tests as `end - 1 <= current`. This should swap the two sign registers and remove the 4 bytes. Not compiled yet.
2. Find the source of the mode test. Retail compares a bool with 0, but the profile pass must have seen a comparison with a constant
   other than 0 (28%). `vertical == 1` on an `int` gives the estimate but leaves `cmp #1`. A direct `mode == 9` in both tests also gives it,
   and the dominator pass would replace it by a bool that is computed before and still used elsewhere (seen in the first form of this visit). So look for a
   bool that is set before the outer test and has at least two other uses at the time of the forward propagation pass.
