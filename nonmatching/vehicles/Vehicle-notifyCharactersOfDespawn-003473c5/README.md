# Vehicle::notifyCharactersOfDespawn (`_ZN7Vehicle25notifyCharactersOfDespawnEv`, 0x3473c4, 580 B)

Status: nonmatching after 6 attempts (round 9, worker audio). GOT generic mode.
Census kinds: GLOB_DAT and RELATIVE-named: `GameObjectManager::s_gom`, `Player::s_player`, `PhysicAttributes::s_world`.

Best (the kept source): 588/580 B, 325 non-reloc diffs.
- The character loop matches retail instruction for instruction, apart from two compare operand orders.

What the function does:
- Walks `GameObjectManager::GetFirst(0)` characters (`isCharacter`). For each character it clears the references to this vehicle: target vehicle 0x560, target 0x64c, `GetVehicle()` (slot 67) via `setVehicle(0)`, the ground shape 0x42c whose body is this vehicle's body, tagged-by (this+0x114) via `setTaggedVehicle(0)` plus slot 11, and riding vehicle 0x4bc, which also refilters the body shapes.
- Then does the same for `Player::s_player`, whose Character base is at +4. This adds `_SetTarget`, hovered-object slots 17/9 with the flag 0x464 bit 1, Player fields 0x704/0x710, and `setLastUsedVehicle`.

Remaining differences:
1. **Operand order:** the ground-shape test (retail `cmp r0, r6`) and the `taggedBy` test (retail `cmp r4, r3`) compare in reverse. Swapping source order changes nothing. For two other tests, typing the field as `LevelObject*` fixed the order.
2. **Player block layout:** retail places the out-of-line player blocks as targetVehicle, 0x710 (with a duplicated 0x704 test), 0x704, shape, riding, then `_SetTarget`, hovered, lastUsed. Ours puts riding first, so the 0x710/0x704 branches go out of `beq` range: +8 B.

Tried:
- Swapping compare operands in source.
- Typing fields as `LevelObject*`: fixed targetVehicle and target.
- A local `body` for the shape test.
- Writing the refilter loops inline instead of a helper.
