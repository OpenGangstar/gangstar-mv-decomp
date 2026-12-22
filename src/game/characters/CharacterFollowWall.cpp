// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; slot names are provisional.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T dotProduct(const vector3d& other) const { return X * other.X + Y * other.Y + Z * other.Z; }

    T X, Y, Z;
};
}
}

typedef glitch::core::vector3d<float> vector3df;

class Character;
struct CharacterDispatch {
    void* unknown0[23];
    vector3df (*getPosition)(Character*); // +92
    void* unknown96[2];
    vector3df (*getForward)(Character*); // +104
};

class Character {
public:
    void followWall(const vector3df& wall);
    void setDestination(const vector3df& destination, int radius);

private:
    const CharacterDispatch* dispatch;
};

void Character::followWall(const vector3df& wall)
{
    vector3df position = dispatch->getPosition(this);
    vector3df forward = dispatch->getForward(this);
    float distance = wall.dotProduct(forward) < 0.0f ? -500.0f : 500.0f;
    setDestination(vector3df(distance * wall.X + position.X, distance * wall.Y + position.Y,
        distance * wall.Z + position.Z), 100);
}
