# tu-touch-screen-android: TouchScreenAndroid.cpp

TU unit for `TouchScreenAndroid.cpp` (file symbol 16055), source
`src/game/input/TouchScreenAndroid.cpp`.

16 functions, 806 bytes, all already verified on main:

- the four touch callbacks, from touchscreen-android-touch-events (absorbed whole);
- the C1/C2 constructors and the D0/D1/D2 destructors, trimmed from touch-screen-structors;
- the four bound getters, `getTouchIDInRegion` and `isRegionPressed`, trimmed from
  touchscreen-platform-forwarders;
- `isAcceptingInteractionEvents`, trimmed from android-platform-stubs.

Notes:

- The bound getters are retail WEAK. They are defined in the class, so GCC emits them as
  COMDATs with the vtable. `_ZTV18TouchScreenAndroid` (key function: the destructor) is an
  uncredited extra declared in `comdat_referrers`.
- The touch callbacks construct a `Point2D<short>`, whose vtable and D0/D1 destructors are
  WEAK COMDATs attributed to AnalogStick.cpp in retail. They are `foreign_comdats` extras
  (got-tools v3.7.6 item B), compared with retail and uncredited.
- `_GLOBAL__I_` (28 bytes, `vHalf`) is matched.
- Flags: the Vehicle.cpp TU set.

## Verification status

With got-tools v3.7.7, `tryunit tu-touch-screen-android touch-screen-structors
touchscreen-platform-forwarders android-platform-stubs` prints EXACT for all 56 symbols,
rc=0, and check_repository passes.
