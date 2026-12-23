# tu-gs-car-rental-menu: GSCarRentalMenu.cpp

TU unit for `GSCarRentalMenu.cpp` (file symbol 1570, Game/States), source
`src/game/ui/GSCarRentalMenu.cpp`.

All 9 selectable functions, 270 bytes:

- 8 functions (218 bytes) already verified on main: `ctor` from gs-car-rental-menu-ctor
  (absorbed whole), the C1/C2 and D0/D1/D2 structors (trimmed from
  game-menu-state-structors), and `update` and `draw` (trimmed from ui-gs-menu-stubs).
- `dtor` (52 bytes): unintegrated pool work by the legacy-b worker (gs-menu-state-dtors).

Notes:

- `ctor` is the key function, so `_ZTV15GSCarRentalMenu` is emitted here as an uncredited
  extra. The StateBase slots follow the retail vtable.
- The "InGameCarRental" menu name is merged into GS3DStuff.cpp's .rodata. It is a
  `merged_foreign` local_rodata row (got-tools v3.7.6 item A), uncredited.
- `_GLOBAL__I_` (28 bytes) is not selectable.
- Flags: the Vehicle.cpp TU set.

## Verification status

Waiting for got-tools v3.7.6: v3.7.5 rejects the `merged_foreign` key. With the unreleased
v3.7.6 tools in a scratch tree, `tryunit tu-gs-car-rental-menu game-menu-state-structors
ui-gs-menu-stubs` prints EXACT for all 53 symbols, rc=0, and the v3.7.6 TU rules report no
errors. Without `merged_foreign`, v3.7.5 verifies the 9 selections EXACT. The trimmed
units also verify EXACT with v3.7.5.
