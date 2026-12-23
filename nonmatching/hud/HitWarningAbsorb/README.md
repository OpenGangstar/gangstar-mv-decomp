# HitWarning.cpp TU with the constructors and destructors absorbed

This is the intended final form of `tu-hit-warning` (retail TU
`HitWarning.cpp#3351`). It covers all 10 game functions at 0x2ba468 to
0x2ba7a8 (1,104 bytes):

- `update` and `draw2d`, plus the `draw2d` thunk.
- `C1`/`C2`, `D0`/`D1`/`D2`, plus both destructor thunks.

The destructor is the key function, so the file also emits
`_ZTV10HitWarning` (no typeinfo slot, as in retail).

## Status

All 10 functions measure `non_reloc_diff=0` with matching sizes (tryunit
`--measure`, `-fno-rtti -fdata-sections -fno-strict-aliasing`). Full
verification is refused by a tool guard, so this form earns no credit and
is not integrated. Committed `tu-hit-warning` (src/game/hud/HitWarning.cpp)
keeps `update`, `draw2d` and the thunk. The bespoke units
`hit-warning-constructors` (miami_hit_warning_ctors_v1) and
`hit-warning-destructors` (miami_hit_warning_dtors_v1) keep the rest.

Guard error from `python ../../tools/tryunit.py . tu-hit-warning`:

    MISMATCH (ValueError): HitWarning constructors require their complete dedicated verification profile

The guard is in tools/build.py (`owns_hit_warning_ctors` /
`owns_hit_warning_dtors`). It rejects these symbols outside their dedicated
modes.

## Steps once tools allow profile retirement

1. Copy `HitWarning.cpp` over src/game/hud/HitWarning.cpp.
2. Replace the `tu-hit-warning` unit in config/android-arm.json with
   `tu-hit-warning.json`.
3. Run tryunit on `tu-hit-warning`. The run fails once and prints the
   real `_ZTV10HitWarning` digests. The `comdat_referrers` entry for
   `_ZTV10HitWarning` holds zero placeholders, so pin those printed
   digests.
4. Delete units `hit-warning-constructors` and `hit-warning-destructors`:
   - their config entries, objdiff entries, config/tu-legacy-units.txt
     lines (if any) and sources (src/game/hud/HitWarningConstructors.cpp,
     HitWarningDestructors.cpp);
   - tests that cover only them.
5. Rerun tryunit (expect 10 EXACT, rc=0) and
   `TU_BASE_REF=origin/main python -m tools.check_repository`.
