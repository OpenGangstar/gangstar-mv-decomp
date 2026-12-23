# tu-radio: Radio.cpp

TU unit for `Radio.cpp` (file symbol 3540, Game/HUD/Elements), source
`src/game/audio/Radio.cpp`.

All 11 selectable functions, 576 bytes, already verified on main. They come from
radio-lifetime and radio-members, which were absorbed whole. `_GLOBAL__I_` (28 bytes, `vHalf`) is
matched.

Notes:

- `~Radio` is inline, so retail keeps WEAK D1/D0 copies and their ARM-mode `_ZThn4_` thunks,
  and no D2. `show` is the key function, so `_ZTV5Radio` is emitted here as an uncredited
  extra declared in `comdat_referrers`. The base classes and slot names follow the retail
  vtable: primary update group, draw group at +4, touch group at +8.
- The source path string used by the constructor is a plain literal, as in WCH. It lands in
  the pooled `.rodata.str1.4`, at its retail address in CarBar.cpp's .rodata.
- Flags: the Vehicle.cpp TU set plus `-finline-limit=72`. radio-lifetime used
  `-finline-limit=60`; 72 matches all 11 functions.

Verification: `tryunit tu-radio` prints EXACT for all 11 symbols, rc=0 (got-tools v3.7.5).
