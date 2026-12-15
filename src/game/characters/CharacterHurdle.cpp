// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; slot and field names are provisional.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d operator-(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z);
    }

    T X, Y, Z;
};
}
}

class Character;
struct CharacterDispatch {
    void* unknown0[23];
    glitch::core::vector3d<float> (*GetPosition)(const Character*); // +92
};

class Character {
public:
    void hurdle(glitch::core::vector3d<float> target);
    void turnToward(const glitch::core::vector3d<float>& direction, bool immediate);

private:
    const CharacterDispatch* dispatch;
    unsigned char unknown4[0x455 - 0x4];
    bool hurdling; // +1109
};

void Character::hurdle(glitch::core::vector3d<float> target)
{
    turnToward(dispatch->GetPosition(this) - target, false);
    hurdling = true;
}
