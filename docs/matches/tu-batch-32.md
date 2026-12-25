# TU rollout batch 32

The thirty-second batch, after [batch 31](tu-batch-31.md). It adds 14 functions (12,080 bytes) to existing translation units. The scope,
the headers and the tools are unchanged. 9 units gain functions. `tu-player` gains none, but the source of its open extra changed.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x2b2610` | `ContactListener::Add(b2ContactPoint const*)` | PhysicAttributes.cpp | 3244 |
| `0x2d1084` | `CCustomBatchGridSceneNode::updateBillboards()` | CCustomBatchGridSceneNode.cpp | 1432 |
| `0x2d941c` | `CLowResCitySceneManager::drawAllWater(glitch::scene::CSceneManager*, int)` | CCustomSceneManager.cpp | 1260 |
| `0x2daeec` | `CGameFactory::createMaterial(glitch::collada::CColladaDatabase const&, glitch::video::IVideoDriver*, glitch::collada::SMaterial*, glitch::collada::CRootSceneNode*)` | CGameFactory.cpp | 1064 |
| `0x291dec` | `GS3DStuff::checkForDespawn(LevelObject*)` | GS3DStuff.cpp | 956 |
| `0x358030` | `MenuManager::_zoomMap(std::list<Point2D<short>*, GameAllocator<Point2D<short>*> > const&)` | MenuManager_Map.cpp | 928 |
| `0x29033c` | `GS3DStuff::checkVehicleProximity(std::vector<Vehicle*, GameAllocator<Vehicle*> >&)` | GS3DStuff.cpp | 892 |
| `0x2ad244` | `PhysicAttributes::UpdateEdgesCollisions(int)` | PhysicAttributes.cpp | 636 |
| `0x2d41ac` | `global constructors keyed to .._sources_Game_GLitchExtensions_CCustomBatchGridSceneNode.cpp` | CCustomBatchGridSceneNode.cpp | 476 |
| `0x2c97f8` | `BehaviorManager::load(char const*)` | BehaviorManager.cpp | 404 |
| `0x30dd8c` | `Character::setDestinationFromAIDestination(LevelObject*)` | Character.cpp | 292 |
| `0x30c770` | `Character::roundCorner(glitch::core::vector3d<float> const&)` | Character.cpp | 224 |
| `0x36cd08` | `CharacterSFXManager::triggerAnimationMapSound(Character*, int, int, int, bool) const` | CharacterSFXManager.cpp | 160 |
| `0x2d65f4` | `CreateCollisionCallbackWithSleep(int, void*, void*)` | CCustomBatchGridSceneNode.cpp | 112 |

## How they were matched

These functions had been parked as near misses. Each was opened again, and the cause of every difference was read from compiler dumps before
a new form was compiled, at most six in one visit. The history of each function is in its research note in this folder. The functions that
stay open have their new results in their notes under `nonmatching/`.

## Open extras

Five of these functions were exact, or almost, but waited for an unmatched function in the same file. That function now stands in the unit
as an open extra (docs/BUILDING.md). It has exactly retail's size, **its code differs from retail, and it gets no credit**. Comments in the
source say so. Every credited function is still compared with retail byte for byte.

| Open extra | Bytes | Credited functions that need it |
|---|---|---|
| `CCustomBatchGridSceneNode::CreateCollisionsList` | 4840 | `updateBillboards`, `CreateCollisionCallbackWithSleep`, the static initializer |
| `ContactFilter::ShouldCollide` | 2884 | `ContactListener::Add` |
| `CCustomSceneManager::drawAll` | 2364 | `CLowResCitySceneManager::drawAllWater` |

`tu-ccustom-scene-manager` also holds two uncredited stand-ins for compiler clones of `renderListAutoBatching`. They are 760 bytes long, retail's
are 762 and 764.

## Findings that a match proved

- Loops that stand outside the test of their count keep more estimated weight than loops inside it, with the same code shape
  (`BehaviorManager::load`).
- Declaring locals earlier makes a value conflict with more others, which lowers its priority for a register (`MenuManager::_zoomMap`).
- A conversion from a derived to a base pointer adds a null test that leaves no code but frees an SSA name, which moves stack slots
  (`GS3DStuff::checkVehicleProximity`).
- A flag test and a distance test joined in one `bool` keep the distance block cold and the tests after it warm (`GS3DStuff::checkForDespawn`).
- A null-check helper that returns its argument removes the call estimate from a test (`CGameFactory::createMaterial`).
- A value that the compiler lifts out of a loop gets a new SSA name. If retail has it first in a comparison, the source has a local in front
  of the loop (`PhysicAttributes::UpdateEdgesCollisions`).
- A local static gets its `.bss` place when its function is expanded, and copies made by the inliner are expanded first
  (`CreateCollisionCallbackWithSleep`).

## Inferred source

Some source is inferred from the generated code. Nothing in retail proves its names or that it existed. Comments or the research notes mark it:

- `s_ignoreVehicleDoors`, a static that is never written, in `Character::setDestinationFromAIDestination`. GCC removes its test, and only the
  effect on the branch estimates agrees with retail. This is the weakest evidence in the batch. The same function has the inferred helper
  `chooseDoor` with a `goto`.
- Helpers without a retail symbol: `isZero` (`Character::roundCorner`), `checkedPointer` (`CGameFactory::createMaterial`), and `refreshNearCar`
  with `always_inline` (`GS3DStuff::checkVehicleProximity`).
- Locals: `marked` and `outside` in `GS3DStuff::checkForDespawn`, `firstCorner` in `PhysicAttributes::UpdateEdgesCollisions`.
- The order of two functions in `CCustomBatchGridSceneNode.cpp`, and the spelling of a library pointer assignment in `CCustomSceneManager.cpp`.
- In the uncredited open extras: some locals in `CreateCollisionsList` exist only for its size, and `canMove` in `Player::Update`.

## Compiler flags

- `tu-batch-grid`: `-fno-data-sections` replaces `-fdata-sections`, because retail addresses the data of this file from one `.bss` block.
- `tu-cgame-factory`: `-fstack-protector` is new, because `createMaterial` calls `__stack_chk_fail` in retail. `-finline-limit=72` is new and
  inferred: without it the function has 1,388 bytes instead of 1,064.
- `tu-ccustom-scene-manager`: `-finline-limit=80` replaces 72. The value is inferred: at 72 `drawAllWater` has 1,536 bytes instead of 1,260.

All functions that these units held before stay identical.

## Totals

The 10 changed units were compiled, linked and compared with retail again. The others are unchanged since batch 31.
`record` verified 7,973/8,016 game functions, 833,452/915,850 code bytes (91.00%) and 256/67,204 data bytes, with no mismatches.
