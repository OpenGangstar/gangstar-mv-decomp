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

## Round 21 diagnosis (r21-d9), no proposal

The kept form was rebuilt unchanged in a copy of the unit (252 bytes, the same 41 differ). The block reordering simulator reproduces its layout. The four-byte
block has the frequency 122 and the block of sound 1734 has 532, so it comes later. The frequencies are inconsistent: the block with the two
calls has 420, but its successors keep values from before jump threading (2768 to 3898). With consistent values the simulator gives
retail's order for many combinations in which that block has 500 to 3655. The guard is therefore probably written in a way that is not
threaded, unlike `widget != ... || event != 1`. No source with a fitting probability was derived. Attempts: 6.

Free recheck 2026-12-25 (not counted): `nonmatching/ui/MenusInGameMenuNotify.cpp` in today's `tu-menu-state`: 252/252, 41 differing bytes.

## Round 29 (r29-w8): two attempts, 8 in total, parked

| # | Form | Result |
| --- | --- | --- |
| 7 | two separate guards: `if (widget != ...) return false; if (event != 1) return false;` | 252 bytes, the same 41 differ |
| 8 | first guard, then `switch (event) { case 1: ...; return true; } return false;` | 252 bytes, more differences (the `movs r0, #1` block moves too) |

Both forms remove the threading and give consistent frequencies, so stale frequencies are not the whole cause. The simulator
(`rollout/bbro-sim`) gives retail's order only when the block with the two calls has a frequency of about 510 to 690. Then its
trace starts one round earlier, and the block of sound 1734 is not raised as a successor of a finished trace. The measured values:

| Form | first guard | second guard | body frequency |
| --- | --- | --- | ---: |
| `\|\|` (saved form) | pointer 85% | nonequal 72% | 420, later blocks stale |
| 7 | pointer and early return 78.4% | nonequal, call and early return 80.1% | 430 |
| 8 | pointer and early return 78.4% | call and early return 61% | 843 |

Combinations of GCC's heuristics that fit are 78.4% with 71% or 72% (the second guard without the early-return prediction), and
85% with 61% or 62% (the first guard without it). The early-return prediction is made for every edge that goes straight to
the return block unless that block is next in the layout. No ordinary source form is known in which only one of the two guards gets it.
Next: look for a form in which one of the guards does not lead straight to the return block when the `profile` pass runs.
