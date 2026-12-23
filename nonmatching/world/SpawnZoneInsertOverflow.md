# vector<SpawnZone*, GameAllocator<SpawnZone*> >::_M_insert_overflow, local clone (nonmatching)

- Retail: 0x32e859, 86 bytes, LOCAL, SpawnPoint.cpp#13113. Called by SpawnZone::Add,
  GetAllSpawnZones and GetVisibleSpawnZones.
- Flags: those of tu-spawn-point plus `-finline-limit=72`. GCC then makes the local IPA
  clone itself, as retail does, and the three callers match and are selected.
- Best result: 86 of 86 bytes in size, 7 bytes differ. The instructions are the same, but
  `value` is in r7 and `position` in r6; retail has them the other way round.
- About 30 forms of the copy test, the fill loop and the free were tried. Without
  `__builtin_expect(bytes != 0, 1)` GCC moves the memmove block out of line (88 bytes, the
  shape of AnimatorTree.cpp's clones, which do match).
- Lead: a fill loop that compares iterators together with an `if (start)` test before the
  free gives retail's register assignment, but adds the test (90 bytes).
- Source: `src/game/world/SpawnPoint.cpp`, where the clone is an uncredited, unverified local extra of
  tu-spawn-point. The unit declares CustomAlloc for the open extra SpawnPoint::add.
