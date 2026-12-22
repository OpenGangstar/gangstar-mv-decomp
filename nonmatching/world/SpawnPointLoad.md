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
