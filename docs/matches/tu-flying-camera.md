# tu-flying-camera: FlyingCamera.cpp

TU unit for `FlyingCamera.cpp` (file symbol 14572), source
`src/game/camera/FlyingCamera.cpp`.

12 functions, 1,650 bytes:

- 6 functions (1,414 bytes) already verified on main: `init`, `goToSide`, `update` and
  `updateAngles` from four per-function units that were absorbed whole
  (flying-camera-init, flying-camera-go-to-side, flying-camera-update,
  flying-camera-update-angles), plus `enter` and `getFacing`, trimmed from camera-enters and
  camera-facing.
- 6 functions (236 bytes) of unintegrated pool work by the misc-2 worker: the C1/C2
  constructors, the D1/D2 destructors, `updatePosition` and `debug`.

Notes:

- `debug` is retail WEAK. It is defined in the class, so GCC emits it as a COMDAT with the
  vtable. `_ZTV12FlyingCamera` (key function `init`) is an uncredited extra declared in
  `comdat_referrers`.
- Camera has no virtual destructor. Its vtable (no RTTI) starts with `isOnWater`, and slots 3,
  4 and 10 (`init`, `update`, `debug`) are pure.
- `_GLOBAL__I_` (68 bytes, header statics) is matched; the TU needs `-fno-data-sections` for it.
- Flags: the Vehicle.cpp TU set (but `-fno-data-sections`, `-fno-rtti`, `-fno-strict-aliasing`).

Verification: `tryunit tu-flying-camera camera-enters camera-facing` prints EXACT for all 14
symbols, rc=0 (got-tools v3.7.5).
