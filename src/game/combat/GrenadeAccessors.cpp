// Reconstructed from Miami retail assembly. Grenade has no WCH counterpart;
// the shape mirrors Rocket::getBody/debug in the same Miami projectile block.
// The body pointer type is not confirmed; it is kept opaque here. Grenade::debug moved to
// the Grenade.cpp TU unit; getBody is retail WEAK with no matched caller there yet.

class PhysicsBody;

class Grenade {
public:
    PhysicsBody* getBody() const;

private:
    unsigned char unknown00[0x2c];
    PhysicsBody* body; // +0x2c
};

PhysicsBody* Grenade::getBody() const
{
    return body;
}
