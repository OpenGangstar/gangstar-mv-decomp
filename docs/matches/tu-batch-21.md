# TU rollout batch 21

The twenty-first batch after [batch 20](tu-batch-20.md). It adds 7 functions (3,572 bytes) to 5 existing
translation units. The scope, the headers and the verifier are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x28d5f8` | `Application::_Draw()` | Application.cpp | 1584 |
| `0x28dc28` | `Application::UpdateAfterMovie()` | Application.cpp | 736 |
| `0x327bd4` | `Player::canDetect(Character*)` | Player.cpp | 560 |
| `0x325f8c` | `NPC::OnDespawn()` | NPC.cpp | 276 |
| `0x2e4324` | `SideMissionManager::draw()` | SideMissionManager.cpp | 240 |
| `0x333094` | `AnimatorTreeSelector::setBlend2_5Weights(int, float, float)` | AnimatorTree.cpp | 156 |
| `0x327bc0` | `non-virtual thunk to Player::canDetect(Character*)` | Player.cpp | 20 |

The project owner allowed one more compile for each of seven functions. Six of them had a saved form and one small named
change; five of those match in their file. `Application::UpdateAfterMovie` was finished earlier and only waited for
`Application::_Draw`, which places the shared static data.

The other two do not match. `RenderFX::Event::GetCharacterPath` equals retail itself, but its `inline` changes two
destructors of the same file. `PhysicAttributes::IntersectSegmentWithHeightMap` moved further from retail. Their notes
are under `nonmatching/`.

## Compiler findings

- `draw` and `init` of `SideMissionManager` show that GCC expands the callers of a small helper together with it.
  Defining `init` before the helper changed the order of the string pool, while moving `draw` had no effect.
- When two pointers are compared for equality, the order written in the source decided the operand order in
  `NPC::OnDespawn` and `Player::canDetect`.
- One wrong parameter type in a class view changes only the imported symbol name. The function can equal retail in every
  byte and still call the wrong import.

## Totals

The 5 changed units were compiled, linked and compared with retail again. The others have not changed since batch
20. `record` verified 7,731/8,016 game functions, 674,432/915,850 code bytes (73.64%) and 256/67,204 data bytes, with no
mismatches.
