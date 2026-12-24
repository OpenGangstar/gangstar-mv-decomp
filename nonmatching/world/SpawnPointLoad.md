# SpawnPoint::Load (near match)

- Symbol: `_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE`, retail 0x32e370,
  480 bytes. WCH counterpart: `SpawnPoint::Load` in
  `games/gangstar-wch/src/game/world/SpawnPoint.cpp`.
- Attempts: 6 of 6 (budget used up).
- Best result (attempts 3–5, this source): 480/480 bytes, non_reloc_diff=0.
  The instructions are byte-identical. The only difference is which GOT
  symbol each of the five switch-case blocks loads.
  - Retail block order: roadBlock(16), car(3), boat(5), parkedCar(6, 17),
    prisoner(25).
  - Draft block order: prisoner, car, boat, parkedCar, roadBlock. The draft
    always swaps the first and last blocks.
  - Changing the case order in the source, or initialising to the default
    before the switch, does not affect the order.
  - Attempt 6 split `case 17` into its own block. That gave the order
    roadBlock, car, boat, prisoner, but parkedCar moved elsewhere
    (non_reloc_diff=97).
  - So block order depends on how the case labels group. Next: try a
    distinct label structure, e.g. `case 17` falling through into
    `case 6`, or a goto into a shared block, or -fno-crossjumping on the
    split variant.
- Miami differences from WCH:
  - Global unmangled `s_metatypesCount[256]`, `s_spawnMetatypes[256]` and
    `s_metatypesSpawnCst[256]` arrays; no lazy allocation.
  - No materialId > 59999 clamp.
  - Adds `type` at +40.
  - Per-group array allocated with CustomAlloc(count, SpawnPoint.cpp, 349, 2).
  - Requires a user-defined vector3d and quaternion operator= (fieldwise
    copy).

## Attempt 8 (round 21, worker r21-x2; one extra compile allowed by the user)

Attempts so far: 8 (six compiled forms, one compiler snippet that repeated the switch shape, and this form).
`SpawnPointLoad.patch` is the form compiled, on the class views of `src/game/world/SpawnPoint.cpp`.
It starts `constants` at the civilian record and has an empty `case 8: break;`.

Result: object match. All 480 bytes agree with retail outside the relocation fields, the GOT slots that
retail's literals name are the ones the source uses, and all 23 jump-table entries lead to retail's offsets.
The other selections of the unit stayed the same in that object.

It is not selected, so it has no credit. The unit is built with `-fno-data-sections`, so the 92-byte table
(0x5be0b8) shares `.rodata` with the vehicle transition tables (0x5be150). In retail the 60-byte table of
`SpawnZone::Load` (0x5be114) lies between them. The section can be placed only when that function is in the unit too.

The patch renames four fields of `SpawnPoint` for the approved text: `physicsType` to `materialId`,
`physicsFlags` to `triangleId`, `kind` to `type` and `metatype` to `spawnGroup`.
