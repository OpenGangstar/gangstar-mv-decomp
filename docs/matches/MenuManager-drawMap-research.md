# MenuManager::_drawMap research

## Update 2026-12-25: matched (r31-w4)

All 588 bytes at 0x357dd8 match in `src/game/ui/MenuManager_Map.cpp`, unit `tu-menu-manager-map`, with unchanged unit flags. It took 15
attempts in total, one of them in this round.

Attempt 15 is attempt 14 (the wanted-level and item tests as two separate `continue`) with a different `isInWindow`. The window test is now
two inline bool helpers, one for each corner of the window: `isPastTopLeft(x, y) && isBeforeBottomRight(x, y)`. Each helper joins its two
comparisons into one bool, so GCC predicts 50% again at each join and the later tests lose less frequency. The three tests after the first one and
the icon block change from 105, 53, 26 and 13 to 105, 53, 53 and 26 (divided by ten). That is enough to correct the r6/r7 exchange and the three
stack slots of attempt 14. The conditions below, which were fitted to earlier attempts, were therefore too strict: the sum of the four
values is 237, not above 501.

`updateMarkers` uses the same `isInWindow` and stays exact with it. The split and the names of the two helpers are inferred.

The sections below are the older research. The patch of attempt 13 was removed with this match.

Source: `MenuManagerDrawMap-attempt13.patch`, against `src/game/ui/MenuManager_Map.cpp`.

| Symbol | Address | Size | Best result |
| --- | --- | --- | --- |
| `_ZNK11MenuManager8_drawMapEv` | 0x357dd8 | 588 | 588 B; 18 bytes differ; every instruction present, one register pair and three slots differ |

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

## Round 30 (r30-w6, 2026-12-25): attempts 10 to 14, parked

All on the classes that the matched `updateMarkers` added to the unit (`TrackedObjectList`, `getScaledSize`, `isInWindow`). The
old separate source was replaced by the patch of attempt 13.

| # | Form | Size | Differing | What is left |
| --- | --- | ---: | ---: | --- |
| 10 | unit classes, `if (isInWindow(x, y))` | 588 | 40 | the three exchanges; `cmp end, it` is now right |
| 11 | plain `&&` window test | 592 | 290 | as 10, and the icon block goes to the end |
| 12 | 10 with the vehicle test in a nested `if` | 588 | 66 | `this`/position right, the callee-saved registers and slots of others move |
| 13 | 10 with the type and vehicle filter in an inline `isShownOnMap` with early returns | 588 | 18 | r9/sl exchanged; slots 32, 36 and 40 rotated |
| 14 | 10 with the wanted-level and item tests as two separate `continue` | 588 | 29 | r6/r7 exchanged; the same three slots |

`cmp end, it` is solved: with the iterator class of the unit the end address has the lower SSA version. Everything else
follows from block frequencies. X is the frequency of the block that calls `GetPosition`, F, F2 and F3 those of the three following window
tests and M that of the icon block (all divided by ten; GCC's entry frequency is 90). The numbers of attempts 10 to 14 fit these conditions, which retail
has to meet together:

- `this` before the position address (r6/r7): F + F2 + F3 + M above about 2X - 905;
- `left` and the scaled width before the GOT base (sl/r9): X at least about 672 (703 in attempt 14 is enough, 586 is not);
- position Y group above the list end (sp+4/sp+8): 1.15X + 4.4F above 1090;
- iPad offset above the height and maxY (sp+32/36/40): F below 90 + M;
- the top and height group between maxX and minY: 4F + M below 90 + X, and F above 90.

Together: X near 700, and F, F2, F3 and M all between about 105 and 155. The window tests must therefore pass with
a high estimate each, while every form so far gives 50% per test. `__builtin_expect` on the whole condition changes only the last
block. Next: a source form that gives each window test about 90%, with the separate item tests of attempt 14. Attempts so far: 14.
