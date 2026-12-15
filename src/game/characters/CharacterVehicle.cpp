// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/Character.cpp:182 (enable, kept in nonmatching/characters), :514 (Stop), :720
// (enterVehicle, kept in nonmatching/characters), :808 (openVehicleDoorFromInside) and :1070 (initInVehicle).
// See src/game/world/WCH-LICENSE.txt. The Miami bodies differ substantially
// and follow the Miami retail assembly; partial Miami ABI views only, slot and
// field names are provisional.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
};
}
namespace scene { class ISceneNode; }
}

class Character;
class Vehicle;
class LevelObject;

struct StopTargetDispatch;
struct StopTarget {
    const StopTargetDispatch* dispatch;
};
struct StopTargetDispatch {
    void* unknown0[41];
    void (*stop)(StopTarget*); // +164
};

// Miami Character vtable slots used here.
struct CharacterDispatch {
    void* unknown0[11];
    void (*attachTo)(Character*, Vehicle*); // +44
    void* unknown48[11];
    glitch::core::vector3d<float> (*GetPosition)(const Character*); // +92
    void* unknown96[10];
    bool (*isDead)(Character*); // +136
    void* unknown140[9];
    void (*init)(Character*); // +176
    void* unknown180[21];
    void (*setVehicle)(Character*, Vehicle*); // +264
    StopTarget* (*getStopTarget)(Character*); // +268
    void* unknown272[16];
    void (*hide)(Character*); // +336
    void* unknown340[2];
    void (*setVisible)(Character*, bool); // +348
    void* unknown352[10];
    void (*setAnimation)(Character*, int animation, float speed, bool, int, int, bool); // +392
};

struct VehicleDispatch {
    void* unknown0[77];
    bool (*hasDoors)(Vehicle*); // +308
};

class PhysicAttributes {
public:
    void SetPhysicInfo(const PhysicAttributes& other, int, int);
    void ResetPlaneGrounds();
};

class LevelObject {
public:
    void Stop();
    void enable();
    bool isEnabled() const;
};

class Vehicle {
public:
    bool isDoorClosed(bool left) const;
    void openDoor(bool left);
    void setDriver(Character* driver);
    glitch::scene::ISceneNode* getNearestDoorDummy(glitch::core::vector3d<float> position);

    const VehicleDispatch* dispatch;
    unsigned char unknown4[0x18 - 0x4];
    PhysicAttributes* physics; // +24
    int unknown28;             // +28
};

class GameObjectManager {
public:
    static bool isBoat(LevelObject* object);
};

class AnimationManager {
public:
    static AnimationManager* getInstance();
    const void* getDrivingAnimList(Character& character, const Vehicle& vehicle) const;
};

class Character {
public:
    void openVehicleDoorFromInside(bool left);
    void initInVehicle(Vehicle* value);
    void enable();
    void Stop();
    void enterVehicle(bool left, bool getIn, bool);

    void openVehicleDoor(bool left);
    void getInVehicle(Vehicle& value);
    void removeCollisions();
    bool isInAVehicle() const;
    bool isInDeepWater() const;
    void reparentNodeAndInheritOrientation(glitch::scene::ISceneNode* parent,
                                           glitch::scene::ISceneNode* node);

private:
    LevelObject* asLevelObject() { return reinterpret_cast<LevelObject*>(this); }

    const CharacterDispatch* dispatch;
    unsigned char unknown4[0x10 - 0x4];
    glitch::scene::ISceneNode* sceneNode;  // +16
    unsigned char unknown20[0x18 - 0x14];
    PhysicAttributes* physics;             // +24
    unsigned char unknown28[0x434 - 0x1c];
    int unknown1076;                       // +1076
    int unknown1080;                       // +1080
    int unknown1084;                       // +1084
    unsigned char unknown1088[0x451 - 0x440];
    bool unknown1105;                      // +1105
    unsigned char unknown1106;
    bool unknown1107;                      // +1107
    unsigned char unknown1108[0x45f - 0x454];
    bool unknown1119;                      // +1119
    int unknown1120;                       // +1120
    unsigned char unknown1124[0x4e0 - 0x464];
    Vehicle* lastVehicle;                  // +1248
    unsigned char unknown1252[0x558 - 0x4e4];
    Vehicle* vehicle;                      // +1368
    unsigned char unknown1372[0x584 - 0x55c];
    unsigned int movementFlags;            // +1412
    unsigned char unknown1416[0x670 - 0x588];
    int unknown1648;                       // +1648
};

namespace {
inline unsigned int withMovementMode(unsigned int flags, unsigned int mode)
{
    // Keep the shifts separate so GCC retains the retail byte-clearing sequence.
    const int upperFlags = static_cast<int>(flags) >> 8;
    const unsigned int preservedFlags = static_cast<unsigned int>(upperFlags) << 8;
    return preservedFlags | mode;
}
}

void Character::openVehicleDoorFromInside(bool left)
{
    dispatch->setVisible(this, false);
    if (vehicle->isDoorClosed(left))
        vehicle->openDoor(left);
}

void Character::initInVehicle(Vehicle* value)
{
    if (value->unknown28)
        lastVehicle = value;
    dispatch->setVehicle(this, value);
    physics->SetPhysicInfo(*value->physics, 0, 0);
    value->setDriver(this);
    removeCollisions();
    dispatch->hide(this);
    movementFlags |= 0x800000;
    dispatch->attachTo(this, value);
    unknown1107 = true;
    unknown1648 = 1;
}

void Character::Stop()
{
    asLevelObject()->Stop();
    movementFlags = withMovementMode(movementFlags, 0);
    if (dispatch->isDead(this) || isInAVehicle()) {
        if (dispatch->getStopTarget(this)) {
            StopTarget* target = dispatch->getStopTarget(this);
            target->dispatch->stop(target);
        }
        return;
    }
    if (!isInDeepWater()) {
        dispatch->setAnimation(this, 83, 1.0f, false, 6, 125, false);
        dispatch->setAnimation(this, 91, 1.0f, false, 6, 125, false);
    } else {
        dispatch->setAnimation(this, 134, 1.0f, false, 6, 125, false);
    }
}
