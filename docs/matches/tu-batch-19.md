# TU rollout batch 19

The nineteenth batch after [batch 18](tu-batch-18.md). It adds 55 functions (21,100 bytes) to 32 existing
translation units. The scope, the headers and the verifier are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x317fe0` | `Character::useWeapon(bool)` | Character.cpp | 2384 |
| `0x3448e8` | `Moto::step()` | Moto.cpp | 2228 |
| `0x293018` | `GS3DStuff::drawCircle(glitch::core::vector3d<float> const&, float, unsigned int, glitch::video::SColor const&)` | GS3DStuff.cpp | 944 |
| `0x36fd28` | `SoundManager::SoundManager()` | SoundManager.cpp | 912 |
| `0x3701c8` | `SoundManager::SoundManager()` | SoundManager.cpp | 912 |
| `0x2bf210` | `TargetMarker::draw() const` | TargetMarker.cpp | 848 |
| `0x3297a0` | `Player::move(float, float)` | Player.cpp | 656 |
| `0x345b68` | `Vehicle::_adjustEnginePitch(unsigned int)` | Vehicle.cpp | 596 |
| `0x3625c8` | `Widgets::Tutorial::OnEvent(RenderFX::Event&)` | MenuWidget.cpp | 596 |
| `0x321110` | `EnvZoneMgr::Update(int, glitch::core::vector3d<float> const&)` | EnvZone.cpp | 592 |
| `0x3238fc` | `MetroManager::MetroPath::callibrate()` | Metro.cpp | 588 |
| `0x357b90` | `MenuManager::_positionMapOnPoint(glitch::core::vector2d<float>&)` | MenuManager_Map.cpp | 584 |
| `0x364f5c` | `ASprite::Renderer::Renderer(boost::intrusive_ptr<glitch::video::ITexture>)` | ASprite.cpp | 580 |
| `0x3651ec` | `ASprite::Renderer::Renderer(boost::intrusive_ptr<glitch::video::ITexture>)` | ASprite.cpp | 580 |
| `0x32e370` | `SpawnPoint::Load(Structs::SpawnPoint const&)` | SpawnPoint.cpp | 480 |
| `0x313660` | `Character::calculateRotation(float, float)` | Character.cpp | 412 |
| `0x2e4954` | `TaxiSideMission::pickUp(glitch::core::vector3d<float>, int&, float&, int)` | TaxiSideMission.cpp | 404 |
| `0x3583d0` | `MenuManager::initMap()` | MenuManager_Map.cpp | 400 |
| `0x360a88` | `Widgets::Language::OnEvent(RenderFX::Event&)` | MenuWidget.cpp | 344 |
| `0x326424` | `NPC::init()` | NPC.cpp | 332 |
| `0x29f108` | `GameObjectManager::Load(char*)` | GameObjectManager.cpp | 324 |
| `0x2e1834` | `CStreamTextureManager::GetFreeTexture()` | CStreamTextureManager.cpp | 316 |
| `0x3b34d8` | `RenderFX::Load(char const*, gameswf::player_context*)` | menufx.cpp | 312 |
| `0x321360` | `EnvZone::Load(Structs::EnvZone const&)` | EnvZone.cpp | 300 |
| `0x32e72c` | `SpawnZone::Load(Structs::SpawnZone const&)` | SpawnPoint.cpp | 300 |
| `0x36109c` | `Widgets::Controls::OnEvent(RenderFX::Event&)` | MenuWidget.cpp | 296 |
| `0x326c94` | `find_range(std::vector<float, GameAllocator<float> > const&, float const&, unsigned int, unsigned int, unsigned int&, unsigned int&)` | Path.cpp | 258 |
| `0x2c05dc` | `WeaponSelector::drawAmmo() const` | WeaponSelector.cpp | 236 |
| `0x365598` | `ASpriteData::Module::Swap()` | ASpriteData.cpp | 234 |
| `0x2e2354` | `Trail::Update(glitch::core::vector3d<float>&, glitch::core::vector3d<float>&, bool)` | Trail.cpp | 218 |
| `0x3b200c` | `RenderFX::SetColorFilter(gameswf::character*, int, unsigned int)` | menufx.cpp | 204 |
| `0x2b8674` | `AnalogStick::processTouchRelease()` | AnalogStick.cpp | 192 |
| `0x323c6c` | `MetroManager::MetroPath::updatePrePhysics()` | Metro.cpp | 190 |
| `0x316670` | `Character::moveOutOfVehicle(bool)` | Character.cpp | 184 |
| `0x364de0` | `ASprite::Renderer::End()` | ASprite.cpp | 184 |
| `0x2bf9c8` | `VirtualButton::update(double)` | VirtualButton.cpp | 176 |
| `0x3b1f5c` | `GetLocalPosition(gameswf::character*, float, float)` | menufx.cpp | 176 |
| `0x2ccc50` | `AchievementManager::evaluateRule(AchievementManager::AchievementRule&) const` | Achievements.cpp | 172 |
| `0x287778` | `Application::ResumeFromInterrupt()` | Application.cpp | 148 |
| `0x2be198` | `SlideControl::processTouchRelease()` | SlideControl.cpp | 148 |
| `0x30c094` | `dropAllInOne(glitch::scene::ISceneNode*)` | Character.cpp | 142 |
| `0x316460` | `Character::filterSpeed(int)` | Character.cpp | 132 |
| `0x2bb4a0` | `MissionObjective::setMessage(int, int, MenuManager::eText)` | Message.cpp | 120 |
| `0x36392c` | `ASprite::GetAFrame(int, int)` | ASprite.cpp | 114 |
| `0x31ff08` | `ParseSceneNodeList(glitch::scene::ISceneNode&, int&)` | DayTime.cpp | 112 |
| `0x3638d4` | `ASprite::GetAnimDuration(int)` | ASprite.cpp | 88 |
| `0x335e08` | `Boat::getProperty(int) const` | Boat.cpp | 84 |
| `0x2dc554` | `CustomSceneNodeAnimatorSnapShot::computeAnimationValues(unsigned int)` | CustomSceneNodeAnimator.cpp | 80 |
| `0x32beec` | `GetMetatype(int)` | SpawnPoint.cpp | 72 |
| `0x3b33c8` | `RenderFX::SetMember(char const*, char const*, int)` | menufx.cpp | 60 |
| `0x2e639c` | `MissionConditionProtectCar::MissionConditionProtectCar(Vehicle*, int)` | MissionConditionProtectCar.cpp | 48 |
| `0x2e63cc` | `MissionConditionProtectCar::MissionConditionProtectCar(Vehicle*, int)` | MissionConditionProtectCar.cpp | 48 |
| `0x2b8660` | `non-virtual thunk to AnalogStick::processTouchRelease()` | AnalogStick.cpp | 20 |
| `0x2be184` | `non-virtual thunk to SlideControl::processTouchRelease()` | SlideControl.cpp | 20 |
| `0x32978c` | `non-virtual thunk to Player::move(float, float)` | Player.cpp | 20 |

The project owner allowed one more compile for each of 87 functions whose remaining difference had a written diagnosis
and a proposed text. All 87 were compiled once. The table holds the ones that match in their file, with the thunks and
second constructors that came with them. The notes under `nonmatching/` describe the others. Two of the new functions,
`SpawnZone::Load` and `ParseSceneNodeList`, took 7 and 8 attempts, which is over the limit of 6; the project owner
decided to keep them.

Some functions equal retail in the object file but need a small change of the approved text before they can be selected,
for example a WEAK definition or a named string array. They are not counted.

## Compiler findings

- Block order follows the branch probabilities. A test that returns early, a test for a null pointer and a call behind
  a test each change them, so the way a condition is written decides where its block goes.
- Two early returns, one combined condition and a stored `bool` give three different block orders.
- Declaring an inline helper as in the exact functions of the same file (`operator*`, `size()`, `crossProduct`) often
  fixes register differences that no change of the body fixes.
- An array of known bound indexed by the loop variable changes the predicted loop frequency, and with it the register
  priorities.
- A `char` array in a local class view triggers the stack guard and makes the function about 50 bytes larger.

## Totals

The 32 changed units were compiled, linked and compared with retail again. The others have not changed since batch
18. `record` verified 7,700/8,016 game functions, 661,256/915,850 code bytes (72.20%) and 256/67,204 data bytes, with no
mismatches.
