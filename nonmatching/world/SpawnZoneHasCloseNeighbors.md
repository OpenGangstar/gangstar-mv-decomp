# SpawnZone::hasCloseNeighbors (nonmatching)

- Symbol: `_ZNK9SpawnZone17hasCloseNeighborsERK14SpawnPointInfo`, retail 0x32c670,
  264 bytes, area world.
- Mode: miami_got_generic_v1.
  - GOT: `_ZN17GameObjectManager5s_gomE`, `_ZN6Player8s_playerE`,
    `_ZN11LevelObject6s_typeE`.
  - PLT: `__aeabi_fcmpge`, `__aeabi_fsub`, `__aeabi_i2f`, `__aeabi_fmul`,
    `__aeabi_fadd`, `__aeabi_fcmpgt`.
- Best result: 264 of 264 bytes, 4 bytes different (form 7, the saved source).
- Semantics: radius² is 250000, or 1000000 when the player's vehicle (Player
  vtable slot 17) has speed (vehicle slot 35) >= 100. Compared against
  `dx*dx + dy*dy + 0` via `(float)radiusSq > lengthSq`.

## Earlier forms in the merged SpawnPoint.cpp unit

The source is now written against the class views of src/game/world/SpawnPoint.cpp.
Best measured difference before form 5: 260 code bytes against 260, 38 normalized lines.

- The user copy constructor of `vector3d` keeps the `position.Z = 0` store, and a separate
  difference vector gives retail's order of the radius conversion.
- What is left: retail gives the best registers to the values used in the loop body, so its
  body is predicted more often than here, and it keeps `return true` out of line.
- `hasFlag` for the flag test (which helps SpawnPoint::hasCloseNeighbors) makes this one
  worse: 256 bytes, 40 lines.

## Attempt count: 7 (limit 6, plus one form allowed by the user)

One form by worker world and three by r4-world (copy constructor, separate difference vector,
hasFlag) came before the three below.

- Form 5 adds `__builtin_expect(!(object->flags & 1), 0)`. The block
  layout is solved: 260 of 264 bytes, 131 bytes different, but only 20 different lines against
  70 for the earlier source with the same script. What is left: the constants 36 and 1 are
  loaded again in the loop while 0 gets sl, and the converted radius is in r9 instead of at
  sp+0.
- Form 6 declares the center vector before the getPosition call and assigns it afterwards. It
  gives the same bytes as the earlier saved form (264 bytes, 115 different).
- Form 7, now the saved source, uses the plain test `!(object->flags & 1)` and takes the object
  for the position call through `checkedObject`, an inline helper with a null test. The test
  leaves no instruction, but it stops the call heuristic from lowering the flag test to
  29 percent. Size, block layout and all registers now agree with retail.

What is left is the order in which two constants are loaded before the loop. Retail loads 36
(r9), then `s_type` (sl), then 1 (fp). The compiled code loads 1, then `s_type`, then 36, each
into the same register as retail. The differing bytes are at +0x4e, +0x50, +0x58 and +0x5a. The
cause is not known.

SpawnPoint::hasCloseNeighbors, which had the same problem, matches with the flag test written
twice. That form has not been tried here.

## Round 21 diagnosis

The cause of the load order is known. Reload gives its spill registers r2 and r3 out in turn, in the order of the
instructions before block reordering. Retail needs the order 1000000, 250000, 36, 1. Ours is 1000000, 36, 1,
250000, because the two PHI edges that set `radiusSQ` to 250000 share one new block at the end of the
function. The source must give 250000 its own block between the 1000000 block and the loop. No form was found
that does this: if/else and `?:` give the same PHI.

Free recheck 2026-12-25 (not counted): `SpawnZoneHasCloseNeighbors.cpp` in today's `SpawnPoint.cpp`: 264/264, 4 differing bytes.
