// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; slot and field names are provisional.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d& operator=(const vector3d& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d& operator+=(const vector3d& other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }

    vector3d operator-(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z);
    }
    vector3d operator+(const vector3d& other) const
    {
        return vector3d(X + other.X, Y + other.Y, Z + other.Z);
    }
    vector3d operator*(T scale) const { return vector3d(X * scale, Y * scale, Z * scale); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }

    T X, Y, Z;
};
}
}

typedef glitch::core::vector3d<float> vector3df;

class LevelObject;
struct LevelObjectDispatch {
    void* unknown0[23];
    vector3df (*getPosition)(LevelObject*); // +92
    void* unknown96[2];
    vector3df (*getForward)(LevelObject*); // +104
};
class LevelObject {
public:
    const LevelObjectDispatch* dispatch;
};

class Character;
struct CharacterDispatch {
    void* unknown0[67];
    LevelObject* (*getVehicle)(Character*); // +268
};

class Character {
public:
    void pitManeuver();

private:
    const CharacterDispatch* dispatch;
    unsigned char unknown4[0x49c - 0x4];
    int maneuver;                   // +0x49c
    unsigned char unknown1184[0x514 - 0x4a0];
    vector3df cutoffPoint;          // +0x514
    unsigned char unknown1312[0x558 - 0x520];
    LevelObject* vehicle;           // +0x558
    unsigned char unknown1372[0x64c - 0x55c];
    Character* target;              // +0x64c
};

void Character::pitManeuver()
{
    LevelObject* targetVehicle = target->dispatch->getVehicle(target);
    vector3df position = targetVehicle->dispatch->getPosition(targetVehicle);
    vector3df forward = targetVehicle->dispatch->getForward(targetVehicle);
    float x = position.X;
    float offset;
    if (maneuver == 2)
        offset = forward.Y * 200.0f;
    else
        offset = forward.Y * -200.0f;
    position.X = x + offset;
    position.Y += forward.X * -200.0f;
    cutoffPoint = position;
    if ((cutoffPoint - vehicle->dispatch->getPosition(vehicle)).getLengthSQ() < 10000.0f)
        maneuver = 0;
}
