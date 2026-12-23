# GSFailure::update (0x299a8c, 892 B): near match

- Source: `GSFailureUpdate.cpp`, the whole `GSFailure.cpp` translation unit with update added.
  Build it as `src/game/app/GSFailure.cpp` with the flags of unit `tu-gsfailure`.
- Size: 896/892. 13 of 373 instructions differ; the block layout, calls, constants and all other
  registers are the same.
- The only difference is the home of the local `weapons` (WeaponManager*):
  - retail spills it to `[sp, #8]`, saves r5-r7 through r8, r9 and sl, and has a 0x10 frame;
  - the object keeps it in fp, saves four high registers, and has a 0x14 frame.
- What made the block layout match: conditions such as "can pay the busted fine" are inline helpers
  that return bool. Jump threading then leaves both arms at 50/50 and GCC keeps them inline.
  `__builtin_expect` is too strong here.
- Forms tried:
  - a `needsRespawn` helper: 27 instructions differ;
  - an `isDeathCutsceneDue` helper: 13, the same difference;
  - both helpers: 27;
  - no `weapons` local: 29;
  - early returns for the timer test, the screen-press test, or both: identical bytes;
  - a bool local for the mission test: identical bytes;
  - `cost > 0 &&` outside the pay helper: size 892, but 20 instructions differ.

Next idea (not compiled, the function is past the attempt limit): declare the pointer as
`static WeaponManager* const s_weaponManager`. Other functions show that retail does so, and that GCC
then spills a loaded copy to the stack where the non-const declaration keeps it in a high register.
That is exactly the one difference left here.
