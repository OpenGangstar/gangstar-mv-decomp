# tu-analog-stick: AnalogStick.cpp TU unit

Retail translation unit `AnalogStick.cpp` (STT_FILE #3053,
`../sources/Game/HUD/Elements/AnalogStick.cpp`). Source:
`src/game/hud/AnalogStick.cpp`. Mode `miami_tu_v1`; membership from `config/tu.tsv`.

## Selected

19 functions, 536 bytes:

- 10 functions (196 bytes) from four per-function units absorbed whole:
  analog-stick-draw2d (`draw2d`), analogstick-state (`switchMode`, `reset`),
  hud-element-draw-thunk (`HudElement::draw` and its `_ZThn4_` thunk) and
  input-analog-stick-update (`update`, D1/D0 and their `_ZThn4_` thunks).
- 7 retail-WEAK HudElement accessors trimmed from hud-element-flags: `hide`, `show`,
  `isVisible`, `isBlinking`, `setHand`, `isUsed`, `setUsed`. They are inline in
  HudElement's class here, and their definitions are removed from
  `src/game/hud/HudElement.cpp`. hud-element-flags keeps its five functions from other TUs.
- Newly selected thunks: `_ZThn8_NK10HudElement6isUsedEv` and
  `_ZThn4_NK11AnalogStick6draw2dEv`. They are emitted with their bodies.

The WEAK accessors are reached only through `_ZTV11AnalogStick`. The vtable is
declared in `comdat_referrers` with the linked digests from tryunit, so `kept_weak` is
not needed. `update` is the key function. The destructor stays inline: an out-of-line
`~AnalogStick` changes D0's size.

Flags: the TouchScreenAndroid.cpp TU set.

## Not selected

- `processTouch` and `processTouchRelease`, with their `_ZThn8_` thunks, and the C1/C2
  constructors: open. A processTouchRelease near match is in other workers' `nonmatching/input/`.
- (Selected since r19, 2026-12-24: the destructors of the three released events, emitted with
  `used`; their vtables are uncredited referrers.)
  The six stick-event destructors (D1/D0) and `Point2D<short>`'s D1/D0: retail-WEAK and
  reached only from the open functions. Selecting them needs forced emission and their
  own COMDAT vtables. `Point2D<short>` is a foreign COMDAT in tu-touch-screen-android.
- `_GLOBAL__I_` (glitch::ps::vHalf initializer): matched, see docs/BUILDING.md (got-tools v3.7.11).

## Verification status

`tryunit tu-analog-stick hud-element-flags` prints EXACT for all 24 symbols (19 + 5),
rc=0. check_repository passes.

Tests: `tests/test_got_generic.py`'s `thunk_unit()` fixture named the deleted
`HudElementDrawThunk.cpp`. It now names `src/game/hud/AnalogStick.cpp`, which only has to
exist.
