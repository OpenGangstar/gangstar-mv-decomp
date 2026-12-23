# TU rollout batch 6

The sixth batch after [batch 5](tu-batch-5.md). It adds functions to existing
translation units and, for the first time, credits translation units' static
initializers.

## Static initializers

105 `_GLOBAL__I_` functions are selected under got-tools v3.7.11. GCC emits one
for each file whose headers define statics with dynamic initialisation: the
`glitch::ps::vHalf` vector and, in vehicle-related files, three
`gameloft::ai` name tables. `docs/BUILDING.md` describes the proof. Every byte is
compared after linking, the retail `.init_array` must name the function, and
`config/tu.tsv` must assign it to the unit's own file.

## Functions

| TU | Unit | Functions | Newly verified |
|---|---|---|---|
| PhysicAttributes.cpp | `tu-physic-attributes` | 62 | 8 |
| EventManager.cpp | `tu-event-manager` | 16 | 6 |
| ScriptCommands.cpp | `tu-script-commands` | 2599 | 6 |
| ScriptManager.cpp | `tu-script-manager` | 85 | 6 |
| Application.cpp | `tu-application` | 101 | 4 |
| GS3DStuff.cpp | `tu-gs3dstuff` | 128 | 4 |
| Player.cpp | `tu-player` | 114 | 4 |
| SceneNodeManager.cpp | `tu-scene-node-manager` | 20 | 4 |
| Car.cpp | `tu-car` | 27 | 3 |
| DebugConsole.cpp | `tu-debug-console` | 21 | 3 |
| FileStream.cpp | `tu-file-stream` | 21 | 3 |
| FlyingControlHandler.cpp | `tu-flying-control-handler` | 27 | 3 |
| Mission.cpp | `tu-mission` | 33 | 3 |
| PVRTDecompress.cpp | `tu-pvrt-decompress` | 3 | 3 |
| StringManager.cpp | `tu-string-manager` | 23 | 3 |
| Android_main.c | `tu-android-main` | 38 | 2 |
| Behavior.cpp | `tu-behavior` | 18 | 2 |
| Boat.cpp | `tu-boat` | 59 | 2 |
| BulletTraceManager.cpp | `tu-bullet-trace-manager` | 12 | 2 |
| DrivingControlHandler.cpp | `tu-driving-control-handler` | 32 | 2 |
| Explosion.cpp | `tu-explosion` | 5 | 2 |
| GSInterruptLoading.cpp | `tu-gs-interrupt-loading` | 10 | 2 |
| GSMinisave.cpp | `tu-gsminisave` | 10 | 2 |
| Moto.cpp | `tu-moto` | 34 | 2 |
| NPC.cpp | `tu-npc` | 24 | 2 |
| OnFootControlHandler.cpp | `tu-on-foot-control-handler` | 23 | 2 |
| RadioStationController.cpp | `tu-radio-station-controller` | 9 | 2 |
| ASprite.cpp | `tu-asprite` | 39 | 1 |
| Achievements.cpp | `tu-achievements` | 73 | 1 |
| CHudManager.cpp | `tu-chud-manager` | 68 | 1 |
| CharacterAnimator.cpp | `tu-character-animator` | 15 | 1 |
| CoverObject.cpp | `tu-cover-object` | 7 | 1 |
| GSGameloftLogo.cpp | `tu-gs-gameloft-logo` | 9 | 1 |
| GSMoviePlayer.cpp | `tu-gs-movie-player` | 10 | 1 |
| Grenade.cpp | `tu-grenade` | 13 | 1 |
| LevelObject.cpp | `tu-level-object` | 70 | 1 |
| MenuState.cpp | `tu-menu-state` | 222 | 1 |
| Molotov.cpp | `tu-molotov` | 13 | 1 |
| Preferences.cpp | `tu-preferences` | 10 | 1 |
| Script.cpp | `tu-script` | 25 | 1 |
| SniperControlHandler.cpp | `tu-sniper-control-handler` | 20 | 1 |
| SpawnPoint.cpp | `tu-spawn-point` | 36 | 1 |
| Weapon.cpp | `tu-weapon` | 51 | 1 |
| jni_GLMediaPlayer.c | `tu-jni-glmediaplayer` | 38 | 1 |
| menufx.cpp | `tu-menufx` | 110 | 1 |

## Tools

- v3.7.11: a TU unit may select its static initializer.
- v3.7.13: a string that retail merged into the end of a longer one can be proven
  in more layouts. Both are described in `docs/BUILDING.md`.

The generic rules changed, so every unit that uses them was linked again and is
identical to retail.

## Totals

`record` verified 7,305/8,045 game functions, 521,748/918,742 code bytes and
256/67,236 data bytes, with no mismatches. That is 210 functions and
52,114 code bytes more than batch 5.
