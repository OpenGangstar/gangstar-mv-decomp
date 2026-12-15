// Character::ejectFromVehicle(bool), Miami reconstruction.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/characters/Character.cpp:760.
// See src/game/world/WCH-LICENSE.txt. Miami inlines the animation and transform steps that WCH
// keeps in helpers; this body is reconstructed from Miami retail assembly.
// Partial ABI views only: virtual slots past GetFront are placeholders named by slot index.

namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
};
template<class T> class CMatrix4 {
public:
    T M[16];
    bool definitelyIdentityMatrix;
    T& operator[](unsigned int index) { definitelyIdentityMatrix = false; return M[index]; }
};
// Native IPA-CP clone of the copy constructor with the constructor-kind argument removed.
void nativeMatrixCopy(CMatrix4<float>* self, const CMatrix4<float>& other)
    __asm__("_ZN6glitch4core8CMatrix4IfEC1ERKS2_NS2_12eConstructorE.clone.2");
class quaternion;
} namespace scene {
class ISceneNode {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13();
    virtual const core::CMatrix4<float>& getRelativeTransformation() const; // slot 14 (+56)
    virtual void setRelativeTransformation(const core::CMatrix4<float>& matrix); // slot 15 (+60)
};
} }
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
    virtual void slot53();
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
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
    virtual void slot96();
    virtual void slot97();
    virtual void playAnimation(int animation, float speed, bool loop, int blend, int priority, bool queued); // slot 98 (+392)
};

class Character;
class Vehicle : public LevelObject {
public:
    int getLeftEjectAnimation();
    int getRightEjectAnimation();
    CameraVector getDoorPosition(int side) const;
    void setDriver(Character* driver);
    unsigned char pad_0004[0x124 - 4];
    bool animationLocked;             // 0x124
    unsigned char pad_0125[0x280 - 0x125];
    LevelObject* driver;              // 0x280
};

class GameObjectManager {
public:
    static bool isHelicopter(LevelObject* object);
    static bool isMoto(LevelObject* object);
    static bool isCar(LevelObject* object);
};

class AnimationManager {
public:
    static AnimationManager* getInstance();
    int getAnimation(const Data::AnimationSet& set, int animation) const;
};

class Character : public LevelObject {
public:
    void ejectFromVehicle(bool left);
    void reparentToWorld();
    void resetCollisions();
    void removeSubAnimation(int layer);

    unsigned char pad_0004[0x10 - 4];
    glitch::scene::ISceneNode* sceneNode;     // 0x10
    unsigned char pad_0014[0x2c - 0x14];
    unsigned char animationSet[1];             // 0x2c, Data::AnimationSet storage
    unsigned char pad_002d[0x453 - 0x2d];
    bool inVehicleTransition;                  // 0x453
    unsigned char pad_0454[0x558 - 0x454];
    Vehicle* vehicle;                          // 0x558
    unsigned char pad_055c[0x584 - 0x55c];
    unsigned int stateFlags;                   // 0x584
};

void Character::ejectFromVehicle(bool left)
{
    if (!vehicle)
        return;

    stateFlags |= 0x20;
    if (GameObjectManager::isMoto(vehicle))
        stateFlags |= 0x80000;
    else if (GameObjectManager::isHelicopter(vehicle))
        stateFlags |= 0x100000;
    reparentToWorld();
    resetCollisions();

    glitch::core::CMatrix4<float> transform;
    glitch::core::nativeMatrixCopy(&transform, sceneNode->getRelativeTransformation());
    transform[14] = vehicle->GetPosition().Z;
    sceneNode->setRelativeTransformation(transform);
    stateFlags &= ~0x800000u;
    inVehicleTransition = false;
    stateFlags |= 0x10000;

    int animation;
    if (left)
        animation = vehicle->getLeftEjectAnimation();
    else
        animation = vehicle->getRightEjectAnimation();
    removeSubAnimation(0);
    if (!vehicle->animationLocked
        && AnimationManager::getInstance()->getAnimation(*reinterpret_cast<const Data::AnimationSet*>(animationSet), animation) > 0) {
        playAnimation(animation, 1.0f, false, 6, 125, false);
        if (GameObjectManager::isCar(vehicle))
            playSound(27);
    } else {
        SetPosition(vehicle->getDoorPosition(left));
        stateFlags &= ~0x20u;
        inVehicleTransition = false;
    }

    if (this != vehicle->driver)
        return;
    vehicle->onDriverLeft();
    vehicle->setDriver(0);
}
