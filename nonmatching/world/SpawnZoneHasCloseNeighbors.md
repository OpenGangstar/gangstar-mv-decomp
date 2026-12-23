# SpawnZone::hasCloseNeighbors (nonmatching)

- Symbol: `_ZNK9SpawnZone17hasCloseNeighborsERK14SpawnPointInfo`, retail 0x32c670,
  264 bytes, area world.
- Mode: miami_got_generic_v1.
  - GOT: `_ZN17GameObjectManager5s_gomE`, `_ZN6Player8s_playerE`,
    `_ZN11LevelObject6s_typeE`.
  - PLT: `__aeabi_fcmpge`, `__aeabi_fsub`, `__aeabi_i2f`, `__aeabi_fmul`,
    `__aeabi_fadd`, `__aeabi_fcmpgt`.
- Best result: 260 vs 264 bytes, non_reloc_diff=113.
- Same open problem as SpawnPoint::hasCloseNeighbors (see that note): retail
  keeps the `position.Z = 0` store into the getPosition sret buffer, and
  GCC 4.4 here removes it as dead. As a result the registers differ: retail
  keeps 36 in r9, s_type in sl and 1 in fp; the compiled code rotates the
  loop.
- Semantics: radius² is 250000, or 1000000 when the player's vehicle (Player
  vtable slot 17) has speed (vehicle slot 35) >= 100. Compared against
  `dx*dx + dy*dy + 0` via `(float)radiusSq > lengthSq`.

## Update in the merged SpawnPoint.cpp unit

The source is now written against the class views of src/game/world/SpawnPoint.cpp.
Best measured diff: 260 code bytes against 260, 38 normalized lines.

- The user copy constructor of `vector3d` keeps the `position.Z = 0` store, and a separate
  difference vector gives retail's order of the radius conversion.
- What is left: retail gives the best registers to the values used in the loop body, so its
  body is predicted more often than here, and it keeps `return true` out of line.
- `hasFlag` for the flag test (which helps SpawnPoint::hasCloseNeighbors) makes this one
  worse: 256 bytes, 40 lines.
