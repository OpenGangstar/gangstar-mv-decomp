# TU rollout batch 15

The fifteenth batch after [batch 14](tu-batch-14.md). It adds 52 functions and 7 static
initializers to 24 existing translation units, relabels 29 functions as engine or third-party
code, and updates the verifier to v3.7.17.

## Scope change

A review found engine and third-party functions that name rules in `config/areas.json` labelled as game
code. Only functions confirmed as library code moved: 29 functions (2,892 bytes) of vox, gameswf, glf, IGP and the
PowerVR SDK. Twenty-three of them (1,452 bytes) had matched and no longer count. The scope goes from 8,045 to
8,016 functions, from 918,742 to 915,850 code bytes and from 67,236 to 67,204 data bytes. The sources and the
evidence for each function are in [nonmatching/libraries](../../nonmatching/libraries/README.md).

## Verification rules

Tools v3.7.17 is described in [BUILDING.md](../BUILDING.md). An unmatched function of the retail size may be
compiled in its translation unit as a declared, uncounted helper (`open_extras`), even if it alone uses some
bindings. Undeclared helpers and undeclared imports are refused. An independent review found no input that
gives credit to bytes that differ from retail. Because the rule touches the generic verifier, all 222
units were compiled, linked and compared with retail again.

## Functions

| TU | Unit | Functions | Newly verified |
|---|---|---|---|
| MenuManager.cpp | `tu-menu-manager` | 83 | 15 |
| MenuState.cpp | `tu-menu-state` | 241 | 12 |
| ScriptCommands.cpp | `tu-script-commands` | 2609 | 4 |
| SpawnPoint.cpp | `tu-spawn-point` | 44 | 4 |
| MenuWidget.cpp | `tu-menu-widget` | 192 | 2 |
| MiniMap.cpp | `tu-mini-map` | 11 | 2 |
| NPC.cpp | `tu-npc` | 28 | 2 |
| Vehicle.cpp | `tu-vehicle` | 172 | 2 |
| AnimatorTree.cpp | `tu-animator-tree` | 50 | 1 |
| BulletTraceManager.cpp | `tu-bullet-trace-manager` | 14 | 1 |
| CCustomBatchGridSceneNode.cpp | `tu-batch-grid` | 25 | 1 |
| CCustomFileSystem.cpp | `tu-custom-file-system` | 4 | 1 |
| CustomSkyBoxSceneNode.cpp | `tu-custom-sky-box-scene-node` | 28 | 1 |
| GS3DStuff.cpp | `tu-gs3dstuff` | 133 | 1 |
| GSFailure.cpp | `tu-gsfailure` | 10 | 1 |
| Path.cpp | `tu-path` | 12 | 1 |
| Player.cpp | `tu-player` | 126 | 1 |
| SaveGame.cpp | `tu-save-game` | 32 | 1 |
| SceneNodeManager.cpp | `tu-scene-node-manager` | 22 | 1 |
| SlideControl.cpp | `tu-slide-control` | 11 | 1 |
| StateMachine.cpp | `tu-state-machine` | 33 | 1 |
| Trail.cpp | `tu-trail` | 14 | 1 |
| Weapon.cpp | `tu-weapon` | 54 | 1 |
| Wheel.cpp | `tu-wheel` | 14 | 1 |

## Totals

`record` verified 7,598/8,016 game functions, 629,346/915,850 code bytes and
256/67,204 data bytes, with no mismatches. Batch 14 without the 23 relabelled matches
stands at 7,539 functions and 614,264 bytes, so this batch adds 59 functions and
15,082 code bytes.
