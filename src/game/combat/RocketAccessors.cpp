// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/combat/Rocket.cpp:56 (debug). See src/game/world/WCH-LICENSE.txt.
// getBody reconstructed from Miami retail assembly (not present in WCH).
// The body pointer type is not confirmed; it is kept opaque here.

namespace glitch { namespace video { class IVideoDriver; } }

class PhysicsBody;

class Rocket {
public:
    PhysicsBody* getBody() const;
    void debug(glitch::video::IVideoDriver* driver);

private:
    unsigned char unknown00[0x2c];
    PhysicsBody* body; // +0x2c
};

PhysicsBody* Rocket::getBody() const
{
    return body;
}

void Rocket::debug(glitch::video::IVideoDriver*)
{
}
