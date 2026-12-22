// Nonmatching candidate for Character::moveTo(vector3d) (0x31c45c).
// Reconstructed from Miami retail assembly. Compile with the class view of
// src/game/characters/CharacterVehicleMoves.cpp (declaration and isDriving helper kept there).

bool Character::moveTo(vector3df target)
{
    vector3df position = getPosition();
    position.Z = 0.0f;
    target.Z = 0.0f;
    if (!((float)arrivalRadius >= (position - target).getLengthSQ())) {
        if (isDriving())
            return false;
        turnToward(destination, false);
        return false;
    }
    dispatch->onDestinationReached(this);
    return true;
}

