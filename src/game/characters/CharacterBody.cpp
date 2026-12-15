// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; slot and field names are provisional.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};
}
}

struct b2Vec2 {
    b2Vec2(float x, float y) : x(x), y(y) {}

    float x, y;
};

class b2Body {
public:
    void SetXForm(const b2Vec2& position, float angle);

    unsigned char unknown0[0x40];
    b2Vec2 linearVelocity; // +64
};

class LevelObject;
struct LevelObjectDispatch {
    void* unknown0[31];
    b2Body* (*getBody)(LevelObject*); // +124
};
class LevelObject {
public:
    b2Body* getBody() { return dispatch->getBody(this); }

    const LevelObjectDispatch* dispatch;
};

class Vehicle {
public:
    glitch::core::vector3d<float> getDoorPosition(int door) const;
};

class Character;
struct CharacterDispatch {
    void* unknown0[31];
    b2Body* (*getBody)(const Character*); // +124
    void* unknown128[35];
    LevelObject* (*getVehicle)(const Character*); // +268
};

class Character {
public:
    void teleportShapeToVehicle();
    glitch::core::vector3d<float> getLinearVelocity() const;
    bool isInAVehicle() const;

private:
    b2Body* getBody() const { return dispatch->getBody(this); }
    LevelObject* getVehicle() const { return dispatch->getVehicle(this); }

    const CharacterDispatch* dispatch;
    unsigned char unknown4[0x558 - 0x4];
    Vehicle* vehicle; // +1368
};

void Character::teleportShapeToVehicle()
{
    if (getBody() && getVehicle()) {
        glitch::core::vector3d<float> door = vehicle->getDoorPosition(1);
        getBody()->SetXForm(b2Vec2(door.X / 100.0f, door.Y / 100.0f), 0.0f);
    }
}

glitch::core::vector3d<float> Character::getLinearVelocity() const
{
    if (isInAVehicle()) {
        return glitch::core::vector3d<float>(getVehicle()->getBody()->linearVelocity.x,
                                             getVehicle()->getBody()->linearVelocity.y, 0.0f);
    }
    return glitch::core::vector3d<float>(getBody()->linearVelocity.x,
                                         getBody()->linearVelocity.y, 0.0f);
}
