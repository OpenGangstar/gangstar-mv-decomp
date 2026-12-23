# tu-health-bar: HealthBar.cpp

TU unit for `HealthBar.cpp` (file symbol 3325, Game/HUD/Elements), source
`src/game/hud/HealthBar.cpp`.

All 10 selectable functions, 408 bytes, already verified on main:

- `update`, from health-bar-update (absorbed whole);
- the C1/C2, D0/D1/D2 structors and the two destructor thunks, trimmed from
  gauge-subclass-structors;
- `draw2d`, trimmed from hud-gauge-bars, and its `_ZThn4_` thunk, trimmed from
  hud-gauge-thunks. hud-gauge-thunks also drops the `draw2d` extra definition.

Notes:

- `update` is the key function, so `_ZTV9HealthBar` is emitted here as an uncredited extra.
  The HudElement slots follow the retail vtable.
- `_GLOBAL__I_` (28 bytes, `vHalf`) is matched.
- Flags: the Vehicle.cpp TU set.

Verification: `tryunit tu-health-bar gauge-subclass-structors hud-gauge-bars
hud-gauge-thunks` prints EXACT for all 55 symbols, rc=0 (got-tools v3.7.5).
