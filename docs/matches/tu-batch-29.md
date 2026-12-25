# TU rollout batch 29

The twenty-ninth batch, after [batch 28](tu-batch-28.md). It adds 26 functions (18,918 bytes) to 18 existing translation
units. The scope, the headers and the compiler flags are unchanged. The verifier has one new rule.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x371770` | `DP_Default::onKeyboardInput(glitch::SEvent::SKeyInput)` | DebugConsole.cpp | 2180 |
| `0x308ef0` | `ScriptManager::update(int)` | ScriptManager.cpp | 2140 |
| `0x2ac54c` | `DestructibleInfo::update(unsigned int)` | PhysicAttributes.cpp | 1436 |
| `0x31d630` | `Character::setProperty(int, int)` | Character.cpp | 1420 |
| `0x318930` | `Character::onAnimationEnd(Character*, AnimationManager::Clip)` | Character.cpp | 1384 |
| `0x34b55c` | `Vehicle::CreateBody()` | Vehicle.cpp | 1216 |
| `0x354e08` | `MenuManager::setText(MenuManager::eText, char const*, int*)` | MenuManager.cpp | 1132 |
| `0x354220` | `VehicleCamera::update(float)` | VehicleCamera.cpp | 1004 |
| `0x2e5d50` | `MissionConditionDriveWell::evaluate(int)` | MissionConditionDriveWell.cpp | 636 |
| `0x357dd8` | `MenuManager::_drawMap() const` | MenuManager_Map.cpp | 588 |
| `0x316b30` | `Character::reloadWeapon()` | Character.cpp | 576 |
| `0x31fcf0` | `DayTime::UpdateNeonObjects()` | DayTime.cpp | 536 |
| `0x2e1970` | `CStreamTextureManager::Update(int)` | CStreamTextureManager.cpp | 488 |
| `0x286b80` | `Application::HandleEvent(glf::Event, void const*)` | Application.cpp | 476 |
| `0x2b98f8` | `Cash::updateCounter(double)` | Cash.cpp | 436 |
| `0x31084c` | `Character::throwOutDriver(bool)` | Character.cpp | 436 |
| `0x29697c` | `GS3DStuff::PrintNodeProperties(glitch::scene::ISceneNode*, bool, int)` | GS3DStuff.cpp | 400 |
| `0x2dd154` | `CustomSkyBoxSceneNode::setTex(char const*)` | CustomSkyBoxSceneNode.cpp | 364 |
| `0x3145c8` | `Character::isTargetInRange(float, float)` | Character.cpp | 336 |
| `0x37221c` | `DP_Bike::onKeyboardInput(glitch::SEvent::SKeyInput)` | DebugConsole.cpp | 304 |
| `0x2ac2fc` | `PhysicAttributes::~PhysicAttributes()` | PhysicAttributes.cpp | 296 |
| `0x2ac424` | `PhysicAttributes::~PhysicAttributes()` | PhysicAttributes.cpp | 296 |
| `0x36f2cc` | `SoundManager::_getReadySound(int)` | SoundManager.cpp | 276 |
| `0x30f828` | `Character::setAnimation2(int, float, bool, int, int, bool (*)(Character*, AnimationManager::Clip))` | Character.cpp | 252 |
| `0x3597f4` | `Menus::InGameMenu::Notify(MenuWidget const*, int)` | MenuState.cpp | 252 |
| `0x31dd9c` | `Checkpoint::grabSceneNode(int, void***)` | Checkpoint.cpp | 58 |

## Verifier rule (got-tools v3.7.19)

`MenuManager::setText` needs a `.rodata` section that also holds two exported constants, which the verifier refused so far. A
unit can now declare such a constant as a `global` part of a section that also holds a jump table, a named constant or a `C.N`
constant of the unit. The rule accepts only GLOBAL symbols with default visibility that retail defines exactly once, at the same
address and size. Their bytes are compared and get no credit. The rule is described in [BUILDING.md](../BUILDING.md) and tested in
`tests/test_tu_v3719.py`. Because the verifier changed, every unit was linked and compared again for this batch.

## How they were matched

These functions had been parked as near misses. Each was opened again: the cause of every difference was read from compiler dumps of the
saved source, and only then was a new form compiled, at most six in this visit. The history of each function is in its research note in
this folder. The functions that stay open have their new results in their notes under `nonmatching/`.

Findings that a match proved:

- A condition that contains a call is first kept in a 0/1 temporary, and the block weights are computed in that state. Jump threading
  corrects only the block directly behind the test. So `||` against `&&`, the order of the cases, and nested against joined tests change
  the block order and the registers (`ScriptManager::update`, `DayTime::UpdateNeonObjects`).
- An empty `case` that equals the default changes the block order of a `switch`. Two equal cases that GCC merges later double the
  frequency of their block (`DP_Default`, `DP_Bike`).
- Redundant null tests hide a call from the call estimate (`Character::throwOutDriver`, `Character::reloadWeapon`).
- A load before a loop is joined with the same load inside the loop only when both use the same member declaration.
- A store to a member of an array element has no declaration name in its memory expression. The extra dependencies decide scheduling
  ties (`Vehicle::CreateBody`).
- An inline member of 36 or more counted statements, called with a constant argument, stays a call until the branches are estimated at
  `-finline-limit=72` (`CustomSkyBoxSceneNode::setTex`).

## Inferred source

Some source is inferred from the generated code. Nothing in retail proves its names or that it existed. Comments or the research notes mark it:

- Helpers without a retail symbol: `traceNodeType` (`GS3DStuff::PrintNodeProperties`), `hasSceneNode` (`VehicleCamera::update`), the split
  `isInWindow` (`MenuManager::_drawMap`), `isInRange` (`DayTime::UpdateNeonObjects`), `getButtonAction` (`InGameMenu::Notify`),
  `isPassenger` and `canInterruptCurrentClip` (`Character`).
- Tests that leave no code: a repeated test of `player` and of `isMovingLeftward` (`DP_Default`), three null tests in
  `Character::throwOutDriver` and two tests of `this` in `Character::reloadWeapon`.
- Empty cases in `DP_Default` and `DP_Bike`, and two equal cases in `DP_Bike`.
- The empty destructor of `PathNode` (`PhysicAttributes`), the named flag `outdated` (`CStreamTextureManager::Update`), the integer
  `isDialog` (`MenuManager::setText`), the one-element array `center` (`Vehicle::CreateBody`), the second view `SSegmentPool` of the
  batch mesh (`DayTime::UpdateNeonObjects`), and the wrap updates in two steps (`CustomSkyBoxSceneNode::setTex`).
- Constant static pointers to managers in `MissionConditionDriveWell::evaluate` and `ScriptManager::update`, and the grouping of the long
  conditions in the latter.

`StateMachine::pushState<GSFailure>` is marked `noinline`: retail keeps it out of line although `ScriptManager::update` is its only caller.
Some named string constants carry a section attribute that puts them at their retail place in `.rodata`.

## Totals

All 222 units were compiled, linked and compared with retail again with the new verifier.
`record` verified 7,935/8,016 game functions, 787,046/915,850 code bytes (85.94%) and 256/67,204 data bytes, with no mismatches.
