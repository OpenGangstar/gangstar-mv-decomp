# WeaponManager::swapWeapon (`_ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos`, 0x2c7db4, 152 B)

Status: nonmatching after 4 attempts (round 7, worker audio). Unit `weapon-manager-swap-weapon`, GOT generic mode (got-tools-v2).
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
