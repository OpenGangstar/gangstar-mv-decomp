# TU rollout batch 20

The twentieth batch after [batch 19](tu-batch-19.md). It adds 24 functions (9,604 bytes) to 17 existing
translation units. The scope, the headers and the verifier are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x2d5a04` | `CCustomBatchGridSceneNode::updateCells(glitch::core::vector3d<float>&, float, float)` | CCustomBatchGridSceneNode.cpp | 1336 |
| `0x3102e8` | `Character::init()` | Character.cpp | 760 |
| `0x359998` | `Menus::OptionGameSettings::Notify(MenuWidget const*, int)` | MenuState.cpp | 724 |
| `0x2be240` | `SlideControl::processTouch(long)` | SlideControlProcessTouch.cpp | 668 |
| `0x3473c4` | `Vehicle::notifyCharactersOfDespawn()` | Vehicle.cpp | 580 |
| `0x2a27c0` | `MeshCollision::checkCollision(glitch::core::triangle3d<float> const&, glitch::core::line3d<float> const&) const` | MeshCollision.cpp | 506 |
| `0x28d220` | `void displayNumberWithHUDSprite<float>(float, int, int, char const*)` | Application.cpp | 504 |
| `0x2891f4` | `void displayNumberWithHUDSprite<int>(int, int, int, char const*)` | Application.cpp | 480 |
| `0x28d418` | `void displayNumberWithHUDSprite<unsigned int>(unsigned int, int, int, char const*)` | Application.cpp | 480 |
| `0x30dbb4` | `Character::isUnderVehicle() const` | Character.cpp | 432 |
| `0x3149f0` | `AllInOneInfo::Construct(AllInOneDefinition&)` | Character.cpp | 360 |
| `0x34e660` | `Vehicle::disable()` | Vehicle.cpp | 360 |
| `0x29c794` | `CollisionHelpers::Segment2D::getClosestPoint(b2Vec2 const&, float&) const` | CollisionHelpers.cpp | 306 |
| `0x30d298` | `Character::resetTurning(bool)` | Character.cpp | 252 |
| `0x2c0a34` | `Wheel::processTouch(long)` | Wheel.cpp | 220 |
| `0x2a50c8` | `PhysicInfo::Reset(b2World*)` | PhysicAttributes.cpp | 216 |
| `0x3688d0` | `AccelerometerGlf::update(double)` | AccelerometerBase.cpp | 212 |
| `0x2bbae4` | `MiniMap::update(double)` | MiniMap.cpp | 204 |
| `0x31dcac` | `Checkpoint::Update(int)` | Checkpoint.cpp | 196 |
| `0x323234` | `Lock::update()` | Lock.cpp | 196 |
| `0x28111c` | `MemMgr::Realloc(void*, unsigned int, char const*, int)` | memory.cpp | 180 |
| `0x34e05c` | `Vehicle::addPassenger(Character*)` | Vehicle.cpp | 156 |
| `0x290db0` | `GS3DStuff::IsAllStreamingDone()` | GS3DStuff.cpp | 140 |
| `0x325f04` | `NPC::notifyTargeted(bool, Character*)` | NPC.cpp | 136 |

The project owner allowed one more compile for each of 48 functions: 37 with a written diagnosis and a proposed text,
and 11 that already matched in the object file and needed one small named change. 46 were compiled, each in
one form; `SideMissionManager::draw` was also tried at a second place in its file, as its text allowed. The table holds
the ones that match in their file. The other two were not compiled, because their approved text did not fit the current
file. The notes under `nonmatching/` describe every miss. Functions that equal retail only in the object file, such as
`Application::_Draw`, are not counted.

## Compiler findings

- The operand order of a comparison of two registers probably depends on the declarations around the function:
  the same body of `NPC::OnDespawn` had retail's order in one state of its file and the opposite order in another.
- GCC numbers the clones of an inline function per file. Adding functions can rename a clone that a unit lists
  as a local extra, without changing its bytes.
- A WEAK function with one caller needs `inline` on its definition, and `__attribute__((used))` when GCC would
  otherwise drop it after inlining.
- A string literal that retail keeps outside the merged string pool is a named constant array.

## Totals

The 17 units and `tu-slide-control`, whose source also changed, were compiled, linked and compared with retail again. The others have not changed since batch
19. `record` verified 7,724/8,016 game functions, 670,860/915,850 code bytes (73.25%) and 256/67,204 data bytes, with no
mismatches.
