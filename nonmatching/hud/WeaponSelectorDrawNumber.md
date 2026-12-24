# WeaponSelector::drawNumber (nonmatching)

`_ZNK14WeaponSelector10drawNumberEiRiii`, 0x2c0534, 168 B. Attempts so far: 22 (6 full forms, 15 loop shapes in
snippets, and the form of 2026-12-24 that the user approved). `drawAmmo` is matched in `tu-weapon-selector`.

What the function does:
- Calls `sprintf(text, "%i", number)` into `signed char text[8]`.
- Finds the last digit, at most index 4.
- Paints each digit right to left: frame = char - 6, and `x -= GetFrameWidth(frame) + spacing`.
  The width is the inline `right - left`, with `right` read first.

## Attempt 22: `WeaponSelectorDrawNumber.patch`

Applies to `src/game/hud/WeaponSelector.cpp`. Compiled in the unit: 164 bytes, 57 bytes differ outside relocations.
The search loop now has retail's instructions and block order, including the peeled `text[0]` and the index test
in front of the character test. What differs:

| Place | Retail | Attempt 22 |
| --- | --- | --- |
| GOT base / `text` | r7 / r4 | r4 / r7 |
| last valid index in the search loop | r7 | r2 |
| paint loop pointer | r8, copied to r3 before the `ldrsb`, decremented at the end with `movs r3,#1; negs; add r8,r3` | r7, decremented directly after the `ldrsb` |
| paint loop counter | r7, `subs r7,#1` | sl, `mov r3,sl; subs r3,#1; mov sl,r3` |

The pointer decrement through r8 costs retail one instruction more, and the literal pool needs a `nop`: 168 bytes.
So the counter must stay in the search loop's register and the pointer must move to a high register.

## Earlier forms

`WeaponSelectorDrawNumber.cpp` is the closest standalone form before that (46 diff lines). Six search forms were tried:
1. a while loop with `last + 1 <= 4`
2. a for loop with `last = i`
3. an explicit break loop
4. `len < 5 && text[len]`, then `len - 1` (the file)
5. a for loop with break
6. `text[len] && len < 5`

## Diagnosis, round 24 (r24-d4, no new attempt; attempts so far: 22)

The attempt 22 patch was rebuilt unchanged: 164 bytes, 57 differ.

Cause: the last valid index of the search loop and the paint counter are two variables (`i` and `last`). GCC 4.4 merges the two sides of
a PHI only when they belong to the same source variable, so the copy between them stays. In retail both are r7. With `i` as the
paint counter they merge, and the costs of the dump then give retail's registers for all values that live through the paint loop.

Proposal: round 21 folder, `proposals-4/0x2c0534.md`, confidence medium to high. Not compiled.
