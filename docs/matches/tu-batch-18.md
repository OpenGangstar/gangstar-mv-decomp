# TU rollout batch 18

The eighteenth batch after [batch 17](tu-batch-17.md). It adds 22 functions (5,056 bytes) to 13 existing
translation units. The scope, the headers and the verifier are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x36181c` | `Widgets::Mission::UpdateLocalization()` | MenuWidget.cpp | 876 |
| `0x2de2d4` | `CustomSkyBoxSceneNode::setSkyColor(glitch::video::SColor, glitch::video::SColor, glitch::video::SColor, glitch::video::SColor, glitch::video::SColor)` | CustomSkyBoxSceneNode.cpp | 592 |
| `0x3b15ac` | `RenderFX::TraceHierarchy(gameswf::character*, int, int)` | menufx.cpp | 468 |
| `0x30ef94` | `Character::reloadWeaponImmediately()` | Character.cpp | 392 |
| `0x2fca38` | `ScriptCommands::Dialog::update(int)` | ScriptCommands.cpp | 376 |
| `0x2c0b10` | `Wheel::Wheel(ASprite*, int)` | Wheel.cpp | 344 |
| `0x2c0c68` | `Wheel::Wheel(ASprite*, int)` | Wheel.cpp | 344 |
| `0x2d50b4` | `CCustomBatchGridSceneNode::~CCustomBatchGridSceneNode()` | CCustomBatchGridSceneNode.cpp | 312 |
| `0x316728` | `Character::teleportToNearestTriangle(unsigned short)` | Character.cpp | 274 |
| `0x2bfb98` | `VirtualButton::VirtualButton(ASprite*, int, EvVButton::ButtonType::Type, bool)` | VirtualButton.cpp | 208 |
| `0x2bfc68` | `VirtualButton::VirtualButton(ASprite*, int, EvVButton::ButtonType::Type, bool)` | VirtualButton.cpp | 208 |
| `0x2c5a88` | `Weapon::reload(WeaponInfos*)` | Weapon.cpp | 180 |
| `0x281734` | `StartBlock(unsigned int, char*)` | memory.cpp | 148 |
| `0x3269ac` | `NPC::NPC()` | NPC.cpp | 80 |
| `0x3269fc` | `NPC::NPC()` | NPC.cpp | 80 |
| `0x2914e0` | `CollisionBodyDef::CollisionBodyDef()` | GS3DStuff.cpp | 56 |
| `0x2c9e5c` | `WantedLevelManager::CleanInstance()` | WantedLevelManager.cpp | 36 |
| `0x2d520c` | `CCustomBatchGridSceneNode::~CCustomBatchGridSceneNode()` | CCustomBatchGridSceneNode.cpp | 18 |
| `0x2d51ec` | `virtual thunk to CCustomBatchGridSceneNode::~CCustomBatchGridSceneNode()` | CCustomBatchGridSceneNode.cpp | 16 |
| `0x2d51fc` | `virtual thunk to CCustomBatchGridSceneNode::~CCustomBatchGridSceneNode()` | CCustomBatchGridSceneNode.cpp | 16 |
| `0x2d5220` | `virtual thunk to CCustomBatchGridSceneNode::~CCustomBatchGridSceneNode()` | CCustomBatchGridSceneNode.cpp | 16 |
| `0x2d5230` | `virtual thunk to CCustomBatchGridSceneNode::~CCustomBatchGridSceneNode()` | CCustomBatchGridSceneNode.cpp | 16 |

Except for `WantedLevelManager::CleanInstance`, these functions are here because the project owner allowed one more
attempt on each function whose remaining difference had a specific diagnosis: `Character::reloadWeaponImmediately` first, then 18
more. Fifteen of the 18 matched. Their attempts also gave the deleting destructor and the four thunks of
`CCustomBatchGridSceneNode`. These three are not counted:

- `Player::addPhotoTarget`: the right size, one block in the wrong place.
- `CCustomBatchGridSceneNode::SToProcess::in`: the right size and block order, three registers differ.
- `StoryManager::addHitTarget`: the object code matches, but the proposed text changes two matched functions of the
  file, so it was not integrated.

`CCustomBatchGridSceneNode.cpp` now emits the class's vtable, VTT and construction vtables, because it holds the key
function. The linked vtable and VTT equal retail. They are data of the class and are not counted. The unit was given
`-finline-limit=200`; all its other functions stay identical.

## Compiler findings

- `const T&` parameters of a small `min` or `max` helper keep a temporary in memory, as retail does.
- A string literal in an initializer or a conditional gives another block order than a named array.
- A weak destructor needs the class's own tables as its referrer. Declaring the real virtual slots is enough when the
  key function is in the same file.

## Totals

The 13 changed units were compiled, linked and compared with retail again. The others have not changed since batch
17. `record` verified 7,645/8,016 game functions, 640,156/915,850 code bytes (69.90%) and 256/67,204 data bytes, with no
mismatches.
