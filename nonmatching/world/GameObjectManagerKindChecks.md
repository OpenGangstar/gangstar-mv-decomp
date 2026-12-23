# GameObjectManager kind checks (isVehicle / isCharacter / isProjectile)

- Symbols: `_ZN17GameObjectManager9isVehicleEPK11LevelObject` 0x29d774,
  `_ZN17GameObjectManager11isCharacterEPK11LevelObject` 0x29d840,
  `_ZN17GameObjectManager12isProjectileEPK11LevelObject` 0x29d874 (52 B each).
- Source: `GameObjectManagerKindChecks.cpp` (this directory; it also carries
  RemoveAndDestroy, which matches EXACT in unit
  `game-object-manager-remove-and-destroy`).
- Flags: usual Thumb flags plus `-fno-rtti -fno-data-sections`,
  `verification_mode: miami_got_generic_v1`.

## Result

`tryunit --measure`: all three report obj_size == retail_size, non_reloc_diff=0.
Full check is refused by the tool: `MISMATCH (ValueError): generic GOT: .rodata:
retail span overlaps a named symbol`.

Retail places the switch-conversion tables in one `.rodata` section at
0x5b90b4 (40 B): CSWTCH.3892 (5 B), CSWTCH.3895 (25 B) at +8, CSWTCH.3898
(3 B) at +36. All three functions use the same GOTOFF base, so the tables share
one anchor; this requires `-fno-data-sections` (with `-fdata-sections` each
table gets its own section and anchor, so the `#7`/`#18` offsets do not fold).
The retail span holds named local OBJECT symbols (`CSWTCH.*`), which
got-tools-v1 rejects for `local_rodata`.

## Attempts

1. `switch (s_type[...])`: forwprop narrows the switch to signed char (extra
   lsls/lsrs, 60 B).
2. `unsigned int` switch: no narrowing, but the range check and the index
   merge (48 B).
3. Enum with 5-bit precision: truncating conversion (ldrb plus mask).
4. Enum with a 0x7fffffff enumerator (unsigned, full precision): matching code;
   tables are in separate sections.
5. Plus `-fno-data-sections`: all non-reloc bytes match; blocked only by the
   named-symbol rule.

## Next hypothesis

The tool needs to accept `local_rodata` spans whose only named symbols are
compiler-local `CSWTCH.*` objects. The code is ready as is.

## 2026-12-23: resolved in tu-game-object-manager

All three functions are selected in `tu-game-object-manager` with this switch form, built with
`-fno-data-sections` for the whole TU. The vtable that needed `-fdata-sections` is accepted in
plain `.data.rel.ro` by got-tools v3.7.6 (item C). This checkpoint is kept for history.
