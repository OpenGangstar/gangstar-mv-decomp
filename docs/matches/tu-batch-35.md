# TU rollout batch 35

The thirty-fifth batch, after [batch 34](tu-batch-34.md). It adds 10 functions (8,290 bytes) to 8 existing translation units. The
scope, the headers, the compiler flags and the tools are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x363f34` | `ASprite::PaintModule(int, int, int, int) const` | ASprite.cpp | 1868 |
| `0x2bc0ac` | `MiniMap::_calculateXYOffset(glitch::core::vector3d<float> const&, glitch::core::rect<int> const&, bool, bool) const` | MiniMap.cpp | 1856 |
| `0x2fd3b8` | `ScriptCommands::ActorDriveBad::update(int)` | ScriptCommands.cpp | 884 |
| `0x2c8240` | `AIController::update(int)` | AIController.cpp | 782 |
| `0x2aea34` | `PhysicAttributes::GetHeight(glitch::core::vector3d<float> const&, float, int, bool)` | PhysicAttributes.cpp | 732 |
| `0x351048` | `CameraManager::updateFreeLook(int)` | CameraManager.cpp | 668 |
| `0x2fcf58` | `ScriptCommands::UpdateCheckpoint(Checkpoint*, bool)` | ScriptCommands.cpp | 648 |
| `0x32ea0c` | `SpawnZone::GetClosestSpawnPoint(glitch::core::vector3d<float> const&, int, LevelObject const*, bool, bool, bool)` | SpawnPoint.cpp | 600 |
| `0x32c568` | `SpawnPoint::_getCopMetatype(int) const` | SpawnPoint.cpp | 164 |
| `0x36ee80` | `SoundManager::isSoundPlaying(int, int)` | SoundManager.cpp | 88 |

## How they were matched

These functions had been parked as near misses. Each was opened again, and the cause of every difference was read from compiler dumps before
a new form was compiled, at most six in one visit. The history of each function is in its research note in this folder. The functions that
stay open have their new results in their notes under `nonmatching/`.

## Source that only steers the compiler

Seven functions contain statements that leave no code in the binary, or that are arranged only for the compiler. They give GCC the branch
estimates or the internal numbering that retail's block order, registers or stack slots need. **Retail does not show these statements, and
they are probably not the original source.** The compiled bytes are identical to retail. The source marks them as inferred.

| Function | Statements |
|---|---|
| `PhysicAttributes::GetHeight` | two empty scope objects, two calls of an empty function (`trace`), the test `isFlat(info) > 0` |
| `CameraManager::updateFreeLook` | three helpers that are called through function pointers (`isOptionSet`, `testCamera`, `findLookAxis`) |
| `ScriptCommands::UpdateCheckpoint` | the helper `canReachCheckpoint` with three results, two empty constructors, one call and test written twice |
| `ASprite::PaintModule` | a second comparison in `hasTexture()` whose result is always known |
| `MiniMap::_calculateXYOffset` | a test of `centered` where it is always false |
| `AIController::update` | two calls of an empty function (`trace`), an empty constructor |
| `SpawnPoint::_getCopMetatype` | two calls of an empty function (`trace`) |

A more natural source with the same bytes should replace them if one is found.

## Other inferred source

- `SpawnZone::GetClosestSpawnPoint`: the accessor `kindOf`.
- `ActorDriveBad::update`: the locals `current`, `crashed` and `moving`, and several field names.
- `MiniMap.cpp` no longer needs its stand-in `rotateQuarterTurn`. GCC now makes retail's clone of `rotateXYBy` itself.

## A missing return value

`SoundManager::isSoundPlaying` calls `nativeIsMediaPlaying` on one path and does not return its result. The value is still in the return
register, so retail works. The C++ language does not define this. **A port should add the missing `return`.** It is absent here because no
form with a `return` matched. The likely reason is that GCC then moves a constant in front of a branch; the compiler dumps were not
checked for this.

## Findings that a match proved

- One more released SSA name without code: a second comparison that value range propagation folds into a PHI (`PaintModule`).
- A call and a test that are written twice and lead to one shared block are joined after register allocation. They shift the choice of a
  scratch register by one step (`UpdateCheckpoint`).
- GCC joins a load with a temporary of partial redundancy elimination, but never two user locals (`ActorDriveBad::update`).
- A test that value range propagation removes lowers the frequency of everything behind it (`_calculateXYOffset`).
- If both arms of a test start with a call, the call estimate cancels (`_getCopMetatype`).
- A test whose arm is a `continue` gets no loop exit estimate (`AIController::update`).

## Totals

The 8 changed units were compiled, linked and compared with retail again. The others are unchanged since batch 34.
`record` verified 7,997/8,016 game functions, 865,192/915,850 code bytes (94.47%) and 256/67,204 data bytes, with no mismatches.
