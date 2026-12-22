# Character::moveOutOfVehicle(bool) (0x316670, 180 B) - nonmatching

Source: `CharacterMoveOutOfVehicle.cpp`. Externals: Vehicle::setDriver/removePassenger,
reparentNodeAndInheritOrientation, reparentToWorld, goToIdle, resetCollisions.
All logic and block order match, but ours is 188 B. Retail's `seat == 2` arm
(`movs r3,#170`) branches back into the shared `lsls r3,#1; ldr r1,[r0,r3]` tail. Ours
duplicates those two instructions plus the branch.
Attempts (4): a ternary in the call argument, an if/else on a local, and two passenger-branch
forms (the `(flags & 0x2000000) && getVehicle()` form fixed the block order).
