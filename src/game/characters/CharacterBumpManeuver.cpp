// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; field names are provisional.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    T X, Y, Z;
};
}
}

class LevelObject;
struct LevelObjectDispatch {
    void* unknown0[23];
    glitch::core::vector3d<float> (*GetPosition)(const LevelObject*); // +92
};
class LevelObject {
public:
    const LevelObjectDispatch* dispatch;
};

class Character {
public:
    void bumpManeuver();

private:
    const void* dispatch;
    unsigned char unknown4[0x49c - 0x4];
    int maneuver;                              // +1180
    unsigned char unknown1184[0x514 - 0x4a0];
    glitch::core::vector3d<float> destination; // +1300
    unsigned char unknown1312[0x584 - 0x520];
    unsigned int movementFlags;                // +1412
    unsigned char unknown1416[0x64c - 0x588];
    LevelObject* bumpTarget;                   // +1612
};

void Character::bumpManeuver()
{
    destination = bumpTarget->dispatch->GetPosition(bumpTarget);
    if (movementFlags & 0x40)
        maneuver = 4;
}
