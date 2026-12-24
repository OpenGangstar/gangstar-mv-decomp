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

## Round 21 (r21-d3): cause of the remaining difference

The attempt count is now 9: three snippet files that repeated parts of this function were compiled and are counted. The proposed body itself was not compiled.

- The saved refilter helper takes a `Character*`. The conversion from `Player*` adds a null test, which hides the call from the branch predictor and gives the riding block a frequency of 195 instead of 91. With 91 the simulated block order is the retail order. A member function has no null test.
- Both flipped compares are explained by inline accessors, whose values get a higher SSA number: `shape->GetBody()` and `getTaggedBy()`. This was seen in one of the counted snippets.

## Round 21: the approved extra attempt (attempts so far: 10): object match, not integrated

The count is the 6 above, 3 snippet compiles of round 21 that repeated parts of this function, and this one. The user approved
one compile of a complete standalone text. `VehicleNotifyCharactersOfDespawn.cpp` is now exactly that text. It
replaces the earlier best source, which is in the Git history.

Compiled once, as that standalone file, with the flags of `tu-vehicle`: 580 of 580 bytes, and no byte differs outside
relocated fields. All seven call targets and the three GOT globals are the retail ones. Nothing was linked and no unit selects the
function, so it earns no credit. All three points of the proposal were right: the inline `stopRiding()` member, and
the inline accessors `GetBody()` and `getTaggedBy()`.

It is not in `src/game/vehicles/Vehicle.cpp`, because the approved body does not compile word for word on that file's class view:

| Approved text | View in Vehicle.cpp |
| --- | --- |
| `Player::setHoveredObject` / `GetHoveredObject`, slots 9 and 17 | `Player::setVehicle` and `getVehicle() const`, the same slots |
| `Vehicle::GetBody()`, returns `b2Body*` | `getBody() const`, returns `const void*`; the vtable emitted there needs this name |
| `Character::GetVehicle()` | `getVehicle()` |
| `targetVehicle` 0x560, `target` 0x64c, both `LevelObject*` | `lastHitVehicle`, `chaseVehicle`, both `Vehicle*` |
| `enterVehicle` 0x710 | `moveTarget` |
| `taggedBy` +0x114, `LevelObject*` | `field114`, `int` |

The other fields are missing there. Renaming in the body or changing these types is a new form and needs the user's permission.
The field types matter: `LevelObject*` fixed two compare orders in an earlier attempt.
