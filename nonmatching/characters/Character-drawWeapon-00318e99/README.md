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
