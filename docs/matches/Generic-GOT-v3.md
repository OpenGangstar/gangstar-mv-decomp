# Generic GOT verification (got-tools v3) and first GOT units

This change adds the `miami_got_generic_v1` verification mode
(`tools/got_generic.py`, with `tools/got_context.py` and `tools/build.py`
support) and the first 38 units that use it. A unit in this mode is linked
against a pinned retail GOT/PLT context, and every GOT slot, PLT import,
local read-only span and `.bss` local it touches is proven against the
retail image before its bytes are compared at the retail address. See
`docs/BUILDING.md` for the rules. The tool was reviewed independently;
it adds discarded definitions (C2/D2 absent from retail), CSWTCH and
function-local objects, section padding, `.bss` locals reached by GOTOFF,
asm-label externs, and a dynamic-symbol equality check.

`tools/build.py` also resets ARM state between concatenated target slices,
so an ARM `_ZThn` thunk that follows a Thumb function is assembled as ARM
(`tests/test_asm_symbol_modes.py`).

Sources are reconstructed from Miami retail assembly, compiled with
GCC 4.4.0, linked at their retail addresses and compared exactly. No
unit uses inline assembly.

Totals: 118 game functions and 9,470 code bytes; repository total 2,406
of 8,045 functions and 104,530 of 918,742 code bytes (11.38%). Byte counts
below are the recorded evidence sizes per unit and may include symbols
outside the game inventory.

| Unit | Source | Symbols | Bytes |
| --- | --- | ---: | ---: |
| `android-set-orientation` | [AndroidSetOrientation.cpp](../../src/game/app/AndroidSetOrientation.cpp) | 1 | 32 |
| `animation-manager-accessors` | [AnimationManagerAccessors.cpp](../../src/game/characters/AnimationManagerAccessors.cpp) | 3 | 92 |
| `animation-manager-anim-lists` | [AnimationManagerAnimLists.cpp](../../src/game/characters/AnimationManagerAnimLists.cpp) | 2 | 112 |
| `animation-manager-get-instance` | [AnimationManagerGetInstance.cpp](../../src/game/characters/AnimationManagerGetInstance.cpp) | 1 | 64 |
| `animation-manager-lifetime` | [AnimationManagerLifetime.cpp](../../src/game/characters/AnimationManagerLifetime.cpp) | 4 | 212 |
| `animation-manager-load` | [AnimationManagerLoad.cpp](../../src/game/characters/AnimationManagerLoad.cpp) | 2 | 336 |
| `animator-tree-selector-lifetime` | [AnimatorTreeSelectorLifetime.cpp](../../src/game/characters/AnimatorTreeSelectorLifetime.cpp) | 5 | 250 |
| `animobject-destructors` | [AnimObjectDestructors.cpp](../../src/game/characters/AnimObjectDestructors.cpp) | 2 | 64 |
| `application-set-orientation` | [ApplicationSetOrientation.cpp](../../src/game/app/ApplicationSetOrientation.cpp) | 1 | 60 |
| `asprite-destructors` | [ASpriteDestructors.cpp](../../src/game/rendering/ASpriteDestructors.cpp) | 3 | 170 |
| `boat-destructors` | [BoatDestructors.cpp](../../src/game/vehicles/BoatDestructors.cpp) | 3 | 98 |
| `bullet-trace-manager-destructors` | [BulletTraceManagerDestructors.cpp](../../src/game/combat/BulletTraceManagerDestructors.cpp) | 7 | 448 |
| `car-sounds-init` | [CarSoundsInit.cpp](../../src/game/audio/CarSoundsInit.cpp) | 1 | 1240 |
| `character-collisions-splash-kick` | [CharacterCollisionsSplashKick.cpp](../../src/game/characters/CharacterCollisionsSplashKick.cpp) | 3 | 280 |
| `character-free-fire-objects` | [CharacterFreeFireObjects.cpp](../../src/game/characters/CharacterFreeFireObjects.cpp) | 1 | 72 |
| `character-particles-fx` | [CharacterParticlesFX.cpp](../../src/game/characters/CharacterParticlesFX.cpp) | 2 | 264 |
| `character-scene-objects-and-ai` | [CharacterSceneObjectsAndAI.cpp](../../src/game/characters/CharacterSceneObjectsAndAI.cpp) | 5 | 324 |
| `character-stop-fire` | [CharacterStopFire.cpp](../../src/game/characters/CharacterStopFire.cpp) | 1 | 44 |
| `character-type-queries` | [CharacterTypeQueries.cpp](../../src/game/characters/CharacterTypeQueries.cpp) | 3 | 100 |
| `grenade-destructors` | [GrenadeDestructors.cpp](../../src/game/combat/GrenadeDestructors.cpp) | 3 | 282 |
| `helicopter-destructors` | [HelicopterDestructors.cpp](../../src/game/vehicles/HelicopterDestructors.cpp) | 3 | 98 |
| `hud-element-draw-thunk` | [HudElementDrawThunk.cpp](../../src/game/hud/HudElementDrawThunk.cpp) | 2 | 22 |
| `hud-element-draw2d-thunk` | [HudElementDraw2dThunk.cpp](../../src/game/hud/HudElementDraw2dThunk.cpp) | 1 | 20 |
| `molotov-destructors` | [MolotovDestructors.cpp](../../src/game/combat/MolotovDestructors.cpp) | 3 | 282 |
| `moto-destructors` | [MotoDestructors.cpp](../../src/game/vehicles/MotoDestructors.cpp) | 3 | 98 |
| `physic-attributes-small` | [PhysicAttributesSmall.cpp](../../src/game/world/PhysicAttributesSmall.cpp) | 2 | 164 |
| `player-cash-and-status` | [PlayerCashAndStatus.cpp](../../src/game/characters/PlayerCashAndStatus.cpp) | 6 | 332 |
| `player-character-thunks` | [PlayerCharacterThunks.cpp](../../src/game/characters/PlayerCharacterThunks.cpp) | 8 | 244 |
| `player-show-weapon-selector` | [PlayerShowWeaponSelector.cpp](../../src/game/characters/PlayerShowWeaponSelector.cpp) | 1 | 80 |
| `player-weapons-and-disable` | [PlayerWeaponsAndDisable.cpp](../../src/game/characters/PlayerWeaponsAndDisable.cpp) | 6 | 312 |
| `render-object-destructors` | [RenderObjectDestructors.cpp](../../src/game/characters/RenderObjectDestructors.cpp) | 5 | 170 |
| `rocket-deleting-destructor` | [RocketDestructors.cpp](../../src/game/combat/RocketDestructors.cpp) | 1 | 18 |
| `rocket-launch` | [RocketLaunch.cpp](../../src/game/combat/RocketLaunch.cpp) | 1 | 700 |
| `scene-animation-set` | [SceneAnimationSet.cpp](../../src/game/characters/SceneAnimationSet.cpp) | 9 | 702 |
| `state-machine-thunks` | [StateMachineThunks.cpp](../../src/game/ai/StateMachineThunks.cpp) | 5 | 100 |
| `transformation-deleting-destructor` | [TransformationDestructors.cpp](../../src/game/characters/TransformationDestructors.cpp) | 5 | 186 |
| `vehicle-destructors` | [VehicleDestructors.cpp](../../src/game/vehicles/VehicleDestructors.cpp) | 3 | 1346 |
| `widgets-arrows-update-localization` | [ArrowsUpdateLocalization.cpp](../../src/game/ui/ArrowsUpdateLocalization.cpp) | 1 | 52 |
