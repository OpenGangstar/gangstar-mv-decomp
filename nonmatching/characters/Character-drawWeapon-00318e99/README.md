# Character::drawWeapon (`_ZN9Character10drawWeaponEv`, 0x318e98, 364 B)

Status: nonmatching after 6 attempts (round 6, worker audio). Unit `character-draw-weapon`, GOT generic mode (got-tools-v2).

Best result: 372 B against retail 364 B, with 228 non-reloc diffs (most of them are the size shift). The block order and
the shared epilogue match after these changes:
- `__builtin_expect(isCurrentAnimation(121, ...), 1)`
- `__builtin_expect(isAnimationEnded(...), 1)`
- `__builtin_expect(slot68(), 1)`

Remaining differences:
1. The cover animation choice. Retail sets `r5 = 85`, then runs `cmp; bne skip; movs r5, #87` inline. Both the ternary form and the
   `animation = 85; if (!flag) animation = 87;` form send the 87 store to an out-of-line block.
2. The `stateFlags & 0x10000` test. Retail uses `lsls r2, r3, #15; bmi`. We emit `movs/lsls` for the constant followed by `ands`.
   A 1-bit bitfield at bit 16, or a signed shift test, may reproduce the retail form.

Callees: CharacterAnimator::isCurrentAnimation/isAnimationEnded/isCurrentMainAnimation/
isMainAnimationEnded, Character::isBehindCover, isInAVehicle, setNextAnimation2,
Weapon::isGrenade, WeaponManager::isWeaponUsableFromVehicle (s_weaponManager through the GOT),
GameObjectManager::isBoat/isMoto. Virtual slot 68 (+272) returns bool. Slot 79 (+316) is
getCurrentWeapon. Slot 98 (+392) is playAnimation.

## Round 20 diagnosis (r20-layout; the saved form was recompiled unchanged, no new form compiled)

- **Cover animation (difference 1):** the saved form uses the ternary, which puts the second constant out of line. In a snippet with other types
  and no `__builtin_expect`, `int k = 40; if (!flag) k = 55;` followed by an `||` guard gives exactly retail's shape
  (`movs r5, #40; cmp; bne; movs r5, #55` inline), and the ternary, an `if/else`, or the inverted ternary do not. So the source is probably
  `int animation = 85; if (!coverFlag3d6) animation = 87;`. The note above says that this form failed. That measurement was probably made
  together with the hints, which change the frequencies; this is an inference and was not tested.
- **Flag test (difference 2):** a plain `stateFlags & 0x10000` test does give `lsls #15; bmi` in a snippet; a one-bit bitfield gives `ldrb`
  and is ruled out. Ours keeps the `ands` because its result is used again as the 0 argument of `playAnimation`
  (`str r3, [sp, #8]`). Retail passes r0 there, the zero result of `isInAVehicle()`. Why CSE picks r0 in retail is open.
- **Layout without hints:** not explained. The `isAnimationEnded` test after `isCurrentAnimation(121, ...)` is inline in retail, so it needs at
  least 40% and the higher branch probability, but the call heuristic gives 29%. The second pair (103), which has the same shape, is out of line as the heuristic predicts.
  The hints only hide this, and a form with hints is not acceptable as a final source.

Attempts: 6, unchanged.

Free recheck 2026-12-25 (not counted): `CharacterDrawWeapon.cpp` in today's `tu-character`: 372/364, 228 differing bytes.
