// Nonmatching candidate for Character::moveOutOfVehicle(bool) (0x316670).
// Reconstructed from Miami retail assembly. Compile with the class view of
// src/game/characters/CharacterVehicleMoves.cpp (declaration kept there).

void Character::moveOutOfVehicle(bool)
{
    ISceneNode* door;
    if (seat == 2)
        door = getVehicle()->passengerDoor;
    else
        door = getVehicle()->driverDoor;
    reparentNodeAndInheritOrientation(door, sceneNode);
    if ((movementFlags & 0x2000000) && getVehicle())
        getVehicle()->removePassenger(this);
    else
        getVehicle()->setDriver(0);
    dispatch->setInVehicle(this, 0);
    dispatch->setCollidable(this, 1);
    reparentToWorld();
    goToIdle();
    vehicleExitState = 0;
    movementFlags &= ~0x10000u;
    resetCollisions();
}

