# TU rollout batch 28

The twenty-eighth batch, after [batch 27](tu-batch-27.md). It adds 39 functions (28,002 bytes) to 27 existing translation
units. The scope, the headers and the tools are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x33eeb4` | `Helicopter::UpdatePhysic(float)` | Helicopter.cpp | 4240 |
| `0x293cbc` | `GS3DStuff::update(StateMachine*)` | GS3DStuff.cpp | 2860 |
| `0x334d4c` | `CharacterAnimator::updateAnimation(int)` | CharacterAnimator.cpp | 1560 |
| `0x31783c` | `Character::aim(bool)` | Character.cpp | 1444 |
| `0x334328` | `AnimatorTreeSelector::createTrees(glitch::scene::ISceneNode*, SceneAnimationSet*, bool, bool)` | AnimatorTree.cpp | 1304 |
| `0x33ff44` | `Helicopter::handleRotorCollision(LevelObject*, b2Vec2, b2Shape*)` | Helicopter.cpp | 1176 |
| `0x2933c8` | `GS3DStuff::drawShape(b2Shape*, glitch::video::SColor)` | GS3DStuff.cpp | 1080 |
| `0x2a8dc8` | `intersectRayTriangle(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const*, float&, glitch::core::vector3d<float>&)` | PhysicAttributes.cpp | 1020 |
| `0x31704c` | `Character::meleeHit()` | Character.cpp | 840 |
| `0x371264` | `EventManager::updateEvents(glf::InputManager&)` | EventManager.cpp | 776 |
| `0x287f4c` | `Application::RegisterForDrawingOnHUD(IDrawable*)` | Application.cpp | 744 |
| `0x329aa8` | `Player::Respawn()` | Player.cpp | 728 |
| `0x325a90` | `NPC::debug(glitch::video::IVideoDriver*)` | NPC.cpp | 696 |
| `0x2d5340` | `buildCollisions(CCustomBatchGridSceneNode*, std::queue<void*, std::deque<void*, std::allocator<void*> > >&, glitch::core::aabbox3d<float> const&, bool)` | CCustomBatchGridSceneNode.cpp | 692 |
| `0x370558` | `SoundManager::playEx(int, glitch::core::vector3d<float> const*, bool, float, int, bool, float, void (*)())` | SoundManager.cpp | 680 |
| `0x307c60` | `ScriptManager::setState(ScriptManager::State)` | ScriptManager.cpp | 676 |
| `0x32f300` | `Teleport::Update(int)` | Teleport.cpp | 600 |
| `0x2bd2c8` | `RetroEffect::draw2d() const` | RetroEffect.cpp | 592 |
| `0x2e6c9c` | `MissionConditionStayWithin::evaluate(int)` | MissionConditionStayWithin.cpp | 560 |
| `0x2de524` | `createVertexStreams(unsigned int, unsigned int, unsigned int, vertex*, boost::intrusive_ptr<glitch::video::IBuffer>&)` | CustomSkyBoxSceneNode.cpp | 548 |
| `0x33a06c` | `Car::playDriveSfx(unsigned int)` | Car.cpp | 520 |
| `0x3b2cc0` | `RenderFX::PreloadGlyphs(unsigned short*, int, char const*, int, bool, bool, gameswf::filter const*)` | menufx.cpp | 480 |
| `0x34ca00` | `Vehicle::applyDamage(int, int, LevelObject*)` | Vehicle.cpp | 416 |
| `0x32cb28` | `SpawnZone::HasFreeSlot() const` | SpawnPoint.cpp | 396 |
| `0x358560` | `MenuManager::updateMarkers(int)` | MenuManager_Map.cpp | 392 |
| `0x2b9c78` | `Cash::drawCash(int, int&, int) const` | Cash.cpp | 376 |
| `0x3b3b1c` | `RenderFX::SetFocus(gameswf::character*, int)` | menufx.cpp | 356 |
| `0x2dd2fc` | `SunMoonBillboardSetup(glitch::video::IVideoDriver*, CustomSkyBoxSceneNode*, char const*)` | CustomSkyBoxSceneNode.cpp | 324 |
| `0x325d5c` | `NPC::onEvent(IEvent const*, EventManager const*)` | NPC.cpp | 320 |
| `0x2dc878` | `CustomSceneNodeAnimatorSet::applyAnimationValues(unsigned int)` | CustomSceneNodeAnimator.cpp | 294 |
| `0x2f9ff8` | `ScriptCommands::StoryWaitEscape::hasEscapedFrom(LevelObject const&, int) const` | ScriptCommands.cpp | 264 |
| `0x36f650` | `SoundManager::stop(int, int, float)` | SoundManager.cpp | 216 |
| `0x2ce338` | `StoryManager::updateHitList(bool)` | StoryManager.cpp | 208 |
| `0x32e2bc` | `SpawnPoint::add(SpawnPoint*)` | SpawnPoint.cpp | 180 |
| `0x28e450` | `StateMachine::_pushState(StateBase*)` | StateMachine.cpp | 142 |
| `0x36fb0c` | `SoundManager::stopAllSounds(int)` | SoundManager.cpp | 124 |
| `0x2cea24` | `isCollisionSegment(CCustomBatchGridSceneNode*, void*)` | CCustomBatchGridSceneNode.cpp | 112 |
| `0x349454` | `SoundManager::play3D(int, glitch::core::vector3d<float> const&, bool, bool, int) [clone .clone.1]` | Vehicle.cpp | 46 |
| `0x2bd2b4` | `non-virtual thunk to RetroEffect::draw2d() const` | RetroEffect.cpp | 20 |

## How they were matched

These functions had been parked as near misses. Each was opened again: the cause of every difference was read from compiler dumps of the
saved source, and only then was a new form compiled, at most six in this visit. The history of each function is in its research note in
this folder. The functions that stay open have their new results in their notes under `nonmatching/`.

Findings that a match proved:

- A condition kept in a flag, a condition written in the `if`, and a condition in an inline helper give the same operations and different
  branch estimates. The estimates stay after GCC has removed the extra test.
- An `extern template` declaration keeps an inline member a call until the branches are estimated. It is inlined afterwards.
- An inlined constructor leaves a block boundary, which hides the call behind it from the call estimate.
- Names that GCC frees early are used again later, so a change in one place can swap the operands of a compare in another
  (`GS3DStuff::update`, `intersectRayTriangle`, `Cash::drawCash`).
- The number of declarations in front of a function can change the order of its merged values (`Helicopter::UpdatePhysic`).
- The number in `.clone.N` can show the inline limit of a unit.

## Inferred source

Some source is inferred from the generated code. Nothing in retail proves its names or that it existed. Comments or the research notes mark it:

- `DebugScope` and `FunctionScope`, objects with an empty destructor (`NPC::debug`, `SpawnZone::HasFreeSlot`).
- `traceState`, two calls that disappear (`ScriptManager::setState`).
- `LoopingList::eraseFirst()` (`SoundManager::stopAllSounds`).
- The Box2D matrix helpers in `Helicopter.cpp`. Nothing calls them, but their number of declarations affects `UpdatePhysic`.

`Helicopter.cpp` forces two small helpers inline with `always_inline`. `Teleport::Update` keeps two `__builtin_expect` hints from its earlier
research.

## Compiler flags

- `tu-mission-condition-stay-within`: `-fstack-protector`. Retail guards the text buffer of `evaluate`.
- `tu-retro-effect`: `-finline-limit=60`. Retail keeps the short `setMaterial` overload out of line as a local clone.
- `tu-vehicle`: `-finline-limit=160`. Of eleven limits tried, only this one gives the retail clone name of `play3D` and keeps the other functions exact.
  The original value may differ if our source differs in what is inline.

All other functions of these units stay exact.

## Totals

The 27 changed units were compiled, linked and compared with retail again. The others are unchanged since batch 27.
`record` verified 7,909/8,016 game functions, 768,128/915,850 code bytes (83.87%) and 256/67,204 data bytes, with no mismatches.
