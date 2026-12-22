# Character::teleportToNearestTriangle(unsigned short) (0x316728, 274 B) - nonmatching

Source: `CharacterTeleportNearest.cpp`. Externals: Character::isInAVehicle/goToIdle,
PhysicAttributes::GetRandomDestination/Init/GetHeight, quaternion::rotationFromTo,
quaternion::operator* (0x30be20), __aeabi_fsub.
Same size, same stack layout, same calls. The only difference is the order of the stores that
initialise the quaternion (0,0,0,1) and the up vector (0,0,1) before the scene-node vt+56 call.
Retail writes all of the quaternion, then up.Y and up.Z, then up.X after the node load. Ours
interleaves the two objects.
Attempts (4): up as a temporary (stored after the call); up local after the quaternion (current,
closest); up local before the quaternion (larger); quaternion ctor with body assignments (same
bytes as current).
