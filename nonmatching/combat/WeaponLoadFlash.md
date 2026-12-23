# Weapon::loadWeaponFlash (0x2c7420, 156 bytes) and loadGatlingFlash (0x2c736c, 180 bytes)

Status: nonmatching. Source is in WeaponLoadFlash.cpp. It builds only as part
of the combat-weapon-reload unit's header (Weapon.cpp strings).

Best result: right size, every relocation matches, with 10 and 13 non-relocation
bytes different.

- **Register swap:** retail keeps `file` in r5 and the `flash` reference in r6.
  GCC gives r5 to `flash` and r6 to `file`.
- **Compare order:** the `begin != end` guard before the empty animator-list walk
  is `cmp r2, r0` in retail and `cmp r0, r2` in ours. The loop compare matches.

What has been settled:

- The signed first-character test needs `*(const signed char*)file`. A plain
  char test or a `(signed char)` value cast emits `ldrb`. `strlen(file) == 0`
  also emits `ldrb`.
- The walk is an STLport-style `size()` with a signed (difference_type)
  counter tested with `> 0`. With that form GCC drops the counter, as retail
  does.

Forms tried for the list walk (6 attempts in all): an index loop, a while
loop, and an iterator with `operator==`/`!=`.

## Round 14 extra attempt (misc-2 compare-order recipe)

The walk now uses misc-2's form: an inline `empty()` guard, the walk written as
`animators.size();`, then `front()`. This fixes the compare order. With
`--measure`, the remaining differences are 12 bytes in loadGatlingFlash and 9 in
loadWeaponFlash, all from the r5/r6 swap of `file` and `flash`. No further
attempts are budgeted.

## 2026-12-23: matched in the Weapon.cpp TU (misc-2)

Both loaders are EXACT in the merged `src/game/combat/Weapon.cpp` (unit
tu-weapon). The missing piece was the empty-name test: retail loads the first
byte as a signed char (`movs r3, #0; ldrsb r3, [r1, r3]`), written as
`*reinterpret_cast<const signed char*>(file) == 0`. In loadWeaponFlash the
`parent` argument is used; loadGatlingFlash ignores it and uses the player's
weapon node, as drawMuzzleFlash does.
