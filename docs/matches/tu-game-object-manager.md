# GameObjectManager.cpp translation unit

`src/game/world/GameObjectManager.cpp` is unit `tu-game-object-manager` (layout `miami_tu_v1`,
retail file symbol index 2104). Retail GameObjectManager.cpp has 65 functions in
`config/tu.tsv`.

## Selected

56 functions, 5,006 bytes:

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

Flags: the Vehicle.cpp TU set with `-fno-data-sections` instead of `-fdata-sections`. Retail built
this TU without data sections: the three kind-check CSWTCH tables share one anchor, and
`_ZTV17GameObjectManager` sits in plain `.data.rel.ro` (declared in `comdat_referrers`, got-tools
v3.7.6 item C).

## Not selected

- Six functions stay in closed bespoke-profile units (LoadMetatypes,
  CreateGameObjectFromMetatype, spawnNPC at a position, LoadSpawnPoints,
  `Structs::SpawnPoint::Read`, `Structs::Vehicle::Read`); tu_rules reports them until
  got-tools v3.7.6 adds `config/tu-profile-units.txt`.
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

Waiting for got-tools v3.7.6. v3.7.5 fails twice. First, `check_comdat_emission` builds
`emitted` by section name from a dict keyed by section index, so the 20 retail-WEAK
selections called from selected functions (1,434 bytes) are rejected. Second, it refuses
the plain `.data.rel.ro` vtable (item C). With the unreleased v3.7.6 tools in a scratch
tree, `tryunit tu-game-object-manager memory-front-ends world-free-stubs` prints EXACT for
all 71 symbols, rc=0. The trimmed units also verify EXACT with v3.7.5.
