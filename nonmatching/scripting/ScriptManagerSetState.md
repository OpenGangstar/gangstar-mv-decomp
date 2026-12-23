# ScriptManager::setState (0x307c60, 676 B): nonmatching

Source: `ScriptManagerSetState.cpp`, an excerpt for `src/game/scripting/ScriptManager.cpp`
(unit `tu-script-manager` flags). The object is 676 B, as in retail, and every block has the
retail instructions. Two differences remain:

- Block order. Retail places case 4/1, case 0, case 3/6. GCC places case 4/1, case 3/6, case 0,
  so the shared `getInstance()->showTutorial()` tail stays in case 3/6 instead of case 0.
- In case 4/1, r9 and r10 are swapped: retail keeps the HUD pointer in r9 and the
  `Player::s_player` GOT offset in r10.

Nine forms were measured, all 676 B with the same order: five case orders in the source, an
`if` around the whole body, no `default`, explicit empty cases 2 and 5, and reading the HUD
pointer without a local in case 0. The case order in the source has no effect.
The two differences probably share one cause, the estimated block frequencies.
