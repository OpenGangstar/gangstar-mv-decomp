# MenuManager::_drawMap (nonmatching)

Source: [MenuManagerDrawMap.cpp](MenuManagerDrawMap.cpp).

| Symbol | Address | Size | Best result |
| --- | --- | --- | --- |
| `_ZNK11MenuManager8_drawMapEv` | 0x357dd8 | 588 | 616 B (GCC); same calls, same float math, same block order |

Flags: the usual Thumb set, mode `miami_got_generic_v1`.

Unit context:
- Externals:
  - `Application::GetInstance` and `Application::GetScreenScaleFactors(float&, float&) const`
  - `Map::getInstance`, `Shop::unlocked`, `Item::unlocked`
  - `WantedLevelManager::getInstance`, `GameObjectManager::isVehicle`
  - `AnimObject::SetPosition(float, float, float)` and `AnimObject::Draw`
  - `TargetMarker::getInstance` and `TargetMarker::draw`
  - `__aeabi_fdiv`, `__aeabi_fmul`, `__aeabi_fsub`, `__aeabi_i2f`, `__aeabi_f2iz`
- GOT globals:
  - `LevelObject::s_type` 0x67412c
  - `Map::s_iPadOffSet` 0x6751dc
  - `CHudManager::s_hudManager` 0x67702c
- The full unit JSON is in ui-2's `build/ui-2-tools/drawmap_unit.json`; copy it before reuse.

Miami logic (all recovered):
- The map's scaled size is computed inline: `texture->width * (1/scale)` and
  `(1/scale) * texture->height`.
- Shop objects (type 21) and item objects (type 24 with itemType 5) are filtered.
- Objects that are vehicles with no driver (+16) are skipped.
- x is checked against left before y is computed.
- The marker x position is offset by `Map::s_iPadOffSet * scaleX`.
- Type 22 objects are positioned but not drawn.
- TargetMarker's x (+20) gets the same offset.

Remaining difference: register allocation inside the loop.
- Retail keeps the GOT base in r9 and reloads the `LevelObject::s_type` GOT slot on each
  use. The 0x5a4 offset is kept in [sp, #12]. The list head is kept in [sp, #8].
- GCC hoists the s_type GOT load to the stack and keeps the head in fp.
- The loop latch is therefore 3 instructions. bb-reorder duplicates it into each
  `continue` tail, which adds 28 bytes.

Forms tried:
1. if/else type filter with continue: the type load used ldrsb, where retail uses ldrb plus sign extension.
2. A switch on the type (this gives retail's ldrb plus sign extension), the Application
   pointer taken first, the texture loaded before the division, and Y read early.
3. A WCH-style while loop with explicit `link = link->next` and `__builtin_expect`
   range checks: 616 B, with the same latch duplication.
