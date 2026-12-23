# TU rollout batch 5

The fifth batch of the translation-unit rollout, after
[batch 4](tu-batch-4.md). It merges ScriptCommands.cpp, the largest game source
file, adds three small translation units, and integrates functions that were
matched earlier but never landed. The repository goes from 293 units to 213.

ScriptCommands.cpp holds 2,593 of its 2,616 functions in one unit
([notes](tu-script-commands.md)). It needs got-tools v3.7.12: a unit that large
moved a rehash of the linker's symbol table and swapped GOT slots of other
files. `docs/BUILDING.md` describes the rule. The complete `.got` still has to
equal retail.

## New translation units

| TU | Unit | Functions | Newly verified | Legacy units retired |
|---|---|---|---|---|
| FactionsManager.cpp | `tu-factions-manager` | 13 | 13 | 0 |
| MiniMap.cpp | `tu-mini-map` | 1 | 1 | 0 |
| ResStream.cpp | `tu-res-stream` | 9 | 9 | 0 |
| ScriptCommands.cpp | `tu-script-commands` | 2593 | 998 | 82 |

Two more legacy units, for the thunks of `SpyGauge::draw2d` and
`WantedMeter::draw2d`, are absorbed by their translation units.

## Functions added to existing translation units

| TU | Unit | Functions | Newly verified |
|---|---|---|---|
| Android_main.c | `tu-android-main` | 36 | 21 |
| Character.cpp | `tu-character` | 234 | 19 |
| SpawnPoint.cpp | `tu-spawn-point` | 35 | 8 |
| BehaviorManager.cpp | `tu-behavior-manager` | 22 | 7 |
| MenuManager.cpp | `tu-menu-manager` | 66 | 7 |
| WantedLevelManager.cpp | `tu-wanted-level-manager` | 16 | 7 |
| Message.cpp | `tu-message` | 21 | 6 |
| PhysicAttributes.cpp | `tu-physic-attributes` | 54 | 6 |
| DeliverySideMission.cpp | `tu-delivery-side-mission` | 15 | 5 |
| FPSCamera.cpp | `tu-fps-camera` | 14 | 5 |
| BufferStream.cpp | `tu-buffer-stream` | 21 | 4 |
| FollowCamera.cpp | `tu-follow-camera` | 12 | 4 |
| GSLoading.cpp | `tu-gsloading` | 13 | 4 |
| SlideControl.cpp | `tu-slide-control` | 7 | 4 |
| VirtualButton.cpp | `tu-virtual-button` | 9 | 4 |
| AnimatorTree.cpp | `tu-animator-tree` | 47 | 3 |
| CarSounds.cpp | `tu-car-sounds` | 53 | 3 |
| Metro.cpp | `tu-metro` | 24 | 3 |
| SceneNodeManager.cpp | `tu-scene-node-manager` | 16 | 3 |
| Shop.cpp | `tu-shop` | 17 | 3 |
| SwipeButton.cpp | `tu-swipe-button` | 13 | 3 |
| AnalogStick.cpp | `tu-analog-stick` | 21 | 2 |
| AnimatedButton.cpp | `tu-animated-button` | 12 | 2 |
| CustomSceneNodeAnimator.cpp | `tu-custom-scene-node-animator` | 41 | 2 |
| EnvZone.cpp | `tu-env-zone` | 24 | 2 |
| EventManager.cpp | `tu-event-manager` | 10 | 2 |
| GS3DStuff.cpp | `tu-gs3dstuff` | 124 | 2 |
| Mission.cpp | `tu-mission` | 29 | 2 |
| MissionConditionStayBetween.cpp | `tu-mission-condition-stay-between` | 11 | 2 |
| Race.cpp | `tu-race` | 14 | 2 |
| Teleport.cpp | `tu-teleport` | 12 | 2 |
| TouchScreenBase.cpp | `tu-touch-screen-base` | 37 | 2 |
| Vehicle.cpp | `tu-vehicle` | 159 | 2 |
| CControlManager.cpp | `tu-ccontrol-manager` | 20 | 1 |
| CCustomBatchGridSceneNode.cpp | `tu-batch-grid` | 19 | 1 |
| CDrivingHud.cpp | `tu-cdriving-hud` | 12 | 1 |
| CharacterSFXManager.cpp | `tu-character-sfx-manager` | 10 | 1 |
| CollisionHelpers.cpp | `tu-collision-helpers` | 7 | 1 |
| CustomSkyBoxSceneNode.cpp | `tu-custom-sky-box-scene-node` | 16 | 1 |
| DrivingControlHandler.cpp | `tu-driving-control-handler` | 30 | 1 |
| Explosion.cpp | `tu-explosion` | 3 | 1 |
| GSBustedMenu.cpp | `tu-gs-busted-menu` | 10 | 1 |
| GameObjectList.cpp | `tu-game-object-list` | 20 | 1 |
| Helicopter.cpp | `tu-helicopter` | 35 | 1 |
| MenuManager_Map.cpp | `tu-menu-manager-map` | 3 | 1 |
| RadioStationController.cpp | `tu-radio-station-controller` | 6 | 1 |
| ScriptManager.cpp | `tu-script-manager` | 79 | 1 |
| SideMission.cpp | `tu-side-mission` | 22 | 1 |
| SideMissionManager.cpp | `tu-side-mission-manager` | 12 | 1 |
| SpyGauge.cpp | `tu-spy-gauge` | 13 | 1 |
| TaxiSideMission.cpp | `tu-taxi-side-mission` | 14 | 1 |
| Trail.cpp | `tu-trail` | 12 | 1 |
| WantedMeter.cpp | `tu-wanted-meter` | 10 | 1 |
| WeaponSelector.cpp | `tu-weapon-selector` | 16 | 1 |

`tu-mission-condition-stay-between` is compiled without `-fno-strict-aliasing`,
unlike every other unit. Its two constructors match only that way, and its other
nine functions match either way. The flag may stand in for a source form that has not
been found; the source file says so.

## Totals

`record` verified 7,095/8,045 game functions, 469,634/918,742 code bytes and
256/67,236 data bytes, with no mismatches. That is 1,195 functions and 74,528
code bytes more than batch 4.
