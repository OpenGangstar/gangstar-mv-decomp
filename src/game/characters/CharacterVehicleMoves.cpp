// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; slot and field names are provisional.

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
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }

    T X, Y, Z;
};
}
namespace scene { class ISceneNode; }
}

typedef glitch::core::vector3d<float> vector3df;
using glitch::scene::ISceneNode;

class Character;

class Vehicle {
public:
    void setDriver(Character* driver);
    void removePassenger(Character* passenger);

    unsigned char unknown0[0x150];
    ISceneNode* driverDoor;     // +336
    ISceneNode* passengerDoor;  // +340
};

class LevelObject;
struct LevelObjectDispatch {
    void* unknown0[23];
    vector3df (*getPosition)(LevelObject*); // +92
};
class LevelObject {
public:
    const LevelObjectDispatch* dispatch;
};

struct CharacterDispatch {
    void* unknown0[23];
    vector3df (*getPosition)(Character*); // +92
    void* unknown96[17];
    void (*onDestinationReached)(Character*); // +164
    void* unknown168[24];
    void (*setInVehicle)(Character*, int); // +264
    Vehicle* (*getVehicle)(Character*); // +268
    void* unknown272[19];
    void (*setCollidable)(Character*, int); // +348
};

class Character {
public:
    void moveOutOfVehicle(bool animated);
    bool moveTo(vector3df target);
    void checkDistance(vector3df target);

    void reparentNodeAndInheritOrientation(ISceneNode* parent, ISceneNode* child);
    void reparentToWorld();
    void goToIdle();
    void resetCollisions();
    void turnToward(const vector3df& target, bool instant);

private:
    Vehicle* getVehicle() { return dispatch->getVehicle(this); }
    vector3df getPosition() { return dispatch->getPosition(this); }
    bool isDriving()
    {
        if (movementFlags & 0x400)
            return getVehicle() != 0;
        return false;
    }

    const CharacterDispatch* dispatch;
    unsigned char unknown4[0x10 - 0x4];
    ISceneNode* sceneNode;            // +16
    unsigned char unknown20[0x460 - 0x14];
    int vehicleExitState;             // +0x460
    unsigned char unknown1124[0x520 - 0x464];
    vector3df destination;            // +0x520
    unsigned char unknown1324[0x53c - 0x52c];
    int arrivalRadius;                // +0x53c
    unsigned char unknown1344[0x558 - 0x540];
    LevelObject* vehicle;             // +0x558
    unsigned char unknown1372[0x584 - 0x55c];
    unsigned int movementFlags;       // +0x584
    unsigned char unknown1416[0x648 - 0x588];
    bool closeToDestination;          // +0x648
    unsigned char unknown1609[0x670 - 0x649];
    int seat;                         // +0x670
};

void Character::checkDistance(vector3df target)
{
    vector3df position;
    if ((movementFlags & 0x400) && getVehicle())
        position = vehicle->dispatch->getPosition(vehicle);
    else
        position = getPosition();
    position.Z = 0.0f;
    target.Z = 0.0f;
    bool close = false;
    if ((float)arrivalRadius >= (position - target).getLengthSQ())
        close = true;
    closeToDestination = close;
}
