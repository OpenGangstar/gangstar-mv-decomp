# Menus::InGameMenu::Notify (nonmatching, placement of one block)

- Symbol: `_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti`, retail 0x3597f4, 252 bytes.
- Source: [MenusInGameMenuNotify.cpp](MenusInGameMenuNotify.cpp), a fragment for `src/game/ui/MenuState.cpp`.
- Attempts: 6 of 6 (two by legacy-b, whose source is not on this branch).
- Best: 252 bytes, `non_reloc_diff=41`. All instructions are the same. The four-byte block at retail +0xb0
  (`ldr r3, =gMissionSoundHack; b +0x64`) comes after the block that plays sound 1734 instead of before it.

The earlier note said that the comparison of `isInGameMenu()` with `GetDepth()` has no effect in retail. It has one: a
menu below the current depth goes straight to the store and the sound, without the two flag tests. The condition is
`inGame < depth || (gMissionSoundHack && !Application::s_isInIGMFirst)`.

Declarations the fragment needs:

- slot 17 of `PlayerBase` is `Vehicle* getVehicle()`, and the byte at `Vehicle` +36 indexes `LevelObject::s_type`
- `SoundManager::playEx(int, const vector3d<float>*, bool, float, int, bool, float, void (*)())` and a bool at +636
- `int MenuManager::isInGameMenu() const`

Forms by r5-menu:

| # | Form | non_reloc_diff |
| --- | --- | ---: |
| 3 | plain condition, calls inside the `if` | 123 |
| 4 | the comparison in `__builtin_expect(..., 0)` | 41 |
| 5 | `if (a) {store, sound} else if (b) {store, sound}` | 108 |
| 6 | both call results in locals before the test (this source) | 41 |

Adding this function and its declarations also moves one instruction in `ServiceMissions::GotFocus`
(`movs r6, #0` at +0x62). That has to be solved too before the function can be selected.
