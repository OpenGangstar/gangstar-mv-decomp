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
Best measured diff before form 5: 260 code bytes against 260, 38 normalized lines.

- The user copy constructor of `vector3d` keeps the `position.Z = 0` store, and a separate
  difference vector gives retail's order of the radius conversion.
- What is left: retail gives the best registers to the values used in the loop body, so its
  body is predicted more often than here, and it keeps `return true` out of line.
- `hasFlag` for the flag test (which helps SpawnPoint::hasCloseNeighbors) makes this one
  worse: 256 bytes, 40 lines.

## Attempt count: 6 (limit 6)

One form by worker world and three by r4-world (copy constructor, separate difference vector,
hasFlag) came before the two below.

- Form 5, now the saved source, adds `__builtin_expect(!(object->flags & 1), 0)`. The block
  layout is solved: 260 of 264 bytes, 131 bytes different, but only 20 different lines against
  70 for the earlier source with the same script. What is left: the constants 36 and 1 are
  loaded again in the loop while 0 gets sl, and the converted radius is in r9 instead of at
  sp+0.
- Form 6 declares the center vector before the getPosition call and assigns it afterwards. It
  gives the same bytes as the earlier saved form (264 bytes, 115 different).

Retail's layout and registers together need a probability of about 50 percent for the flag test.
The call heuristic gives 29 percent and the hint nearly 100. Untried idea: make the first block
after the flag test contain a live statement but no call, so that the call heuristic does not
apply.
