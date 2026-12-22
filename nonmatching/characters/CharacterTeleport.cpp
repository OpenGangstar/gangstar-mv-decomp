// Reconstructed from Miami retail assembly.
// Nonmatching candidate; see the .md file next to this source.
// Partial Miami ABI views only; slot and field names are provisional.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};
class quaternion;
}
namespace scene {
class ISceneNode;
struct ISceneNodeDispatch {
    void* unknown0[39];
    void (*setRotation)(ISceneNode*, const core::quaternion&); // +156
};
class ISceneNode {
public:
    const ISceneNodeDispatch* dispatch;
};
}
}

typedef glitch::core::vector3d<float> vector3df;

class LevelObject;
struct LevelObjectDispatch {
    void* unknown0[21];
    unsigned short (*getRoomId)(const LevelObject*); // +84
    unsigned short (*getTriangleId)(const LevelObject*); // +88
    vector3df (*getPosition)(const LevelObject*); // +92
    const glitch::core::quaternion& (*getRotation)(const LevelObject*); // +96
};
class LevelObject {
public:
    const LevelObjectDispatch* dispatch;
};

class PhysicAttributes {
public:
    void Init(unsigned short room, unsigned short triangle, const vector3df& position);
};

class Weapon {
public:
    void show();
};

class CControlManager {
public:
    void exitVehicle(bool animated);
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179e4];
    CControlManager* controlManager; // +0x179e4
};

class Vehicle;
struct VehicleDispatch {
    void* unknown0[41];
    void (*stop)(Vehicle*); // +164
};
class Vehicle {
public:
    void stop() { dispatch->stop(this); }

    const VehicleDispatch* dispatch;
};

class Character;
struct CharacterDispatch {
    void* unknown0[23];
    vector3df (*getPosition)(Character*); // +92
    void* unknown96[3];
    void (*setPosition)(Character*, const vector3df&); // +108
    void* unknown112[38];
    void (*setInVehicle)(Character*, int); // +264
    Vehicle* (*getVehicle)(Character*); // +268
    void* unknown272[11];
    Weapon* (*getWeapon)(Character*); // +316
    void* unknown320[18];
    void (*playAnimation)(Character*, int anim, float speed, bool loop, int blendIn, int blendOut,
        void* callback); // +392
};

class Character {
public:
    bool isInAVehicle() const;
    void teleportTo(const LevelObject* object);

private:
    Vehicle* getVehicle() { return dispatch->getVehicle(this); }
    void playAnimation(int anim, float speed, bool loop, int blendIn, int blendOut, void* callback)
    {
        dispatch->playAnimation(this, anim, speed, loop, blendIn, blendOut, callback);
    }

    const CharacterDispatch* dispatch;
    unsigned char unknown4[0x10 - 0x4];
    glitch::scene::ISceneNode* sceneNode; // +16
    unsigned char unknown20[0x18 - 0x14];
    PhysicAttributes* physics;            // +24
};

void Character::teleportTo(const LevelObject* object)
{
    if (isInAVehicle()) {
        if (getVehicle())
            getVehicle()->stop();
        playAnimation(83, 1.0f, false, 6, 125, 0);
        CControlManager* controls = Application::GetInstance()->controlManager;
        controls->exitVehicle(!ScriptManager::getInstance()->isInCinematic());
        dispatch->getWeapon(this)->show();
        dispatch->setInVehicle(this, 0);
    }
    sceneNode->dispatch->setRotation(sceneNode, object->dispatch->getRotation(object));
    dispatch->setPosition(this, object->dispatch->getPosition(object));
    PhysicAttributes* attributes = physics;
    unsigned short room = object->dispatch->getRoomId(object);
    unsigned short triangle = object->dispatch->getTriangleId(object);
    attributes->Init(room, triangle, dispatch->getPosition(this));
}
