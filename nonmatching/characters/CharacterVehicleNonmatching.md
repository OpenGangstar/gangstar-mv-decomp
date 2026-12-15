# Character::enable (0x310e4c, 116 B) and Character::enterVehicle (0x3176fc, 164 B) - nonmatching

Source: `CharacterVehicleNonmatching.cpp`, compiled with the class views of
`src/game/characters/CharacterVehicle.cpp` (unit `character-vehicle` flags).

## enable (3 attempts)
`const bool wasEnabled` gives an eor/shift test (size differs); `const int wasEnabled` gives size 116
and identical control flow. Remaining diff from +0x42: instruction scheduling of the first
vtable +392 call's argument setup (retail: movs r2,#254; movs r1,#83; mov ip,r3; lsls r2; movs r3,#0;
adds r0,r4 - ours moves `adds r0,r4` before `mov ip`). Next: different parameter types for the
+392 slot (e.g. int instead of bool for the 4th/7th args) or a non-virtual wrapper.
Extra externals: LevelObject::isEnabled/enable, PhysicAttributes::ResetPlaneGrounds.

## enterVehicle (4 attempts)
Size 164 matches. Only block placement differs: retail keeps the `getIn` -> getInVehicle block
out of line after the epilogue (reusing r5 = 1368 for `vehicle`), ours places it inline.
Tried: `if (hasDoors && closed) { open; return; } if (getIn) ...`, early-return `if (!getIn)`,
`else if (getIn)`, fully inverted (size grows).
Note: reparentNodeAndInheritOrientation takes (doorDummy, sceneNode) in that order.
Extra externals: GameObjectManager::isBoat, AnimationManager::getInstance/getDrivingAnimList,
Character::getInVehicle/openVehicleDoor/reparentNodeAndInheritOrientation,
Vehicle::getNearestDoorDummy/isDoorClosed.
