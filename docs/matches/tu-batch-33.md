# TU rollout batch 33

The thirty-third batch, after [batch 32](tu-batch-32.md). It adds 4 functions (12,990 bytes) to 4 existing translation units. The
scope, the headers, the tools and all compiler flags are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x33b540` | `Car::UpdatePhysic(float)` | Car.cpp | 7012 |
| `0x2d9908` | `CCustomSceneManager::drawAll(glitch::scene::ISceneNode*)` | CCustomSceneManager.cpp | 2364 |
| `0x2b0ab0` | `PhysicAttributes::GetNextRandomPos(int, int, glitch::core::vector3d<float>)` | PhysicAttributes.cpp | 1874 |
| `0x32acd8` | `Player::Update(int)` | Player.cpp | 1740 |

## How they were matched

These functions had been parked as near misses. Each was opened again, and the cause of every difference was read from compiler dumps before
a new form was compiled, at most six in one visit. The history of each function is in its research note in this folder. The functions that
stay open have their new results in their notes under `nonmatching/`.

`Player::Update` and `CCustomSceneManager::drawAll` stood in their units as open extras before. Both now match and are credited, so batch 32's
entry for `drawAll` is out of date. Two open extras stay in `src` without credit: `CCustomBatchGridSceneNode::CreateCollisionsList` and
`ContactFilter::ShouldCollide`.

## Findings that a match proved

- Tests moved into or out of an early-inlined helper change the block frequencies after jump threading, and those decide which global offset gets
  a high register (`Player::Update`).
- Three direct tests with a `continue` each give a loop other frequencies than one flag test (`PhysicAttributes::GetNextRandomPos`).
- A size threshold passed to a helper that is inlined late is hidden from the branch estimate (`CCustomSceneManager::drawAll`).
- A named `bool` condition is threaded after the profile. The label of an inlined constructor at the start of an arm keeps the threaded block
  separate, with its old frequency (`Car::UpdatePhysic`).

## Inferred source

Some source is inferred from the generated code. Nothing in retail proves its names or that it existed. Comments mark it:

- `s_dragMode` in `Car::UpdatePhysic`, a static that is never written. GCC removes its test, and only the effect on the branch estimates agrees
  with retail. This is the weakest evidence in the batch. The same function has two inferred inline tests (`isEngineKept`, `isCliff`), and the
  places of the locals `rearAxle` and `push` are inferred.
- A repeated test in the second loop of `PhysicAttributes::GetNextRandomPos`. It leaves no code. Only the block frequencies support it.
- The helpers `sortNodes` (`CCustomSceneManager::drawAll`) and `canSprint` (`Player::Update`).

The edge scans and the lane arithmetic of `GetNextRandomPos`, and `Car::UpdatePhysic`, are adapted from West Coast Hustle's decompilation.

## Totals

The 4 changed units were compiled, linked and compared with retail again. The others are unchanged since batch 32.
`record` verified 7,977/8,016 game functions, 846,442/915,850 code bytes (92.42%) and 256/67,204 data bytes, with no mismatches.
