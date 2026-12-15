// Character::throwOutDriver(bool), Miami reconstruction.
// Reconstructed from Miami retail assembly. WCH only references this function by its
// native label (gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/Character.cpp:1811); see src/game/world/WCH-LICENSE.txt.
// Partial ABI views only: virtual slots past GetFront are placeholders named by slot index.

namespace glitch { namespace core {
template<class T> class vector3d { public: T X, Y, Z; };
class quaternion;
} namespace scene { class ISceneNode; } }
typedef glitch::core::vector3d<float> CameraVector;
namespace Data { class AnimationSet; }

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
    virtual void slot27();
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
    virtual void slot53();
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void slot61();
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
    virtual bool hasInsideDoorExit(); // slot 77 (+308)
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
    virtual void slot96();
    virtual void slot97();
    virtual void playAnimation(int animation, float speed, bool loop, int blend, int priority, bool queued); // slot 98 (+392)

    unsigned short objectFlags;      // 0x04
};

class PhysicAttributes {
public:
    void SetPhysicInfo(const PhysicAttributes& other, int, int);
};

class Character;
class Vehicle : public LevelObject {
public:
    void immobilize();
    void openDoorFromInside(bool left);
    unsigned char pad_0006[0x18 - 6];
    PhysicAttributes* physics;       // 0x18
    unsigned char pad_001c[0x144 - 0x1c];
    int animationSetId;              // 0x144
    unsigned char pad_0148[0x280 - 0x148];
    Character* driver;               // 0x280
};

class GameObjectManager {
public:
    static bool isCop(const Character* character);
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    void incrementMayhemPoints(int points);
};

class AnimationManager {
public:
    static AnimationManager* getInstance();
    void getDrivingAnimList(Character& character, const Vehicle& vehicle) const;
    const Data::AnimationSet& getAnimationSet(int id) const;
    void switchAnimation(Data::AnimationSet& set, int animation, const Data::AnimationSet& source, int sourceAnimation) const;
    int getAnimation(const Data::AnimationSet& set, int animation) const;
};

class Character : public LevelObject {
public:
    void throwOutDriver(bool left);
    bool isCurrentPlayer() const;
    bool isSeatedInVehicle() const;
    Data::AnimationSet& animations() { return *reinterpret_cast<Data::AnimationSet*>(animationSet); }
    void setAnimation(int animation)
    {
        if (AnimationManager::getInstance()->getAnimation(animations(), animation) > 0)
            playAnimation(animation, 1.0f, false, 6, 125, false);
    }

    unsigned char pad_0006[0x18 - 6];
    PhysicAttributes* physics;       // 0x18
    void* aiController;              // 0x1c
    unsigned char pad_0020[0x2c - 0x20];
    unsigned char animationSet[4];   // 0x2c, Data::AnimationSet storage
    unsigned char pad_0030[0x558 - 0x30];
    Vehicle* vehicle;                // 0x558
    unsigned char pad_055c[0x584 - 0x55c];
    unsigned int stateFlags;         // 0x584
    unsigned char pad_0588[0x670 - 0x588];
    int ejectSide;                   // 0x670
};

void Character::throwOutDriver(bool left)
{
    if (!vehicle || !vehicle->driver)
        return;

    vehicle->immobilize();
    Character* driver = vehicle->driver;
    physics->SetPhysicInfo(*vehicle->physics, 0, 0);
    if (!driver->isCurrentPlayer()) {
        if (!driver->aiController)
            driver->objectFlags |= 0x80;
        driver->aiSetTarget(this);
        if (GameObjectManager::isCop(driver))
            WantedLevelManager::getInstance()->incrementMayhemPoints(7);
    }

    AnimationManager* manager = AnimationManager::getInstance();
    manager->getDrivingAnimList(*this, *vehicle);
    if (left) {
        manager->switchAnimation(animations(), 160, manager->getAnimationSet(vehicle->animationSetId), 160);
        setAnimation(160);
        driver->ejectSide = 1;
    } else if (vehicle->hasInsideDoorExit() && isSeatedInVehicle()) {
        vehicle->openDoorFromInside(true);
    } else {
        manager->switchAnimation(animations(), 161, manager->getAnimationSet(vehicle->animationSetId), 161);
        setAnimation(161);
        driver->ejectSide = 2;
    }

    driver->stateFlags |= 0x40000000;
    if (GameObjectManager::isCop(this))
        driver->stateFlags |= 0x40000;
    driver->aiSetVehicle(vehicle);
    playSound(16);
}
