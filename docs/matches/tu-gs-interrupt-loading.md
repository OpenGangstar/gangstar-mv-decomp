# tu-gs-interrupt-loading: GSInterruptLoading.cpp

TU unit for `GSInterruptLoading.cpp` (file symbol 1781, Game/States), source
`src/game/app/GSInterruptLoading.cpp`.

8 of 10 selectable functions, 838 bytes:

- 6 functions (170 bytes) already verified on main: `IsKindOf` (trimmed from
  game-state-iskindof) and the C1/C2, D0/D1/D2 structors (trimmed from
  game-state-structors, which also drops the stale `IsLoading` external).
- `ctor` (328 bytes) and `draw` (340 bytes): unintegrated pool work by the legacy-b worker
  (gs-interrupt-loading-ctor, gs-interrupt-loading-draw).

Open: `dtor` (68 bytes) and `update` (152 bytes). `_GLOBAL__I_` (28 bytes, `vHalf`)
is matched.

Notes:

- `IsKindOf` is retail WEAK. It is defined in the class and emitted as a COMDAT with the
  vtable. `ctor` is the key function, so `_ZTV18GSInterruptLoading` is emitted here as an
  uncredited extra declared in `comdat_referrers`. The open `dtor`/`update` slots resolve to
  their retail addresses.
- The strings and draw's jump table are this TU's own .rodata.
- Flags: the Vehicle.cpp TU set.

Verification: `tryunit tu-gs-interrupt-loading game-state-iskindof game-state-structors`
prints EXACT for all 46 symbols, rc=0 (got-tools v3.7.5).
