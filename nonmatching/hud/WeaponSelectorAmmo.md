# WeaponSelector::drawNumber / drawAmmo (nonmatching)

Source: `WeaponSelectorAmmo.cpp`. Results are from the standalone probe; no unit was created.

## drawNumber: `_ZNK14WeaponSelector10drawNumberEiRiii`, 0x2c0534, 168 B

What the function does:
- Calls `sprintf(text, "%i", number)` into `signed char text[8]`.
- Finds the last digit, at most index 4.
- Paints each digit right to left: frame = char - 6, and `x -= GetFrameWidth(frame) + spacing`.
  The width is the inline `right - left`, with `right` read first.

The digit body and register use match. The last-index search does not:
- Retail peels `text[0]`, then runs `i = 0; while (i + 1 <= 4 && text[i + 1]) i++;` with the index test first.
- GCC either bounds-checks after the character test or rotates the count loop.

Six search forms were tried:
1. a while loop with `last + 1 <= 4`
2. a for loop with `last = i`
3. an explicit break loop
4. `len < 5 && text[len]`, then `len - 1` (closest: 46 diff lines)
5. a for loop with break
6. `text[len] && len < 5`

## drawAmmo: `_ZNK14WeaponSelector8drawAmmoEv`, 0x2c05dc, 236 B

The nested-if form in the source matches except for the ammo-type guard:
- Retail tests `cmp r0,#9; beq` and then `cmp r0,#0; blt`.
- GCC folds the `>= 0` test into `subs r6, r0, #0` and checks it first.

Six forms were tried:
1. early returns (wrong frame and register allocation)
2. nested if
3. `!(t < 0)`
4. a separate `== 9` return
5. a bool temporary
6. `> -1`

Forms 2, 3, 5 and 6 produced the same bytes.
