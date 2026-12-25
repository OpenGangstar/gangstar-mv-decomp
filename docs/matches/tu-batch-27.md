# TU rollout batch 27

The twenty-seventh batch, after [batch 26](tu-batch-26.md). It adds 20 functions (8,760 bytes) to 8 existing translation
units. The scope, the headers and the tools are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x355724` | `MenuManager::update(StateMachine*)` | MenuManager.cpp | 1628 |
| `0x3b55d8` | `MenuFX::PopMenu()` | menufx.cpp | 936 |
| `0x3b521c` | `MenuFX::SetMenu(char const*, bool)` | menufx.cpp | 712 |
| `0x2a1ec8` | `LevelObject::Load(Structs::GameObjectBasic const&, glitch::collada::CColladaFactory*)` | LevelObject.cpp | 624 |
| `0x2b4258` | `SceneNodeManager::findOrCreatePool(char const*, int, glitch::collada::CColladaFactory*)` | SceneNodeManager.cpp | 576 |
| `0x3b4ddc` | `RenderFX::SearchIndex::Init(RenderFX&)` | menufx.cpp | 472 |
| `0x3b4af4` | `MenuFX::Update(int, bool)` | menufx.cpp | 432 |
| `0x3b11d8` | `RenderFX::DepthSearch(int)` | menufx.cpp | 422 |
| `0x3579d8` | `get_fontfile(char const*, bool, bool, char*, int)` | MenuManager.cpp | 368 |
| `0x3b22f0` | `RenderFX::ForceTexturesToVRAM(bool, gameswf::player_context*)` | menufx.cpp | 364 |
| `0x366aac` | `DataReloaderManager::checkFiles() const` | DataReloaderManager.cpp | 360 |
| `0x3b314c` | `RenderFX::SearchIndex::Find(char const*)` | menufx.cpp | 304 |
| `0x372c84` | `appResume` | Android_app.cpp | 248 |
| `0x3b13a8` | `RenderFX::CollectCharacters(gameswf::character*, char const*, int)` | menufx.cpp | 236 |
| `0x2b3450` | `SceneNodeManager::drop(int, glitch::scene::ISceneNode*)` | SceneNodeManager.cpp | 228 |
| `0x2b9e04` | `Cash::draw2d() const` | Cash.cpp | 208 |
| `0x3b39b0` | `RenderFX::InvokeASCallback(gameswf::character*, char const*, gameswf::as_value const*, int)` | menufx.cpp | 192 |
| `0x32fedc` | `AnimationManager::getCombatAnimList(Character&, Weapon const&) const` | AnimationManager.cpp | 164 |
| `0x3b3610` | `RenderFX::GotoFrame(gameswf::character*, char const*, bool)` | menufx.cpp | 160 |
| `0x3555b8` | `MenuManager::updateWidgetVisibility()` | MenuManager.cpp | 126 |

## How they were matched

These functions had been parked as near misses. Each was opened again: the cause of every difference was read from compiler dumps of the
saved source, and only then was a new form compiled, at most six in this visit. The history of each function is in its research note in
this folder. The functions that stay open have their new results in their notes under `nonmatching/`.

Findings that a match proved:

- A range test that GCC removes, or a call condition turned into a 0/1 value first, still leaves its branch estimate behind.
- `x & 8` and `(x & 8) == 8` give the same instructions and different estimates.
- Whether an accessor is expanded before or after branch prediction depends on its number of callers in the file. In `menufx.cpp` the
  weak pointer accessors are therefore written once per group of callers.
- A step before the end-of-path test removes the loop exit estimate (`RenderFX::SearchIndex::Find`).
- An inline accessor or an unused load shifts GCC's internal value numbers, which decide the operand order of a compare
  (`SceneNodeManager::findOrCreatePool`, `MenuManager::update`).

`tu-menufx` now uses `-fsigned-char`, because retail reads path characters with `ldrsb`. All its other functions stay exact. `SceneNodeManager::findOrCreatePool` keeps two compiler hints
from its earlier research: `__builtin_expect` in the copy helper of the vector growth code and `always_inline` on the `Pool` constructor.

## Totals

The 8 changed units were compiled, linked and compared with retail again. The others are unchanged since batch 26.
`record` verified 7,870/8,016 game functions, 740,126/915,850 code bytes (80.81%) and 256/67,204 data bytes, with no mismatches.
