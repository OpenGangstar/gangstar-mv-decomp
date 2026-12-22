// Nonmatching candidate for Player::ResetPlayerTest(bool) (0x328974).
// Reconstructed from Miami retail assembly. Compile with the class view of
// src/game/characters/PlayerVehicleExit.cpp (declaration kept there).

void Player::ResetPlayerTest(bool)
{
    characterDispatch->setUpVector(this, glitch::core::vector3d<float>(0.0f, 1.0f, 0.0f));
    playAnimation(83, 1.0f, 0, 6, 125, 0);
    resetCollisions();
}

