# GameObjectManager.cpp translation unit

`src/game/world/GameObjectManager.cpp` is unit `tu-game-object-manager` (layout `miami_tu_v1`,
retail file symbol index 2104). Retail GameObjectManager.cpp has 65 functions in
`config/tu.tsv`.

## Selected

62 functions, 6,418 bytes:

- 48 functions (3,026 bytes) from 24 per-function units that were absorbed whole
  (game-object-manager-lists, -metatype-kinds, -object-kinds, -is-car, -clear, -setup,
  -remove-and-destroy, -destructors, -spawn-npc-in-vehicle, gom-spawn-game-object,
  gom-spawn-npc, animation-manager-get-instance and the twelve structs-* reader units) and
  two trimmed units (memory-front-ends: `operator new(unsigned, const char*, int)`;
  world-free-stubs: `ConnectTeleportNodes`).
- 7 functions (620 bytes) of unintegrated pool work: `isVehicle`, `isCharacter`,
  `isProjectile` (world worker),
  `Structs::Path::Read`, the C1/C2 constructors and `despawn` (misc-2 worker).
- `LoadGameObject` (1,360 bytes), newly matched here: an if/else chain over the record type
  with retail allocation lines 490-530. It is the only caller of most `Structs` readers.
- 6 functions (1,412 bytes) from the six closed bespoke-profile units, retired into this unit
  with got-tools v3.7.7: `LoadMetatypes` (game-object-manager-load-metatypes),
  `LoadSpawnPoints` (game-object-manager-load-spawn-points), `CreateGameObjectFromMetatype`
  (game-object-manager-create-from-metatype), `spawnNPC` at a position (spawn-npc),
  `Structs::SpawnPoint::Read` (structs-spawnpoint-read) and `Structs::Vehicle::Read`
  (structs-vehicle-read). The units, their sources, objdiff entries and list lines are
  removed; their tools and context manifests remain. The whole TU now uses
  `-fstack-protector` (the three functions with a stack stream buffer carry the canary), and `vector3d`
  has a user-provided copy constructor, so the by-value position goes by invisible reference.

Flags: the Vehicle.cpp TU set with `-fno-data-sections` instead of `-fdata-sections`, plus
`-fstack-protector`. Retail built
this TU without data sections: the three kind-check CSWTCH tables share one anchor, and
`_ZTV17GameObjectManager` sits in plain `.data.rel.ro` (declared in `comdat_referrers`, got-tools
v3.7.6 item C).

## Not selected

- `GetMetatypeFromName`, `Load(char*)`: open. `_GLOBAL__I_`: not selectable.

## Source notes

- The `Structs` readers, `operator new(unsigned, const char*, int)` and
  `AnimationManager::getInstance` are retail-WEAK. Retail never inlines them (even
  `Marker::Read` inside `Item::Read`), so they are COMDAT inline definitions marked
  `noinline`. The original was probably weak header definitions, which `miami_tu_v1` refuses.
- Retail keeps this TU's read-only data in one .rodata block. The three source-path strings
  used here are named arrays with their own sections so each can be placed at its retail
  address inside that block.
- `_ZTV17GameObjectManager` is an uncredited extra and COMDAT referrer (the destructor is the key
  function).

## Verification status

With got-tools v3.7.7, `tryunit tu-game-object-manager memory-front-ends world-free-stubs`
prints EXACT for all 77 symbols, rc=0, and check_repository passes. v3.7.7 requires a section
attribute to use GCC's default name for its object, so the three named path strings live in
`.rodata._ZL<length><name>` sections.
