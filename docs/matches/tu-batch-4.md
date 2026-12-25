# TU rollout batch 4

The fourth batch of the translation-unit rollout, after
[batch 3](tu-batch-3.md). Eight large retail translation units have one
`miami_tu_v1` unit and one source file each. They hold 692 functions, 104 of
them newly verified, and retire 218 legacy units. The repository goes from 503
units to 293.

Most newly verified functions had been matched earlier and are integrated here
for the first time. Eight more MenuState.cpp functions match only before
linking; `docs/matches/MenuState-ServiceConstructors-research.md` gives the reasons, and they earn no
credit.

CCustomSceneManager.cpp needs the got-tools v3.7.10 rules for virtual thunks
without their own anchor and for shared code groups of foreign COMDATs.

## Translation units

A legacy unit that served several translation units is counted once for each of
them, so the last column adds up to more than 218.

| TU | Unit | Functions | Newly verified | Legacy units retired |
|---|---|---|---|---|
| Application.cpp | `tu-application` | 97 | 41 | 29 |
| CCustomSceneManager.cpp | `tu-ccustom-scene-manager` | 25 | 1 | 9 |
| CGameFactory.cpp | `tu-cgame-factory` | 20 | 1 | 14 |
| Character.cpp | `tu-character` | 215 | 30 | 63 |
| GSSplash.cpp | `tu-gs-splash` | 11 | 5 | 2 |
| Item.cpp | `tu-item` | 34 | 22 | 8 |
| MenuState.cpp | `tu-menu-state` | 221 | 3 | 79 |
| SoundManager.cpp | `tu-sound-manager` | 69 | 1 | 18 |

## Evidence format

`config/android-arm-evidence.json` now stores fields that are equal in every
record of a unit once, under `unit_fields`. The recorded values are unchanged.
Read the file with `tools/evidence.py`.

## Totals

`record` verified 5,900/8,045 game functions, 395,106/918,742 code bytes and
256/67,236 data bytes, with no mismatches. That is 104 functions and 14,558
code bytes more than batch 3.
