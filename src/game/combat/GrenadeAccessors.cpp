// Reconstructed from Miami retail assembly. Grenade has no WCH counterpart;
// the shape mirrors Rocket::getBody/debug in the same Miami projectile block.
// The body pointer type is not confirmed; it is kept opaque here.

namespace glitch { namespace video { class IVideoDriver; } }

class PhysicsBody;

class Grenade {
public:
    PhysicsBody* getBody() const;
    void debug(glitch::video::IVideoDriver* driver);

private:
    unsigned char unknown00[0x2c];
    PhysicsBody* body; // +0x2c
};

PhysicsBody* Grenade::getBody() const
{
    return body;
}

void Grenade::debug(glitch::video::IVideoDriver*)
{
}
