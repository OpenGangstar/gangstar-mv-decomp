// Reconstructed from Miami retail assembly.
// Nonmatching candidate; see the .md file next to this source.
// Partial Miami ABI views only; slot and field names are provisional.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    vector3d operator+(const vector3d& other) const
    {
        return vector3d(X + other.X, Y + other.Y, Z + other.Z);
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
    void* unknown96[11];
    float (*getSpeed)(LevelObject*); // +140
    void* unknown144;
    float (*getSpeedLimit)(LevelObject*); // +148
};
class LevelObject {
public:
    const LevelObjectDispatch* dispatch;
};

class GameObjectManager {
public:
    static bool isBoat(LevelObject* object);
};

class FactionsManager {
public:
    static FactionsManager* getInstance();
    bool isHostile(int first, int second);
};

class CameraManager {
public:
    static CameraManager* getInstance();
    void enterMode(int mode, LevelObject* target, float blend, int flags);
};

class PhysicAttributes {
public:
    unsigned char unknown0[8];
    float groundHeight; // +8
};

class Character;
struct CharacterDispatch {
    void* unknown0[11];
    void (*setVehicle)(Character*, LevelObject*); // +44
    void* unknown48[11];
    vector3df (*getPosition)(Character*); // +92
    void* unknown96[29];
    void (*setDrivingState)(Character*, int); // +212
    void* unknown216[14];
    bool (*isInCover)(Character*); // +272
};

class Character {
public:
    void stopDriving();
    void updateCoverFacing();
    bool canDetect(Character* other);

    bool isCurrentPlayer() const;
    void teleportShapeToVehicle();
    vector3df getCoverFacing() const;
    void turnToward(const vector3df& target, bool instant);

private:
    vector3df getPosition() { return dispatch->getPosition(this); }

    const CharacterDispatch* dispatch;
    unsigned char unknown4[0x18 - 0x4];
    PhysicAttributes* physics;      // +24
    unsigned char unknown28[0x3d8 - 0x1c];
    bool coverSide;                 // +984
    unsigned char unknown985[0x3dc - 0x3d9];
    int coverCameraState;           // +988
    unsigned char unknown992[0x558 - 0x3e0];
    LevelObject* vehicle;           // +0x558
    unsigned char unknown1372[0x598 - 0x55c];
    int faction;                    // +0x598
};

void Character::updateCoverFacing()
{
    turnToward(getPosition() + getCoverFacing(), false);
    if (coverCameraState > 1)
        return;
    if (!isCurrentPlayer())
        return;
    if (!dispatch->isInCover(this))
        return;
    if (coverCameraState != 1)
        return;
    CameraManager::getInstance()->enterMode(0, reinterpret_cast<LevelObject*>(this), 0.3f,
        (coverSide ? 1 : 0) + 4);
    ++coverCameraState;
}
