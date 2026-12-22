# SpawnPoint::spawn() (nonmatching)

- Symbol: `_ZN10SpawnPoint5spawnEv`, retail 0x32dfe0, 468 bytes, area world.
- Mode: miami_got_generic_v1.
  - GOT: `_ZN17GameObjectManager5s_gomE`, `s_spawnMetatypes`,
    `s_metatypesCount`, `s_metatypesSpawnCst`,
    `_ZN10SpawnPoint13s_spawnedCopsE`.
  - PLT: `__aeabi_idivmod`.
- Best result: size 468/468, non_reloc_diff=329 (3 attempts).
- Control flow and calls match. The rest is register allocation and frame
  layout: retail uses an 76-byte frame and spills the GOT offset to sp+0
  and the Init arguments to sp+4/8/12; the compiled code uses 84 bytes.
- The wanted-level compare comes out as `cmp level, cops; bgt` instead of
  retail's `cmp cops, level; blt`, whichever way it is written.
- What helped: nesting the road-block test (`type == 16`, then
  `level == 5`) brought the size to 468.
- Semantics:
  - metatype = `s_spawnMetatypes[type][rand % s_metatypesCount[type]]`;
  - on an odd random value, with fewer cops spawned than the wanted level,
    a cop metatype replaces it;
  - vehicles get their scene node placed (node slots 39/41), `setSpeed`,
    animator slot 46 (true) and `spawnNPCInVehicle(v, -1)`, unless the
    spawn type is 17.
