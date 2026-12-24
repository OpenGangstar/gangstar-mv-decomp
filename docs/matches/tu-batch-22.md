# TU rollout batch 22

The twenty-second batch after [batch 21](tu-batch-21.md). It adds 12 functions (4,272 bytes) to 9 existing
translation units. The scope, the headers and the verifier are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x362c50` | `Widgets::Volumes::OnEvent(RenderFX::Event&)` | MenuWidget.cpp | 840 |
| `0x2e1ed0` | `Trail::BuildPoint(int, bool)` | Trail.cpp | 776 |
| `0x34d4b8` | `Vehicle::setupSceneNode(int, glitch::scene::ISceneNode*, int, void**)` | Vehicle.cpp | 668 |
| `0x323754` | `MetroManager::MetroPath::updateVelocity(unsigned int const&, unsigned int const&)` | Metro.cpp | 424 |
| `0x311134` | `Character::bindAnimation(CharacterAnimator::AnimationInfo&, glitch::scene::ISceneNode*, bool)` | Character.cpp | 328 |
| `0x346c50` | `Vehicle::getClosestEntryPoint(Character const&)` | Vehicle.cpp | 312 |
| `0x334c20` | `CharacterAnimator::updateMotion(bool, bool, int)` | CharacterAnimator.cpp | 248 |
| `0x35bfc0` | `RenderFX::Event::GetCharacterPath()` | MenuState.cpp | 202 |
| `0x31c45c` | `Character::moveTo(glitch::core::vector3d<float>)` | Character.cpp | 184 |
| `0x2c0534` | `WeaponSelector::drawNumber(int, int&, int, int) const` | WeaponSelector.cpp | 168 |
| `0x2a304c` | `CappingCollisionManager::pairExist(b2Shape*, b2Shape*)` | PhysicAttributes.cpp | 78 |
| `0x362c24` | `SoundManager::play(int, bool, int, bool) [clone .clone.0]` | MenuWidget.cpp | 44 |

The closest near misses were diagnosed again from compiler dumps, without compiling a changed form. The project owner then
allowed one more compile for each of 16 functions with a written proposal. 11 of them match, and a local clone came with
`Widgets::Volumes::OnEvent`. The others are `CCustomBatchGridSceneNode::updateBillboards` (two bytes differ),
`StateMachine::_pushState`, `Character::setAnimation2`, `Menus::Map::Notify` and the `CStreamTexture` constructors. Their notes
are under `nonmatching/`.

## Compiler findings

- An unrelated new call can change what GCC inlines elsewhere in a file, because equal candidates are ordered by their place
  in a heap. `RenderFX::Event::GetCharacterPath` needs `used` on its inline definition for that reason.
- An iterator loop written in the function and the same loop in an inline helper give opposite operand orders in the
  compare (`Character::bindAnimation`).
- `(flags & mask) == mask` in front of a call has a lower branch probability than `flags & mask`, with the same
  instructions. This changes the block order (`Character::moveTo`).
- An empty `case 0` and the order of the cases decide which body is placed before the common exit
  (`CharacterAnimator::updateMotion`).
- Reusing the counter of one loop in the next one saves a register and a copy (`WeaponSelector::drawNumber`).
- The place of a local declaration decides the register of a value that is live across a block (`Trail::BuildPoint`).

## Totals

The 9 changed units were compiled, linked and compared with retail again. The others have not changed since batch
21. `record` verified 7,743/8,016 game functions, 678,704/915,850 code bytes (74.11%) and 256/67,204 data bytes, with no
mismatches.
