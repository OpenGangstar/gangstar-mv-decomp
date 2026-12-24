# MenuManager::_drawMap (nonmatching)

Source: [MenuManagerDrawMap.cpp](MenuManagerDrawMap.cpp).

| Symbol | Address | Size | Best result |
| --- | --- | --- | --- |
| `_ZNK11MenuManager8_drawMapEv` | 0x357dd8 | 588 | 588 B; `non_reloc_diff` 42; every instruction present, registers and one compare differ |

Written for the unit `tu-menu-manager-map` (`src/game/ui/MenuManager_Map.cpp`,
standard Thumb flags).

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
- The marker x position is offset by `Map::s_iPadOffSet / scaleX` (the helper at
  0x27f0b4 is `__aeabi_fdiv`; forms 1 to 3 multiplied by mistake).
- Type 22 objects are positioned but not drawn.
- TargetMarker's x (+20) gets the same offset.

Remaining difference (form 5 and form 6, identical bytes):
- The loop test is `cmp end, it` in retail and `cmp it, end` here.
- Three pairs are exchanged: r6/r7 (`this` and the address of the position), r9/sl
  (GOT base and a scratch value) and the spill slots sp+4/sp+8 (list end and position Y).

Attempts (6 of 6):
1. if/else type filter with continue: the type load used ldrsb, where retail uses ldrb plus sign extension.
2. A switch on the type (this gives retail's ldrb plus sign extension), the Application
   pointer taken first, the texture loaded before the division, and Y read early.
3. A WCH-style while loop with explicit `link = link->next` and `__builtin_expect`
   range checks: 616 B, with the loop latch duplicated into each `continue`.
4. A `for` loop over a list iterator whose `operator!=` is `!(a == b)`. GCC then keeps the
   loop header in place, reloads the `s_type` slot on each use and gives the retail
   size. One `__builtin_expect` covers the whole range check. 588 B, `non_reloc_diff` 66.
5. STLport iterator traits (user copy constructor, comparison by value) and a named
   position Y. 588 B, `non_reloc_diff` 42.
6. The list taken through a named MiniMap pointer instead of a list reference: same
   bytes as form 5.

Next hypothesis: the end address needs a higher pseudo number than position Y and must come
first in the compare, as if it were computed by PRE or by the loop test itself.

## Diagnosis, round 21 (2026-12-24, r21-d8): cause narrowed

In all tree passes the loop test is `it$node_17 != D.2608_125`. GCC puts the operand with the lower SSA version first. The iterator has the low version because
its name is created when the iterator variable goes into SSA form, and the end address gets its name later, when `end()` is inlined.
Retail's `cmp end, it` needs the end address to be a variable of the function itself (a named local or a cached `end`), or the
iterator to be renamed by PRE. A named `const` end iterator in front of the loop is untested as far as the note shows. The three register and slot exchanges
probably follow from the number of the end address, but that was not derived, so there is no proposal.

Free recheck 2026-12-25 (not counted): MenuManagerDrawMap.cpp in today's tu-menu-manager-map: 588/588, 42 differing bytes.

## Round 29 (r29-w5): attempts 7 to 9, parked

All three give the same bytes as the saved form (588 bytes, 42 different), with `cmp it, end` in both loop tests:

| Attempt | Form |
| --- | --- |
| 7 | `const iterator end = minimap->trackedObjects.end();` named before the loop |
| 8 | `operator!=` as `!(*this == other)`, still with the argument by value |
| 9 | a plain iterator class without a user copy constructor, `operator!=` taking a const reference (the class that matched in `Character::bindAnimation`) |

What the dumps show: early inlining gives the end address a new, high SSA version (117 to 125). The iterator's PHI is made later, by the early scalar
replacement, and takes the version that forwprop released last. That is 17 in every form, the result of the first call of the loop test. So
neither the iterator class nor a named end iterator changes the order. The end address must be a plain pointer computed in the function itself (a
version from the first SSA pass), or the last released version must be one of the inlined ones. Neither was tried. Attempts so far: 9.
