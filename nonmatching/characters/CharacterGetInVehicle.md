# Character::getInVehicle(Vehicle&) (0x310d44, 264 B) - nonmatching

Source: `CharacterGetInVehicle.cpp`. Externals: Vehicle::isLeftDoor/immobilize,
Character::removeCollisions, FactionsManager::getInstance/isFriendly,
AnimationManager::getInstance/switchAnimation.
The logic and every call/argument sequence match. Two differences remain:
1. Flag test. Retail tests the 0x10000 movement flag with `lsls r0,r1,#15; bmi` (a zero_extract
   pattern). Ours CSEs the 0x10000 constant used by the following `|=` and emits `tst`.
2. Epilogue placement. Retail places the shared epilogue after the left-door play call; ours places
   it after the first null check, which makes ours larger.
Attempts (4): early returns; a 1-bit bitfield (byte access, worse); nested ifs (current);
a `(flags >> 16) & 1` test (same bytes as nested ifs).
