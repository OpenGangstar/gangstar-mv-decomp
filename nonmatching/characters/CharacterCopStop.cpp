// Reconstructed from Miami retail assembly.
// Nonmatching candidate; see the .md file next to this source.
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

    vector3d operator-(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z);
    }
    T dotProduct(const vector3d& other) const { return X * other.X + Y * other.Y + Z * other.Z; }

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
    vector3df getPosition() { return dispatch->getPosition(this); }
    vector3df getForward() { return dispatch->getForward(this); }

    const LevelObjectDispatch* dispatch;
};

class Vehicle;
struct VehicleDispatch {
    void* unknown0[35];
    float (*getSpeed)(Vehicle*); // +140
    void* unknown144[32];
    void (*accelerate)(Vehicle*, int, float); // +272
};
class Vehicle {
public:
    void brake(float amount);

    const VehicleDispatch* dispatch;
};

class Character;
struct CharacterDispatch {
    void* unknown0[67];
    Vehicle* (*getVehicle)(Character*); // +268
};

class Character {
public:
    void copStop();

private:
    const CharacterDispatch* dispatch;
    unsigned char unknown4[0x49c - 0x4];
    int maneuver;                   // +0x49c
    unsigned char unknown1184[0x4ab - 0x4a0];
    bool stopped;                   // +0x4ab
    unsigned char unknown1196[0x558 - 0x4ac];
    LevelObject* vehicle;           // +0x558
    unsigned char unknown1372[0x64c - 0x55c];
    LevelObject* target;            // +0x64c
};

void Character::copStop()
{
    Vehicle* car = dispatch->getVehicle(this);
    car->brake(1.0f);
    vector3df targetPosition = target->getPosition();
    vector3df position = vehicle->getPosition();
    vector3df direction = targetPosition - position;
    if (car->dispatch->getSpeed(car) <= 0.0f || direction.dotProduct(vehicle->getForward()) <= 0.0f) {
        stopped = true;
        maneuver = 0;
    } else {
        car->dispatch->accelerate(car, 1, 1.0f);
    }
}
