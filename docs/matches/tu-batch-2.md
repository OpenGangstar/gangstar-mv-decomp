# TU rollout batch 2

The second batch of the translation-unit rollout, after
[batch 1](tu-batch-1.md). 166 retail translation units now have one
`miami_tu_v1` unit and one source file each, built with got-tools v3.7.7.1 and
checked by the TU rules. They hold 3,112 functions, 485 of them newly verified,
and retire 898 legacy units. The repository goes from 1,308 units to 576.

No function verified before this batch was lost, and none is selected twice.

Legacy units that still hold functions of several translation units keep only
the functions whose own TU unit does not exist yet. The units listed in
`config/tu-profile-units.txt` stay beside their TU unit for the reason given
there.

## Translation units

| TU | Unit | Functions | Newly verified | Legacy units retired |
|---|---|---|---|---|
| AccelerometerAndroid.cpp | `tu-accelerometer-android` | 6 | 0 | 2 |
| AccelerometerBase.cpp | `tu-accelerometer-base` | 18 | 1 | 5 |
| AccelerometerIPhone.cpp | `tu-accelerometer-iphone` | 6 | 0 | 2 |
| Achievements.cpp | `tu-achievements` | 72 | 41 | 6 |
| AdpcmState.cpp | `tu-adpcm-state` | 4 | 0 | 1 |
| AIController.cpp | `tu-ai-controller` | 14 | 0 | 4 |
| AmbulanceSideMission.cpp | `tu-ambulance-side-mission` | 13 | 4 | 2 |
| Android.cpp | `tu-android` | 1 | 0 | 0 |
| Android_app.cpp | `tu-android-app` | 11 | 1 | 4 |
| Android_main.c | `tu-android-main` | 15 | 1 | 2 |
| AnimatedButton.cpp | `tu-animated-button` | 10 | 0 | 5 |
| AnimObject.cpp | `tu-anim-object` | 20 | 0 | 15 |
| app.cpp | `tu-app` | 9 | 0 | 5 |
| ArmorBar.cpp | `tu-armor-bar` | 15 | 3 | 2 |
| ASprite.cpp | `tu-asprite` | 38 | 5 | 13 |
| ASpriteData.cpp | `tu-asprite-data` | 9 | 0 | 6 |
| Background.cpp | `tu-background` | 10 | 0 | 4 |
| Behavior.cpp | `tu-behavior` | 16 | 3 | 4 |
| BehaviorState.cpp | `tu-behavior-state` | 5 | 0 | 1 |
| BufferStream.cpp | `tu-buffer-stream` | 17 | 3 | 9 |
| BulletTraceManager.cpp | `tu-bullet-trace-manager` | 10 | 0 | 4 |
| Camera.cpp | `tu-camera` | 19 | 7 | 4 |
| CameraManager.cpp | `tu-camera-manager` | 23 | 8 | 9 |
| Car.cpp | `tu-car` | 24 | 1 | 10 |
| CarBar.cpp | `tu-car-bar` | 10 | 0 | 3 |
| CarSounds.cpp | `tu-car-sounds` | 50 | 0 | 16 |
| Cash.cpp | `tu-cash` | 16 | 1 | 7 |
| CCameraHud.cpp | `tu-ccamera-hud` | 10 | 0 | 5 |
| CControlManager.cpp | `tu-ccontrol-manager` | 19 | 0 | 10 |
| CCustomBatchGridSceneNode.cpp | `tu-batch-grid` | 18 | 0 | 12 |
| CCustomFileSystem.cpp | `tu-custom-file-system` | 2 | 0 | 1 |
| CCustomIrrFactory.cpp | `tu-ccustom-irr-factory` | 8 | 0 | 5 |
| CDrivingHud.cpp | `tu-cdriving-hud` | 11 | 0 | 8 |
| CFlyingHud.cpp | `tu-c-flying-hud` | 10 | 0 | 6 |
| CharacterAnimator.cpp | `tu-character-animator` | 13 | 2 | 4 |
| CharacterSFXManager.cpp | `tu-character-sfx-manager` | 9 | 0 | 5 |
| Checkpoint.cpp | `tu-checkpoint` | 10 | 6 | 1 |
| CHudManager.cpp | `tu-chud-manager` | 67 | 1 | 15 |
| CollisionHelpers.cpp | `tu-collision-helpers` | 6 | 0 | 3 |
| CoverObject.cpp | `tu-cover-object` | 5 | 0 | 2 |
| CSound.cpp | `tu-csound` | 17 | 0 | 4 |
| CStreamTexture.cpp | `tu-cstream-texture` | 20 | 0 | 6 |
| CustomBillboardSceneNode.cpp | `tu-custom-billboard` | 11 | 0 | 5 |
| CustomSceneNodeAnimator.cpp | `tu-custom-scene-node-animator` | 39 | 0 | 12 |
| CustomSkyBoxSceneNode.cpp | `tu-custom-sky-box-scene-node` | 15 | 0 | 8 |
| CWalkingHud.cpp | `tu-walking-hud` | 18 | 0 | 10 |
| DataReloaderManager.cpp | `tu-data-reloader-manager` | 7 | 2 | 2 |
| DataStream.cpp | `tu-data-stream` | 28 | 2 | 14 |
| DayTime.cpp | `tu-day-time` | 20 | 5 | 8 |
| DebugCamera.cpp | `tu-debug-camera` | 14 | 7 | 6 |
| DebugConsole.cpp | `tu-debug-console` | 18 | 8 | 2 |
| DebugProfile.cpp | `tu-debug-profile` | 6 | 0 | 0 |
| DeliverySideMission.cpp | `tu-delivery-side-mission` | 10 | 0 | 2 |
| DrivingControlHandler.cpp | `tu-driving-control-handler` | 29 | 0 | 10 |
| EnvZone.cpp | `tu-env-zone` | 22 | 4 | 6 |
| EventManager.cpp | `tu-event-manager` | 8 | 1 | 2 |
| Explosion.cpp | `tu-explosion` | 2 | 0 | 2 |
| FileManager.cpp | `tu-file-manager` | 22 | 3 | 6 |
| FileStream.cpp | `tu-file-stream` | 17 | 7 | 4 |
| FileSystemBase.cpp | `tu-file-system-base` | 33 | 20 | 5 |
| FlyingCamera.cpp | `tu-flying-camera` | 12 | 6 | 6 |
| FlyingControlHandler.cpp | `tu-flying-control-handler` | 24 | 1 | 10 |
| FollowCamera.cpp | `tu-follow-camera` | 8 | 1 | 6 |
| FPSCamera.cpp | `tu-fps-camera` | 9 | 0 | 9 |
| GameObjectList.cpp | `tu-game-object-list` | 19 | 1 | 7 |
| GameObjectManager.cpp | `tu-game-object-manager` | 62 | 8 | 32 |
| gameswf_allocator.cpp | `tu-gameswf-allocator` | 4 | 0 | 1 |
| Gauge.cpp | `tu-gauge` | 13 | 0 | 4 |
| Grenade.cpp | `tu-grenade` | 11 | 0 | 6 |
| GS3DStuff.cpp | `tu-gs3dstuff` | 122 | 13 | 48 |
| GSBlockingTutorial.cpp | `tu-gs-blocking-tutorial` | 8 | 1 | 3 |
| GSBustedMenu.cpp | `tu-gs-busted-menu` | 9 | 0 | 4 |
| GSCarRentalMenu.cpp | `tu-gs-car-rental-menu` | 9 | 1 | 3 |
| GSCarRepairMenu.cpp | `tu-gs-car-repair-menu` | 9 | 1 | 4 |
| GSFade.cpp | `tu-gsfade` | 10 | 2 | 3 |
| GSFailure.cpp | `tu-gsfailure` | 8 | 2 | 1 |
| GSGameloftLogo.cpp | `tu-gs-gameloft-logo` | 8 | 0 | 2 |
| GSIGP.cpp | `tu-gsigp` | 9 | 1 | 0 |
| GSInGameMenu.cpp | `tu-gs-in-game-menu` | 13 | 1 | 8 |
| GSInterruptLoading.cpp | `tu-gs-interrupt-loading` | 8 | 2 | 0 |
| GSLoading.cpp | `tu-gsloading` | 9 | 1 | 1 |
| GSMainMenu.cpp | `tu-gs-main-menu` | 11 | 1 | 5 |
| GSMinisave.cpp | `tu-gsminisave` | 8 | 1 | 0 |
| GSMoviePlayer.cpp | `tu-gs-movie-player` | 9 | 2 | 1 |
| GSSideMissionMenu.cpp | `tu-gs-side-mission-menu` | 10 | 1 | 4 |
| GSUpsell.cpp | `tu-gs-upsell` | 8 | 2 | 2 |
| GSWeaponShopMenu.cpp | `tu-gs-weapon-shop-menu` | 9 | 1 | 3 |
| HealthBar.cpp | `tu-health-bar` | 10 | 0 | 2 |
| HitWarning.cpp | `tu-hit-warning` | 10 | 1 | 4 |
| HudElement.cpp | `tu-hud-element` | 18 | 1 | 6 |
| jni_GLMediaPlayer.c | `tu-jni-glmediaplayer` | 37 | 0 | 1 |
| jni_GLResLoader.c | `tu-jni-glresloader` | 1 | 0 | 1 |
| LevelObject.cpp | `tu-level-object` | 69 | 3 | 17 |
| Lock.cpp | `tu-lock` | 6 | 3 | 2 |
| Logs.cpp | `tu-logs` | 6 | 0 | 1 |
| Map.cpp | `tu-map` | 8 | 0 | 3 |
| memory.cpp | `tu-memory` | 37 | 11 | 5 |
| menufx.cpp | `tu-menufx` | 109 | 7 | 45 |
| MenuManager_Map.cpp | `tu-menu-manager-map` | 2 | 0 | 0 |
| MenuWidget.cpp | `tu-menu-widget` | 182 | 5 | 69 |
| MeshCollision.cpp | `tu-mesh-collision` | 2 | 0 | 1 |
| Message.cpp | `tu-message` | 15 | 0 | 6 |
| Metro.cpp | `tu-metro` | 21 | 0 | 12 |
| Mission.cpp | `tu-mission` | 27 | 5 | 8 |
| MissionConditionDriveWell.cpp | `tu-mission-condition-drive-well` | 6 | 5 | 0 |
| MissionConditionPhotographQuickly.cpp | `tu-mission-condition-photograph-quickly` | 7 | 5 | 1 |
| MissionConditionProtectNPC.cpp | `tu-mission-condition-protect-npc` | 8 | 5 | 0 |
| MissionConditionSetUsUpTheBomb.cpp | `tu-mission-condition-set-us-up-the-bomb` | 7 | 5 | 1 |
| MissionConditionSneakFrom.cpp | `tu-mission-condition-sneak-from` | 8 | 6 | 0 |
| MissionConditionStayBetween.cpp | `tu-mission-condition-stay-between` | 9 | 5 | 0 |
| MissionConditionStayWithin.cpp | `tu-mission-condition-stay-within` | 7 | 6 | 0 |
| Molotov.cpp | `tu-molotov` | 11 | 0 | 6 |
| Moto.cpp | `tu-moto` | 32 | 0 | 10 |
| NPC.cpp | `tu-npc` | 22 | 11 | 4 |
| OnFootControlHandler.cpp | `tu-on-foot-control-handler` | 21 | 0 | 9 |
| Path.cpp | `tu-path` | 10 | 4 | 4 |
| Persistence.cpp | `tu-persistence` | 34 | 13 | 6 |
| PhysicAttributes.cpp | `tu-physic-attributes` | 48 | 13 | 20 |
| Player.cpp | `tu-player` | 110 | 25 | 21 |
| Preferences.cpp | `tu-preferences` | 9 | 5 | 4 |
| Race.cpp | `tu-race` | 12 | 5 | 3 |
| Radio.cpp | `tu-radio` | 11 | 0 | 2 |
| RadioStationController.cpp | `tu-radio-station-controller` | 5 | 0 | 1 |
| RenderObject.cpp | `tu-render-object` | 6 | 0 | 2 |
| RetroEffect.cpp | `tu-retro-effect` | 9 | 3 | 2 |
| Rocket.cpp | `tu-rocket` | 12 | 0 | 7 |
| SaveGame.cpp | `tu-save-game` | 29 | 15 | 7 |
| SceneAnimationSet.cpp | `tu-scene-animation-set` | 11 | 0 | 3 |
| SceneCamera.cpp | `tu-scene-camera` | 13 | 9 | 3 |
| SceneNodeManager.cpp | `tu-scene-node-manager` | 13 | 0 | 9 |
| Screen.cpp | `tu-screen` | 20 | 0 | 9 |
| Script.cpp | `tu-script` | 24 | 11 | 5 |
| ScriptManager.cpp | `tu-script-manager` | 78 | 28 | 19 |
| Shop.cpp | `tu-shop` | 14 | 4 | 4 |
| SideMission.cpp | `tu-side-mission` | 21 | 4 | 6 |
| SideMissionManager.cpp | `tu-side-mission-manager` | 11 | 9 | 1 |
| SniperControlHandler.cpp | `tu-sniper-control-handler` | 19 | 0 | 9 |
| SniperHud.cpp | `tu-sniper-hud` | 6 | 0 | 3 |
| SpawnPoint.cpp | `tu-spawn-point` | 27 | 0 | 17 |
| StateMachine.cpp | `tu-state-machine` | 31 | 14 | 4 |
| StoryManager.cpp | `tu-story-manager` | 31 | 6 | 3 |
| Stream.cpp | `tu-stream` | 9 | 4 | 4 |
| StreamReader.cpp | `tu-stream-reader` | 3 | 0 | 1 |
| StringManager.cpp | `tu-string-manager` | 19 | 7 | 7 |
| SwipeButton.cpp | `tu-swipe-button` | 10 | 4 | 4 |
| TargetMarker.cpp | `tu-target-marker` | 5 | 0 | 2 |
| TaxiSideMission.cpp | `tu-taxi-side-mission` | 13 | 4 | 2 |
| ThrowBar.cpp | `tu-throw-bar` | 11 | 0 | 3 |
| ToggleButton.cpp | `tu-toggle-button` | 12 | 4 | 3 |
| TouchScreenAndroid.cpp | `tu-touch-screen-android` | 16 | 0 | 3 |
| TouchScreenBase.cpp | `tu-touch-screen-base` | 35 | 0 | 12 |
| TouchScreenIPhone.cpp | `tu-touch-screen-iphone` | 15 | 0 | 4 |
| TouchScreenWin32.cpp | `tu-touch-screen-win32` | 13 | 1 | 3 |
| Trail.cpp | `tu-trail` | 11 | 0 | 6 |
| TrailMgr.cpp | `tu-trail-mgr` | 11 | 0 | 5 |
| Transformation.cpp | `tu-transformation` | 17 | 0 | 2 |
| VehicleCamera.cpp | `tu-vehicle-camera` | 11 | 5 | 6 |
| VirtualButton.cpp | `tu-virtual-button` | 5 | 0 | 2 |
| vox.cpp | `tu-vox` | 2 | 0 | 1 |
| WantedLevelManager.cpp | `tu-wanted-level-manager` | 9 | 0 | 2 |
| WantedMeter.cpp | `tu-wanted-meter` | 8 | 0 | 2 |
| Weapon.cpp | `tu-weapon` | 50 | 3 | 14 |
| WeaponManager.cpp | `tu-weapon-manager` | 35 | 0 | 8 |
| WeaponSelector.cpp | `tu-weapon-selector` | 15 | 0 | 6 |
| Wheel.cpp | `tu-wheel` | 12 | 0 | 2 |
| World.cpp | `tu-world` | 9 | 4 | 4 |

## Totals

`record` verified 5,771/8,045 game functions, 379,170/918,742 code bytes and
256/67,236 data bytes, with no mismatches. That is 485 functions and 40,788
code bytes more than main.
