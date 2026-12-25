# TU rollout batch 26

The twenty-sixth batch, after [batch 25](tu-batch-25.md). It adds 100 functions (47,152 bytes) to 42 existing translation
units. The scope, the headers and the tools are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x2a3b5c` | `triBoxOverlap(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const*)` | PhysicAttributes.cpp | 2068 |
| `0x2d5f3c` | `CCustomBatchGridSceneNode::updateTexturePool(glitch::scene::SViewFrustum const*, glitch::core::vector3d<float>&, float, float, float, std::vector<CStreamTexture*, GameAllocator<CStreamTexture*> >&, std::vector<CStreamTexture*, GameAllocator<CStreamTexture*> >&)` | CCustomBatchGridSceneNode.cpp | 1720 |
| `0x2e0828` | `CStreamTexture::CStreamTexture(glitch::collada::CResFile*, std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, (glitch::memory::E_MEMORY_HINT)0> > const&, glitch::io::IReadFile*, glitch::video::CTextureManager*, glitch::collada::SImage*, char const*)` | CStreamTexture.cpp | 1524 |
| `0x2e0e1c` | `CStreamTexture::CStreamTexture(glitch::collada::CResFile*, std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, (glitch::memory::E_MEMORY_HINT)0> > const&, glitch::io::IReadFile*, glitch::video::CTextureManager*, glitch::collada::SImage*, char const*)` | CStreamTexture.cpp | 1524 |
| `0x2bc800` | `MiniMap::draw2d() const` | MiniMap.cpp | 1340 |
| `0x34c548` | `Vehicle::_updateNPCEngine(glitch::core::vector3d<float> const&, int)` | Vehicle.cpp | 1208 |
| `0x34f7b8` | `Vehicle::_handleDestruction(int)` | Vehicle.cpp | 1168 |
| `0x2a9a58` | `CollisionMesh::intersectRayTriangle(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, unsigned int, float&, glitch::core::vector3d<float>&) const` | PhysicAttributes.cpp | 1056 |
| `0x2a91c4` | `PhysicAttributes::IntersectRayTriangle(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, float*, glitch::core::vector3d<float>*)` | PhysicAttributes.cpp | 1036 |
| `0x30ba00` | `BulletTraceManager::BulletTraceManager()` | BulletTraceManager.cpp | 992 |
| `0x315f94` | `Character::collisionWithVehicle(Vehicle*, glitch::core::vector3d<float>)` | Character.cpp | 962 |
| `0x30b648` | `BulletTraceManager::BulletTraceManager()` | BulletTraceManager.cpp | 950 |
| `0x3192d8` | `Character::updatePhysic(int)` | Character.cpp | 950 |
| `0x29d07c` | `CollisionHelpers::canGoToPoint(CollisionHelpers::Capsule2D const&, CollisionHelpers::Capsule2D const&, float&, b2Vec2&)` | CollisionHelpers.cpp | 888 |
| `0x2976ec` | `GS3DStuff::CreateMaterialRenderer(char const*, E_CUSTOM_MATERIAL_TYPE)` | GS3DStuff.cpp | 856 |
| `0x2e04ec` | `CStreamTexture::setPoolMaterial(glitch::video::CMaterial*)` | CStreamTexture.cpp | 828 |
| `0x2ad584` | `PhysicAttributes::SetHeightAttributes(glitch::core::vector3d<float> const&, PhysicInfo&)` | PhysicAttributes.cpp | 820 |
| `0x313c78` | `Character::getAttackableTarget()` | Character.cpp | 804 |
| `0x34fc48` | `Vehicle::_setFire(int)` | Vehicle.cpp | 792 |
| `0x2bd8fc` | `HudScreen::getClickedTarget(glitch::core::line3d<float>, bool) const` | Screen.cpp | 728 |
| `0x2c2d1c` | `OnFootControlHandler::handleAttackButton(EvVirtualButton const*)` | OnFootControlHandler.cpp | 728 |
| `0x32ed18` | `SpawnZone::PostLoad()` | SpawnPoint.cpp | 712 |
| `0x29c91c` | `CollisionHelpers::intersect(CollisionHelpers::Segment2D const&, CollisionHelpers::Segment2D const&, float&, float&, b2Vec2&)` | CollisionHelpers.cpp | 704 |
| `0x33e704` | `Helicopter::step()` | Helicopter.cpp | 700 |
| `0x347f24` | `Vehicle::getCollisionRect(glitch::core::vector3d<float>*, float)` | Vehicle.cpp | 692 |
| `0x3529d0` | `FollowCamera::_init(LevelObject*, int)` | FollowCamera.cpp | 680 |
| `0x2c6084` | `Weapon::playShootSound(Character*)` | Weapon.cpp | 664 |
| `0x31c514` | `Character::detectIntruder()` | Character.cpp | 640 |
| `0x2d55f4` | `createCollisions(CCustomBatchGridSceneNode*, glitch::core::vector3d<float>&, float, glitch::core::aabbox3d<float> const&)` | CCustomBatchGridSceneNode.cpp | 608 |
| `0x2956f0` | `ReadFileStream& operator>><SSegmentExt>(ReadFileStream&, SSegmentExt&)` | GS3DStuff.cpp | 544 |
| `0x2db38c` | `CLightFactory::createGeometry(glitch::collada::CColladaDatabase const&, glitch::video::IVideoDriver*, glitch::collada::SGeometry*)` | CGameFactory.cpp | 540 |
| `0x359234` | `Menus::ServiceWeaponShop::Refresh()` | MenuState.cpp | 536 |
| `0x2d2904` | `CCustomBatchGridSceneNode::CreateCollisions(void*)` | CCustomBatchGridSceneNode.cpp | 516 |
| `0x341a1c` | `Moto::playDriveSfx(unsigned int)` | Moto.cpp | 516 |
| `0x2c0e18` | `Wheel::draw2d() const` | Wheel.cpp | 512 |
| `0x34169c` | `Moto::UpdateCarSounds()` | Moto.cpp | 464 |
| `0x2ba98c` | `HudElement::setAlpha() const` | HudElement.cpp | 456 |
| `0x345f1c` | `Vehicle::_processAccel(int)` | Vehicle.cpp | 440 |
| `0x2bb068` | `Map::draw()` | Map.cpp | 432 |
| `0x2a3334` | `ManagedBroadPhasePair::getGroundHeight(glitch::core::vector3d<float> const&)` | PhysicAttributes.cpp | 416 |
| `0x2e544c` | `Mission::start(int, int, bool)` | Mission.cpp | 384 |
| `0x329d80` | `Player::InstantLeaveVehicle()` | Player.cpp | 376 |
| `0x311474` | `Character::getCoverPoint(b2Shape*, float&, b2Vec2&, b2Segment&, bool, bool)` | Character.cpp | 366 |
| `0x318e98` | `Character::drawWeapon()` | Character.cpp | 364 |
| `0x2994a0` | `GSCarRepairMenu::update(StateMachine*)` | GSCarRepairMenu.cpp | 352 |
| `0x32ab68` | `Player::updateLockTarget()` | Player.cpp | 348 |
| `0x36f9b0` | `SoundManager::getPlaylistIndexFromString(char const*) const` | SoundManager.cpp | 348 |
| `0x2da65c` | `CGameFactory::createMaterialRenderer(glitch::collada::CColladaDatabase const&, glitch::video::IVideoDriver*, glitch::collada::SEffect*, char const*, char const*, glitch::collada::CRootSceneNode*)` | CGameFactory.cpp | 340 |
| `0x2e2fac` | `AmbulanceSideMission::pickUp(glitch::core::vector3d<float>, int&, float&, int)` | AmbulanceSideMission.cpp | 340 |
| `0x3115e4` | `Character::canMoveInCover(bool) const` | Character.cpp | 336 |
| `0x335364` | `CharacterAnimator::setSubAnimation(AnimationManager::Clip const&, int)` | CharacterAnimator.cpp | 328 |
| `0x2f4164` | `ScriptCommands::ActorSetWeapon::setWeapon(Character*, int, bool)` | ScriptCommands.cpp | 324 |
| `0x3245d4` | `Metro::updateSoundPos()` | Metro.cpp | 324 |
| `0x2901fc` | `GS3DStuff::checkPickableProximity()` | GS3DStuff.cpp | 320 |
| `0x2e2e70` | `AmbulanceSideMission::dropOff(glitch::core::vector3d<float>, int)` | AmbulanceSideMission.cpp | 316 |
| `0x2da524` | `CLightFactory::createMaterialRenderer(glitch::collada::CColladaDatabase const&, glitch::video::IVideoDriver*, glitch::collada::SEffect*, char const*, char const*, glitch::collada::CRootSceneNode*)` | CGameFactory.cpp | 312 |
| `0x320090` | `UpdateSkyEntity(glitch::scene::CSceneManager*, MyBillboard*, glitch::scene::ISceneNode*, glitch::scene::CBillboardSceneNode*)` | DayTime.cpp | 312 |
| `0x32d648` | `SpawnPoint::CreateAllSpawnInstances()` | SpawnPoint.cpp | 308 |
| `0x2fc79c` | `ScriptCommands::RaceStart::update(int)` | ScriptCommands.cpp | 304 |
| `0x293a54` | `GS3DStuff::flushBufferedLines()` | GS3DStuff.cpp | 288 |
| `0x31c794` | `Character::aiSetDestination(LevelObject*)` | Character.cpp | 280 |
| `0x35a50c` | `MenuState::GotFocus()` | MenuState.cpp | 268 |
| `0x2d58fc` | `CCustomBatchGridSceneNode::doStream(glitch::scene::CBatchMesh::SSegment*)` | CCustomBatchGridSceneNode.cpp | 264 |
| `0x2e2430` | `Trail::Update()` | Trail.cpp | 264 |
| `0x32c670` | `SpawnZone::hasCloseNeighbors(SpawnPointInfo const&) const` | SpawnPoint.cpp | 264 |
| `0x35f3a4` | `Widgets::IGMenu::UpdateLocalization()` | MenuWidget.cpp | 260 |
| `0x3260a0` | `NPC::die(bool, bool)` | NPC.cpp | 252 |
| `0x2e530c` | `Mission::end()` | Mission.cpp | 232 |
| `0x320fa4` | `EnvZone::Activate(int, bool)` | EnvZone.cpp | 228 |
| `0x2cde08` | `StoryManager::protectFailed()` | StoryManager.cpp | 224 |
| `0x2d66b8` | `CCustomFileSystem::createAndOpenFile(char const*)` | CCustomFileSystem.cpp | 224 |
| `0x2cdadc` | `AchievementManager::clear()` | Achievements.cpp | 216 |
| `0x2e2b0c` | `TrailMgr::AllocTrailList(Trail**, int)` | TrailMgr.cpp | 216 |
| `0x35a2cc` | `Menus::Map::Notify(MenuWidget const*, int)` | MenuState.cpp | 216 |
| `0x2900bc` | `GS3DStuff::forceDespawn(int)` | GS3DStuff.cpp | 204 |
| `0x3139d4` | `Character::rotate(float, float)` | Character.cpp | 204 |
| `0x2bbeb4` | `MiniMap::MiniMap(ASprite*, int, int, int, int)` | MiniMap.cpp | 200 |
| `0x2bbf7c` | `MiniMap::MiniMap(ASprite*, int, int, int, int)` | MiniMap.cpp | 200 |
| `0x310784` | `Character::parkVehicle(glitch::core::vector3d<float> const&, bool)` | Character.cpp | 200 |
| `0x2859f4` | `Application::Application()` | Application.cpp | 192 |
| `0x285ab4` | `Application::Application()` | Application.cpp | 192 |
| `0x296140` | `PostBatchCompilationStep(boost::intrusive_ptr<glitch::scene::CBatchMesh>)` | GS3DStuff.cpp | 172 |
| `0x36714c` | `TouchScreenBase::getDimension() const` | TouchScreenBase.cpp | 168 |
| `0x2d3dac` | `CCustomBatchGridSceneNode::SToProcess::in(int, int, int, int)` | CCustomBatchGridSceneNode.cpp | 152 |
| `0x36753c` | `TouchScreenBase::getTouchIDInitiatedInRegion(glitch::core::rect<float> const&) const` | TouchScreenBase.cpp | 150 |
| `0x3675d4` | `TouchScreenBase::getTouchIDInRegion(glitch::core::rect<float> const&) const` | TouchScreenBase.cpp | 150 |
| `0x3674a8` | `TouchScreenBase::isRegionPressed(glitch::core::rect<float> const&) const` | TouchScreenBase.cpp | 148 |
| `0x32b654` | `Player::addPhotoTarget(LevelObject*)` | Player.cpp | 128 |
| `0x2c31a0` | `OnFootControlHandler::enter(float)` | OnFootControlHandler.cpp | 120 |
| `0x3468e0` | `Vehicle::resetVehicle()` | Vehicle.cpp | 116 |
| `0x2ce5b0` | `StoryManager::addHitTarget(LevelObject*)` | StoryManager.cpp | 98 |
| `0x35db7c` | `Menus::ServiceWeaponShop::ServiceWeaponShop(char const*)` | MenuState.cpp | 88 |
| `0x35dbd4` | `Menus::ServiceWeaponShop::ServiceWeaponShop(char const*)` | MenuState.cpp | 88 |
| `0x35da24` | `Menus::ServiceCarRental::ServiceCarRental(char const*)` | MenuState.cpp | 80 |
| `0x35da74` | `Menus::ServiceCarRental::ServiceCarRental(char const*)` | MenuState.cpp | 80 |
| `0x31dbdc` | `Checkpoint::hide()` | Checkpoint.cpp | 76 |
| `0x2e2ac4` | `TrailMgr::AllocTrail()` | TrailMgr.cpp | 70 |
| `0x281648` | `MyGlitchAlloc(unsigned int, glitch::memory::E_MEMORY_HINT, char const*, int)` | memory.cpp | 24 |
| `0x2bc7ec` | `non-virtual thunk to MiniMap::draw2d() const` | MiniMap.cpp | 20 |
| `0x2c0e04` | `non-virtual thunk to Wheel::draw2d() const` | Wheel.cpp | 20 |

## How they were matched

These functions had been parked as near misses. Each was opened again: the cause of every difference was read from compiler dumps of the
saved source, and only then was a new form compiled, at most six in this visit. The history of each function is in its research note in
this folder. The functions that stay open have their new results in their notes under `nonmatching/`.

Findings that a match proved:

- A test held in a named `bool` that is used twice, and a helper that returns part of a condition, change GCC's branch estimate. The block
  order follows from the estimates.
- An inline null check in front of a call hides that call from the call heuristic and leaves no instruction.
- STLport's growth, `resize` and `erase` have to be written in full. The shape of the inlined library code decides estimates and registers.
- Reload hands out scratch registers in rotation over the blocks in source order, so the order of `switch` cases shows in the registers.
- A constructor's dead store can keep a zero register alive (`CMatrix4() : definitelyIdentityMatrix(false)`).
- Objects that retail keeps in a read-only section, and manager pointers read as constants, need `const` declarations.
- The position of a function in the file matters when GCC compiles it before or after others: jump table order, anchor blocks and the
  costs of the induction variable pass depend on it. Source comments mark the functions that are out of address order for this reason.

`tu-player` and `tu-story-manager` now use `-finline-limit=72`, `tu-custom-file-system` uses `-fstack-protector`, and `tu-cgame-factory`
and `tu-cstream-texture` use `-fno-data-sections`. All their other functions stay exact.

## Totals

The 42 changed units were compiled, linked and compared with retail again. The others are unchanged since batch 25.
`record` verified 7,850/8,016 game functions, 731,366/915,850 code bytes (79.86%) and 256/67,204 data bytes, with no mismatches.
