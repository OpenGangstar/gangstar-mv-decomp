// Reconstructed from Miami retail assembly.
// Nonmatching candidate for Character::roundCorner (0x30c770); see the .md file.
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
    void* unknown0[23];
    vector3df (*getPosition)(Character*); // +92
};

class Character {
public:
    void roundCorner(const vector3df& corner);
    void cutoffManeuver();
    void setDestination(const vector3df& destination, int radius);

private:
    const CharacterDispatch* dispatch;
    unsigned char unknown4[0x49c - 0x4];
    int maneuver;                   // +0x49c
    unsigned char unknown1184[0x514 - 0x4a0];
    vector3df cutoffPoint;          // +0x514
    unsigned char unknown1312[0x540 - 0x520];
    vector3df cornerOffset;         // +0x540
    unsigned char unknown1356[0x558 - 0x54c];
    LevelObject* vehicle;           // +0x558
    unsigned char unknown1372[0x64c - 0x55c];
    LevelObject* target;            // +0x64c
};

void Character::roundCorner(const vector3df& corner)
{
    if (cornerOffset.X == 0.0f && cornerOffset.Y == 0.0f && cornerOffset.Z == 0.0f) {
        cornerOffset = corner;
        return;
    }
    cornerOffset += corner;
    vector3df position = dispatch->getPosition(this);
    setDestination(vector3df(cornerOffset.X * 500.0f + position.X, cornerOffset.Y * 500.0f + position.Y,
        cornerOffset.Z * 500.0f + position.Z), 100);
}
