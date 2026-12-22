# SpawnPoint::ClearAllSpawnInstances (nonmatching)

- Symbol: `_ZN10SpawnPoint22ClearAllSpawnInstancesEv` (static), retail 0x32e5b0,
  308 bytes, area world.
- Mode: miami_got_generic_v1.
  - GOT: `s_spawnPool`, `s_spawnMetatypes`, `s_metatypesCount`,
    `s_metatypesSpawnCst`, `_ZN10SpawnPoint13s_spawnedCopsE`, `gSpawnZones`,
    `gSpawnPoints`, `gChasedVehicle`.
  - PLT: `memset`.
- Best result: size 308/308, non_reloc_diff=1 (one instruction). 6 attempts (budget reached in round 13).
- Only remaining difference: the operand order of the final
  `gSpawnPoints.clear()` compare. Retail emits `cmp r3, r2` (start, finish);
  the compiled code emits `cmp r2, r3`. The `gSpawnZones.clear()` compare
  just before it already matches (`cmp r0, r4`).
- Also tried, with no change to that compare:
  - an `erase(begin(), end())` form, with either operand order;
  - writing the points loop bound as `end() - begin()`.
- Note: retail clears `s_spawnMetatypes` (a 1024-byte pointer table) with
  only `memset(..., 256)`. The source keeps that size.
- Round 13, with no change to the compare:
  - `clear()` written as `if (!empty())`, with `empty() { return start == finish; }`;
  - an explicit points loop with a local and a null check.
