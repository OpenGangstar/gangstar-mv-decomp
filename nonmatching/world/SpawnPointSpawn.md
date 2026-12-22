# SpawnPoint::spawn (nonmatching)

- Symbol: `_ZN10SpawnPoint5spawnEi` (static), retail 0x32d77c, 260 bytes,
  area world.
- Mode: miami_got_generic_v1 (GOT `_ZN6Player8s_playerE`,
  `_ZN17GameObjectManager5s_gomE`, `_ZN11LevelObject6s_typeE`).
- Best result: 244 vs 260 bytes. The instruction sequence matches retail
  call for call and block for block; only register allocation differs.
  - Retail keeps the metatype in r8, `&player->state` (p+4) in r9, the two
    collision shorts in fp/r9, and the s_type table in r8, and saves
    r8-fp. The compiled code saves only r8-sl, with a different assignment.
- Semantics:
  - Player at +4 is a secondary base (the player state interface).
  - Its virtual slots 21/22/23/24 are collision group, collision mask,
    position and rotation (a 16-byte quaternion copied out).
  - The object is type-registered, then rotated and positioned, and its
    physics is initialised from its own position. The name buffer at +28
    is then freed.
- Also tried: a `PlayerState&` local (still null-checked by GCC 4.4, and worse).
