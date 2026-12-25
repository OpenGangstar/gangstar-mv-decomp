# TU rollout batch 34

The thirty-fourth batch, after [batch 33](tu-batch-33.md). It adds 10 functions (10,460 bytes) to 9 existing translation units. The
scope, the headers and the tools are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x2cc198` | `SaveGame::LoadAndApply(char const*)` | SaveGame.cpp | 2652 |
| `0x2af084` | `PhysicAttributes::ComputeShortestPath(int, int, glitch::core::vector3d<float>, glitch::core::vector3d<float>, float)` | PhysicAttributes.cpp | 1984 |
| `0x2e73e0` | `Race::evaluate()` | Race.cpp | 1384 |
| `0x2aff18` | `PhysicAttributes::FillPointsFromZone(int, glitch::core::aabbox3d<float> const&, std::vector<SpawnPointInfo, GameAllocator<SpawnPointInfo> >&)` | PhysicAttributes.cpp | 932 |
| `0x32d9c0` | `SpawnZone::spawn(SpawnPointInfo const&)` | SpawnPoint.cpp | 908 |
| `0x333588` | `AnimatorTreeSelector::switchAnimation(int, AnimationManager::Clip*, int, AnimationManager::Clip*, int)` | AnimatorTree.cpp | 876 |
| `0x30cdbc` | `Character::getClosestVehicleFrom(bool) const` | Character.cpp | 588 |
| `0x30a2d8` | `ScriptManager::loadScriptFile(char const*, Script::eType)` | ScriptManager.cpp | 528 |
| `0x2ca070` | `WantedLevelManager::update(double)` | WantedLevelManager.cpp | 332 |
| `0x31ff78` | `DayTime::adjustTime()` | DayTime.cpp | 276 |

## How they were matched

These functions had been parked as near misses. Each was opened again, and the cause of every difference was read from compiler dumps before
a new form was compiled, at most six in one visit. The history of each function is in its research note in this folder. The functions that
stay open have their new results in their notes under `nonmatching/`.

## Source that only steers the compiler

Five functions contain statements that leave no code in the binary. They were chosen because they give GCC the branch estimates that
retail's block order, registers or stack slots need. **Retail does not show these statements, and they are probably not the original
source.** The compiled bytes are identical to retail. The source marks each statement as inferred.

| Function | Statements |
|---|---|
| `AnimatorTreeSelector::switchAnimation` | calls of an empty function (`trace`), a redundant `if (this)` |
| `WantedLevelManager::update` | calls of an empty function (`trace`) |
| `ScriptManager::loadScriptFile` | a test of a helper that always returns 1, a call of an empty function, a redundant `if (this)` |
| `Race::evaluate` | a redundant `if (!this) return false;` |
| `DayTime::adjustTime` | a redundant null test with a message in its other arm |

A more natural source with the same bytes should replace them if one is found.

## Other inferred source

- `SpawnZone::spawn`: a loop that runs once, an unsigned copy of the metatype, two empty constructors, and `__builtin_expect` on two tests.
- `Character::getClosestVehicleFrom`: several inline helpers, among them the downcast `toVehicle`.
- `SaveGame::LoadAndApply`: always-inline copy helpers and the `int` results of the two block readers.
- `PhysicAttributes::ComputeShortestPath`: the local `count` in front of the search loop.

## Open extras

`PhysicAttributes::UpdateManagedBroadPhase` (2788 bytes) now stands in `tu-physic-attributes` as an open extra (docs/BUILDING.md). It has
exactly retail's size, **its code differs from retail, and it gets no credit**. It fixes the place of a static, and with it the statics of
`FillPointsFromZone`. Three open extras now stand in `src`, with `CCustomBatchGridSceneNode::CreateCollisionsList` and
`ContactFilter::ShouldCollide`.

## Findings that a match proved

- Each statement in a loop condition takes one released SSA name when GCC copies the loop header. A local in front of the loop shifts all
  later names (`ComputeShortestPath`).
- A block that holds only PHI copies loses its frequency when GCC leaves SSA form. A pointer conversion between classes keeps it
  (`getClosestVehicleFrom`).
- A `switch` in a helper that is inlined late gives the test in front of it a call estimate (`SpawnZone::spawn`).

## Compiler flags

`tu-race` gains `-fstack-protector`, because `Race::evaluate` calls `__stack_chk_fail` in retail. All functions that the unit held before
stay identical.

## Totals

The 9 changed units were compiled, linked and compared with retail again. The others are unchanged since batch 33.
`record` verified 7,987/8,016 game functions, 856,902/915,850 code bytes (93.56%) and 256/67,204 data bytes, with no mismatches.
