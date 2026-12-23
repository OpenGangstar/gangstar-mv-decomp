# WeaponManager::swapWeapon (`_ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos`, 0x2c7db4, 152 B)

Status: nonmatching after 5 attempts (4 in round 7 by worker audio, 1 by r8-small). Unit `weapon-manager-swap-weapon`, GOT generic mode (got-tools-v2).
Census kinds: GOTOFF-rodata (the "l_h_weapon-node" string).

Best result: sizes equal at 152 B, 17 non-reloc diffs. The only remaining difference is a register permutation.

| Value | Retail | Ours |
|---|---|---|
| weapon | r4 | r7 |
| GOT base | r5 | r4 |
| character | r7 | r5 |

`infos` (r6) and `this` (r8) match. `__builtin_expect(!isDouble(), 1)` fixed the block layout (160 -> 152 B).

Tried without effect:
- Nesting the rocket-reload condition.
- Going through a local `Character*`.

The same source inside `tu-weapon-manager` gives the same bytes, so the unit context is not the
cause.

Attempt 5 replaces the `__builtin_expect` block with
`leftHand = weapon->isDouble() ? 0 : ...getSceneNodeFromUID(...); if (leftHand) leftHand->removeAll();`.
It gives retail's registers (weapon r4, GOT base r5, infos r6, character r7) but the 160-byte
layout, with the lookup placed after the epilogue. The register swap in the kept source therefore
comes from the high block frequency that `__builtin_expect` gives the lookup. Retail needs a form
that makes the lookup slightly likely, enough to keep it in line, without that weight.
