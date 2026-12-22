# GameObjectManager.cpp translation unit

`src/game/world/GameObjectManager.cpp` is unit `tu-game-object-manager` (layout `miami_tu_v1`,
retail file symbol index 2104). Retail GameObjectManager.cpp has 65 functions in
`config/tu.tsv`.

## Selected

54 functions, 4,902 bytes:

- 48 functions (3,026 bytes) from 24 per-function units that were absorbed whole
  (game-object-manager-lists, -metatype-kinds, -object-kinds, -is-car, -clear, -setup,
  -remove-and-destroy, -destructors, -spawn-npc-in-vehicle, gom-spawn-game-object,
  gom-spawn-npc, animation-manager-get-instance and the twelve structs-* reader units) and
  two trimmed units (memory-front-ends: `operator new(unsigned, const char*, int)`;
  world-free-stubs: `ConnectTeleportNodes`).
- 5 functions (516 bytes) of unintegrated pool work: `isVehicle` (world worker),
  `Structs::Path::Read`, the C1/C2 constructors and `despawn` (misc-2 worker).
- `LoadGameObject` (1,360 bytes), newly matched here: an if/else chain over the record type
  with retail allocation lines 490-530. It is the only caller of most `Structs` readers.

Flags are the Vehicle.cpp TU set (`-fdata-sections`, `-fno-rtti`, `-fno-strict-aliasing`).

## Not selected

- Six functions stay in closed bespoke-profile units (LoadMetatypes,
  CreateGameObjectFromMetatype, spawnNPC at a position, LoadSpawnPoints,
  `Structs::SpawnPoint::Read`, `Structs::Vehicle::Read`); tu_rules reports them until
  got-tools v3.7.6 adds `config/tu-profile-units.txt`.
- `isCharacter`, `isProjectile`: see the 2026-12-23 section of
  `nonmatching/world/GameObjectManagerKindChecks.md`.
- `GetMetatypeFromName`, `Load(char*)`: open. `_GLOBAL__I_`: not selectable.

## Source notes

- The `Structs` readers, `operator new(unsigned, const char*, int)` and
  `AnimationManager::getInstance` are retail-WEAK. Retail never inlines them (even
  `Marker::Read` inside `Item::Read`), so they are COMDAT inline definitions marked
  `noinline`. The original was probably weak header definitions, which `miami_tu_v1` refuses.
- Retail keeps this TU's read-only data in one .rodata block. The three source-path strings
  used here are named arrays with their own sections so each can be placed at its retail
  address inside that block.
- `_ZTV17GameObjectManager` is an uncredited extra (the destructor is the key function).

## Verification status

Blocked by a got-tools v3.7.5 defect. In `check_comdat_emission` (`tools/got_generic.py`),
`selected_layout` returns a dict keyed by section index, but `emitted` is built with
`compiled.section(name)`, a lookup by name, so it is always empty. A retail-WEAK selection
can then only be justified through `comdat_referrers`, and the 20 WEAK selections here
(1,434 bytes), all called from selected functions, fail with "not emitted by a matched
caller". With that line changed to `emitted = set(sections)` in a scratch copy of the tools
(not committed), `tryunit` prints EXACT for all 54 selections. The trimmed units
memory-front-ends and world-free-stubs verify EXACT with the committed tools.
