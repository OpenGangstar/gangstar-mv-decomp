// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; field names are provisional.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
};
}
}

class LevelObject;
class Vehicle;
class Weapon;
class b2Body;
class AIController;

class GameObjectManager {
public:
    static bool isCritter(LevelObject* object);
};

class Character {
public:
    void updateSceneNode(int elapsed);
    void render();
    void setLockTarget(Character* target);
    void loadAnimationSet(int set);
    void ready(float delay);
    void onRocketLaunched();
    void onGrenadeLaunched();
    void onMolotovLaunched();
    void moveUpdate();
    void stopDrive();
    int getTargetingOffset() const;
    bool hasMeleeToken() const;
    bool hasFinishedEnteringVehicle() const;
    const void* getWeaponInfos() const;
    bool isInSnipingHUD();
    void aiSetSource(LevelObject* source);
    LevelObject* aiGetSource() const;
    void aiSetTarget(LevelObject* target);
    LevelObject* aiGetTarget() const;
    int getSpawnType();
    void setSpawnType(int type);
    Vehicle* getVehicle() const;
    const glitch::core::vector3d<float>& getCameraOffset() const;
    b2Body* getBody() const;
    int getHealth() const;
    Weapon* getWeapon() const;
    void* getSkinMesh();
    AIController* getAIController() const;
    bool isTargetable();
    void setVehicle(Vehicle* value);
    bool isKnockedOut() const;
    bool hasReachedDestination() const;
    bool getAnimationDataBaseID();

private:
    const void* dispatch;
    unsigned short objectFlags;              // +4 (bit 2: targetable)
    unsigned char unknown6[0x2ec - 0x6];
    void* skinMesh;                          // +748
    unsigned char unknown752[0x4d0 - 0x2f0];
    LevelObject* aiSource;                   // +1232
    unsigned char unknown1236[4];
    LevelObject* aiTarget;                   // +1240
    unsigned char unknown1244[0x4e8 - 0x4dc];
    AIController* aiController;              // +1256
    unsigned char unknown1260[0x508 - 0x4ec];
    glitch::core::vector3d<float> cameraOffset; // +1288
    unsigned char unknown1300[0x550 - 0x514];
    b2Body* body;                            // +1360
    unsigned char unknown1364[4];
    Vehicle* vehicle;                        // +1368
    unsigned char unknown1372[0x578 - 0x55c];
    int health;                              // +1400
    unsigned char unknown1404[0x5a8 - 0x57c];
    bool knockedOut;                         // +1448
    unsigned char unknown1449[0x648 - 0x5a9];
    bool destinationReached;                 // +1608
    unsigned char unknown1609[0x650 - 0x649];
    int spawnType;                           // +1616
    unsigned char unknown1620[0x6b0 - 0x654];
    Weapon* weapon;                          // +1712
};

void Character::updateSceneNode(int)
{
}

void Character::render()
{
}

void Character::setLockTarget(Character*)
{
}

void Character::loadAnimationSet(int)
{
}

void Character::ready(float)
{
}

void Character::onRocketLaunched()
{
}

void Character::onGrenadeLaunched()
{
}

void Character::onMolotovLaunched()
{
}

void Character::moveUpdate()
{
}

void Character::stopDrive()
{
}

int Character::getTargetingOffset() const
{
    return 100;
}

bool Character::hasMeleeToken() const
{
    return true;
}

bool Character::hasFinishedEnteringVehicle() const
{
    return true;
}

const void* Character::getWeaponInfos() const
{
    return 0;
}

bool Character::isInSnipingHUD()
{
    return false;
}

void Character::aiSetSource(LevelObject* source)
{
    aiSource = source;
}

LevelObject* Character::aiGetSource() const
{
    return aiSource;
}

void Character::aiSetTarget(LevelObject* target)
{
    aiTarget = target;
}

LevelObject* Character::aiGetTarget() const
{
    return aiTarget;
}

int Character::getSpawnType()
{
    return spawnType;
}

void Character::setSpawnType(int type)
{
    spawnType = type;
}

Vehicle* Character::getVehicle() const
{
    return vehicle;
}

const glitch::core::vector3d<float>& Character::getCameraOffset() const
{
    return cameraOffset;
}

b2Body* Character::getBody() const
{
    return body;
}

int Character::getHealth() const
{
    return health;
}

Weapon* Character::getWeapon() const
{
    return weapon;
}

void* Character::getSkinMesh()
{
    return skinMesh;
}

AIController* Character::getAIController() const
{
    return aiController;
}

bool Character::isTargetable()
{
    return (objectFlags >> 2) & 1;
}

void Character::setVehicle(Vehicle* value)
{
    vehicle = value;
}

bool Character::isKnockedOut() const
{
    return knockedOut;
}

bool Character::hasReachedDestination() const
{
    return destinationReached;
}

bool Character::getAnimationDataBaseID()
{
    return GameObjectManager::isCritter(reinterpret_cast<LevelObject*>(this));
}
