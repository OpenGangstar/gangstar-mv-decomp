# Character::thrownOutOfVehicle(bool) — nonmatching

- Target: `_ZN9Character18thrownOutOfVehicleEb`, Miami Thumb 0x315be9, 468 bytes.
- Source: `CharacterThrownOutOfVehicle.cpp`, reconstructed from Miami retail assembly. The type views follow the EXACT `src/game/characters/CharacterEjectFromVehicle.cpp`.
- Externals:
  - The `CMatrix4` copy `.clone.2` at 0x3139c1, through an asm label.
  - `removeSubAnimation`, `reparentToWorld`, `reparentNodeAndInheritOrientation`, `isInDeepWater` and `finishThrownOutOfVehicle`.
  - `AnimationManager::getInstance` and `AnimationManager::getAnimation`.
  - `GameObjectManager::isBoat`.
  - `PhysicAttributes::SetPhysicInfo`.
  - `LevelObject::showHighlight`.
  - `Vehicle::setDriver` and `Vehicle::getLeftEjectAnimation`.
  - fadd.

## Status

The compiled output is 472 bytes against 468. Instruction selection, call sequence and register allocation match through the shared transform tail. Remaining differences are block layout only:

1. Retail places the exit-node reparent and deep-water animation blocks before the "this is the driver" block. GCC 4.4 places the driver block first.
2. Inside the driver block, retail falls through into the `showHighlight(-1)` call (`bpl` skips it). The compiled output moves the call out of line (`bmi`).
3. Retail's left-eject fallback is `subs; blt reparent; b play`. The compiled output adds a third branch.

## Attempts (pool round 2026-12-15, worker audio)

1. Structured `found` flag: 504 bytes.
2. `goto play` / `goto detach` form that mirrors retail's shared play and detach tails: 472 bytes.
3. The animation set computed per call through an inline accessor, not a hoisted reference: fixes r7 hoisting. 472 bytes.
4. `if (this == driver) { ... }` instead of an early return: unchanged.
5. `flags << 31` sign test for the highlight bit: unchanged.
6. Inverted deep-water test: unchanged in size. This is the kept source.

## Next hypothesis

The driver/highlight tail may be an inline helper in the original, for example `Vehicle::releaseDriver(Character*)`, or a shared epilogue reached through `return`. Also try putting the reparent and deep-water sequence in an inline member, so that block ordering follows inline-body placement.
