# TU rollout batch 17

The seventeenth batch after [batch 16](tu-batch-16.md). It adds 23 functions (5,430 bytes) to 15 existing
translation units. The scope, the headers and the verifier are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x287b94` | `Application::PostPostInit(glitch::IDevice*)` | Application.cpp | 952 |
| `0x2c9b10` | `Predicate::evaluate(int*&, LevelObject const*, bool)` | Predicate.cpp | 844 |
| `0x306474` | `Data::StoryWaitCheckpointVehicle::read(IStreamBase*)` | ScriptCommands.cpp | 484 |
| `0x2bb218` | `Map::setMap(Map::eMapType)` | Map.cpp | 400 |
| `0x2a6878` | `DestructionListener::SayGoodbye(b2Shape*)` | PhysicAttributes.cpp | 332 |
| `0x2de8f0` | `CustomSkyBoxSceneNode::setCityColor(glitch::video::SColor)` | CustomSkyBoxSceneNode.cpp | 328 |
| `0x32aa04` | `Player::initDriving(bool)` | Player.cpp | 320 |
| `0x34ba1c` | `Vehicle::changeEnvMapTex(bool)` | Vehicle.cpp | 320 |
| `0x29e29c` | `GameObjectManager::GetMetatypeFromName(char const*)` | GameObjectManager.cpp | 268 |
| `0x2c5b4c` | `Weapon::getTargetPointedByWeapon(Character*)` | Weapon.cpp | 238 |
| `0x2e7da8` | `Script::update(int)` | Script.cpp | 208 |
| `0x3482f0` | `Vehicle::SetPosition(glitch::core::vector3d<float> const&)` | Vehicle.cpp | 160 |
| `0x3b2648` | `RenderFX::SearchIndex::Clear()` | menufx.cpp | 118 |
| `0x2c7b78` | `WeaponManager::isWeaponUsableFromVehicle(Character&, Weapon*)` | WeaponManager.cpp | 112 |
| `0x2c7c0c` | `WeaponManager::nextWeapon(Character&, WeaponInfos&, int)` | WeaponManager.cpp | 94 |
| `0x2ce468` | `StoryManager::addEscapeTarget(LevelObject*, int)` | StoryManager.cpp | 42 |
| `0x2ce494` | `StoryManager::addProtectTarget(LevelObject*, int)` | StoryManager.cpp | 42 |
| `0x2b8450` | `EvLeftRightStickReleased::~EvLeftRightStickReleased()` | AnalogStick.cpp | 32 |
| `0x2b8470` | `EvUpDownStickReleased::~EvUpDownStickReleased()` | AnalogStick.cpp | 32 |
| `0x2b8490` | `EvStickReleased::~EvStickReleased()` | AnalogStick.cpp | 32 |
| `0x2b8388` | `EvStickReleased::~EvStickReleased()` | AnalogStick.cpp | 24 |
| `0x2b83b8` | `EvLeftRightStickReleased::~EvLeftRightStickReleased()` | AnalogStick.cpp | 24 |
| `0x2b83e8` | `EvUpDownStickReleased::~EvUpDownStickReleased()` | AnalogStick.cpp | 24 |

Ten of these had used the usual limit of six attempts. The project owner allowed one more attempt on each of
eleven functions, for which a diagnosis named a specific cause. The eleventh, `Character::reloadWeaponImmediately`,
did not match (376 of 392 bytes) and is not counted.

`StoryManager::addEscapeTarget` and `addProtectTarget` call a growth clone at `0x2ce408` that is not matched. The
unit holds an empty, declared and uncounted stand-in for it (`local_extras`).

`GameObjectManager::GetMetatypeFromName` depends on the number of declarations before it in its file.

## Compiler findings

- A callee that returns a value instead of `void` frees one dependent of the `r0` copy, which flips tied
  argument setup before a call (`Vehicle::SetPosition`, `Application::PostPostInit`).
- Calls joined with `&&` or `||` go through a temporary and leave stale block frequencies; nested `if`s do not
  (`Script::update`, `WeaponManager::isWeaponUsableFromVehicle`).
- GCC orders PHIs by declaration UID, so a standalone near match can differ only because it is not in its real file
  (`GameObjectManager::GetMetatypeFromName`).
- `inline __attribute__((noinline))` keeps both the call and the weak copy of a header function that retail
  calls out of line (`RenderFX::SearchIndex::Clear`).

## Totals

The 15 changed units were compiled, linked and compared with retail again. The others have not changed since batch
16. `record` verified 7,623/8,016 game functions, 635,100/915,850 code bytes (69.35%) and 256/67,204 data bytes, with no
mismatches.
