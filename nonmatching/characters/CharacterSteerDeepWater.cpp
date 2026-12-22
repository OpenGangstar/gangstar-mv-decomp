// Reconstructed from Miami retail assembly.
// Nonmatching candidate; see the .md file next to this source.
// Partial Miami ABI views only; slot and field names are provisional.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
};
}
}

typedef glitch::core::vector3d<float> vector3df;

class PhysicAttributes {
public:
    float GetHeight(const vector3df& position, float range, int flags, bool exact);
};

struct Wheel {
    unsigned char unknown0[0xc];
    vector3df position; // +12
};

class Vehicle;
struct VehicleDispatch {
    void* unknown0[68];
    void (*steer)(Vehicle*, int direction, float amount); // +272
};
class Vehicle {
public:
    void accelerate(float amount);
    Wheel* getWheel(int index);
    void steer(int direction, float amount) { dispatch->steer(this, direction, amount); }

    const VehicleDispatch* dispatch;
};

struct BoundingBox {
    unsigned char unknown0[0x8];
    float minZ;   // +8
    unsigned char unknown12[0x14 - 0xc];
    float maxZ;   // +20
};

class Character;
struct CharacterDispatch {
    void* unknown0[39];
    const BoundingBox* (*getBoundingBox)(Character*); // +156
};

class Character {
public:
    void steerTowardDeepWater();

private:
    float getHeight() { const BoundingBox* box = dispatch->getBoundingBox(this); return box->maxZ - box->minZ; }

    const CharacterDispatch* dispatch;
    unsigned char unknown4[0x18 - 0x4];
    PhysicAttributes* physics;      // +24
    unsigned char unknown28[0x49c - 0x1c];
    int maneuver;                   // +0x49c
    unsigned char unknown1184[0x558 - 0x4a0];
    Vehicle* vehicle;               // +0x558
    unsigned char unknown1372[0x584 - 0x55c];
    unsigned int movementFlags;     // +0x584
};

void Character::steerTowardDeepWater()
{
    Vehicle* car = vehicle;
    if (maneuver != 4)
        car->accelerate(!(movementFlags & 4) ? 0.5f : 1.0f);
    float left = physics->GetHeight(car->getWheel(0)->position, getHeight(), 0, false);
    float right = physics->GetHeight(car->getWheel(1)->position, getHeight(), 0, false);
    if (!(left < right))
        car->steer(1, right / 250.0f + 1.0f);
    else
        car->steer(0, right / 250.0f + 1.0f);
}
