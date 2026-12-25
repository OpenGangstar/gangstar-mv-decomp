# Menus::InGameMenu::Notify research

## Update 2026-12-25: matched (attempt 15)

All 252 bytes match in `tu-menu-state`, linked at 0x3597f4. Attempts: 4 in round 31, 15 in total.

| # | Form | Differing | Body frequency | Block with `pop` |
| --- | --- | --- | ---: | ---: |
| 12 | separate guards, an object with an empty destructor after the first one | the same block | 430 | not read |
| 13 | separate guards, nested `if`s for the player, the vehicle and the type | the same block | 430 | 430 |
| 14 | form 13, second guard through inline `bool isCloseEvent(event)` with two returns | the `gMissionSoundHack` test and the sound block | 606 | 843 |
| 15 | form 14 with the helper returning an enum (`ACTION_CLOSE` or `ACTION_NONE`), compared at the call | none | 606 | 430 |

In form 15 the body keeps 606 from the helper, so its trace starts in round 3 as in retail, while the blocks after it keep the lower values (430 and
less) from the plain guard. The simulator predicted this combination before the compile: with the body at 606, every lower value from 200 to 700 gives
retail's order. The enum, its names and the helper are inferred. They leave no code; only the block order supports them.

The earlier notes follow. The source file they name was removed because the unit holds the body now.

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

## Round 30 (r30-w6, 2026-12-25): attempts 9 to 11, parked

| # | Form | Differing | Body frequency | Later blocks (block with `pop`) |
| --- | --- | ---: | ---: | ---: |
| 9 | `const bool closed = widget == ... && event == 1; if (!closed) return false;` | 41 | 420 | 3898 |
| 10 | inline `isClosed(widget, expected, event)`: `if (widget != expected) return false; return event == 1;` | 139 | 3898 | 3898 |
| 11 | first guard separate, inline `isCloseEvent(event)` with `return true` and `return false` | 48 | 606 | 843 |

With today's unit the moved instruction in `ServiceMissions::GotFocus` is gone: all other selected functions stay equal.

The simulator was run on attempt 11 (its layout is reproduced exactly) with a grid of frequencies. Retail's order needs both: the body
with the two calls at 500 to 690, and the block with `pop` at no more than about 700. Attempt 11 meets the first condition and misses the second,
because the joined test still gets the early return estimate (2163 x 39% = 843). With the call estimate alone (29%) it would be 627, and with a plain
event test at 28% 606, which both fit. So the first guard must get the early return estimate (21.6%) and the second must not. An edge escapes the
estimate when it goes to a `return false` block that a second condition shares, as in `a || b`. Retail shows no second condition. The saved
source stays the best form. Attempts so far: 11.
