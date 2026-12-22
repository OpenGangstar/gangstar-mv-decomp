// Nonmatching candidate for Player::SetSpeed (0x32a7a0). Compile with the class view of
// src/game/characters/PlayerMisc.cpp plus `void SetSpeed();` and
// extern "C" float sqrtf(float);

void Player::SetSpeed()
{
    b2Body* body = getBody();
    float x = body->linearVelocity.x;
    float y = body->linearVelocity.y;
    speed = sqrtf(x * x + y * y);
}
