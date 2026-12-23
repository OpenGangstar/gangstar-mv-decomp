# tu-gs-in-game-menu: GSInGameMenu.cpp

TU unit for `GSInGameMenu.cpp` (file symbol 1748), source `src/game/ui/GSInGameMenu.cpp`.

13 functions, 1,168 bytes:

- 12 functions (1,144 bytes) already verified on main: `ctor`, `dtor`, `update`, `draw2d`
  and `switchFadein` from five per-function units that were absorbed whole, plus the C1/C2,
  D0/D1/D2 structors (trimmed from game-menu-state-structors), `IsKindOf` (trimmed from
  gs-menu-is-kind-of) and `draw` (trimmed from ui-gs-menu-stubs).
- `skipFadeIn` (24 bytes): unintegrated pool work by the legacy-b worker.

Notes:

- `IsKindOf` is retail WEAK. It is defined in the class, so GCC emits it as a COMDAT with the
  vtable. `_ZTV12GSInGameMenu` (key function `ctor`) is an uncredited extra declared in
  `comdat_referrers`.
- The "Map" and "BlockingTutorial" strings are merged into the .rodata of Application.cpp
  and GS3DStuff.cpp. They are `merged_foreign` local_rodata rows (got-tools v3.7.6 item A),
  uncredited.
- The static members `s_skipFadeIn`/`s_switchFadeIn` and the mission objective globals are
  this TU's data. They are referenced as externals, not defined.
- `_GLOBAL__I_` (28 bytes, `vHalf`) is matched.
- Flags: the Vehicle.cpp TU set plus `-fno-short-enums` (`ctor`, `dtor` and `update` need it).

## Verification status

With got-tools v3.7.7, `tryunit tu-gs-in-game-menu game-menu-state-structors
gs-menu-is-kind-of ui-gs-menu-stubs` prints EXACT for all 58 symbols, rc=0, and
check_repository passes.
