// Character::setDestinationFromAIDestination(LevelObject*), Miami reconstruction from retail assembly.
// Sets the movement destination from an AI target: a vehicle door (side chosen from the cached
// side, a friendly driver, or the vehicle) or the target's position.
// Partial ABI views only: virtual slots without a known name are placeholders named by slot index.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
};
class quaternion;
} namespace scene { class ISceneNode; } }
typedef glitch::core::vector3d<float> CameraVector;
typedef glitch::core::vector3d<float> Vector3;

class PhysicAttributes;

class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int,void***);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int,glitch::scene::ISceneNode*,int,void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int,int);
    virtual int getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual CameraVector GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual CameraVector GetRight() const;
    virtual CameraVector GetFront() const;
    virtual void SetPosition(const CameraVector& position); // slot 27 (+108)
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void playSound(int sound); // slot 51 (+204)
    virtual void slot52();
    virtual void slot53(int); // slot 53 (+212)
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual int chooseDoor(LevelObject* character); // slot 59 (+236)
    virtual void slot60();
    virtual void onDriverLeft(); // slot 61 (+244)
    virtual void slot62();
    virtual void slot63();
    virtual void slot64();
    virtual void slot65();
    virtual void slot66();
    virtual void slot67();
    virtual void slot68();
    virtual void slot69();
    virtual void slot70();
    virtual void slot71();
    virtual void slot72();
    virtual void slot73();
    virtual void slot74();
    virtual void slot75();
    virtual void slot76();
    virtual void slot77();
    virtual void slot78();
    virtual void slot79();
    virtual void slot80();
    virtual void slot81();
    virtual void slot82();
    virtual void slot83();
    virtual void slot84();
    virtual void slot85();
    virtual void slot86();
    virtual void slot87();
    virtual void slot88();
    virtual void slot89();
    virtual void slot90();
    virtual void slot91();
    virtual void slot92();
    virtual void slot93();
    virtual void slot94();
    virtual void slot95();
    virtual void slot96(int, bool, bool, int); // slot 96 (+384)
    virtual void slot97();
    virtual void playAnimation(int animation, float speed, bool loop, int blend, int priority, bool queued); // slot 98 (+392)

    unsigned char pad_0004[0x10 - 4];
    glitch::scene::ISceneNode* sceneNode;      // 0x10
    unsigned char pad_0014[4];
    PhysicAttributes* physicAttributes;        // 0x18
};

class Character;

class Vehicle : public LevelObject {
public:
    Vector3 getDoorPosition(int side) const;

    unsigned char pad_001c[0x280 - 0x1c];
    Character* driver;                         // 0x280
};

class GameObjectManager {
public:
    static bool isVehicle(const LevelObject* object);
    static bool isCharacter(const LevelObject* object);
};

class FactionsManager {
public:
    static FactionsManager* getInstance();
    bool isFriendly(int faction, int otherFaction);
};

class Character : public LevelObject {
public:
    bool isCurrentPlayer() const;
    void setDestinationFromAIDestination(LevelObject* target);

    unsigned char pad_001c[0x450 - 0x1c];
    bool hasDestination;                       // 0x450
    unsigned char pad_0451[0x514 - 0x451];
    Vector3 destination;                       // 0x514
    unsigned char pad_0520[0x598 - 0x520];
    int faction;                               // 0x598
    unsigned char pad_059c[0x670 - 0x59c];
    int doorSide;                              // 0x670
};

void Character::setDestinationFromAIDestination(LevelObject* target)
{
    if (GameObjectManager::isVehicle(target)) {
        if (!target->sceneNode)
            hasDestination = false;
    } else if (GameObjectManager::isCharacter(target)) {
        if (!target->sceneNode)
            hasDestination = false;
    }
    if (GameObjectManager::isVehicle(target)) {
        Vehicle* vehicle = static_cast<Vehicle*>(target);
        if (doorSide != 1 && doorSide != 2) {
            if (!isCurrentPlayer() && vehicle->driver
                && FactionsManager::getInstance()->isFriendly(faction, vehicle->driver->faction)) {
                doorSide = 2;
            } else {
                doorSide = vehicle->chooseDoor(this);
                if (!doorSide) {
                    hasDestination = false;
                    return;
                }
            }
        }
        Vector3 door = vehicle->getDoorPosition(doorSide);
        destination = door;
        if (door.X == -1.0f && door.Y == -1.0f && door.Z == -1.0f)
            hasDestination = false;
        else
            hasDestination = true;
    } else {
        destination = target->GetPosition();
        hasDestination = true;
    }
}
