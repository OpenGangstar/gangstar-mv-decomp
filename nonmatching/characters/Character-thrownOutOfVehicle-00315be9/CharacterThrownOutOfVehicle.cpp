// Character::thrownOutOfVehicle(bool), Miami reconstruction.
// Reconstructed from Miami retail assembly (no WCH counterpart); type views follow
// CharacterEjectFromVehicle.cpp. Partial ABI views only: virtual slots past GetFront are
// placeholders named by slot index.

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
    virtual bool hasLeftEjectAnimation(); // slot 77 (+308)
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

    void showHighlight(int mode);
};

class Character;
class PhysicAttributes {
public:
    void SetPhysicInfo(const PhysicAttributes& other, int a, int b);
};

class Vehicle : public LevelObject {
public:
    int getLeftEjectAnimation();
    void setDriver(Character* driver);
    unsigned char pad_0004[0x18 - 4];
    PhysicAttributes* physics;        // 0x18
    unsigned char pad_001c[0x150 - 0x1c];
    glitch::scene::ISceneNode* leftExitNode;  // 0x150
    glitch::scene::ISceneNode* rightExitNode; // 0x154
    unsigned char pad_0158[0x280 - 0x158];
    LevelObject* driver;              // 0x280
};

struct HighlightModel {
    unsigned char pad_0000[0x11c];
    unsigned int flags;               // 0x11c, bit 0: highlighted
};

class GameObjectManager {
public:
    static bool isBoat(LevelObject* object);
};

class AnimationManager {
public:
    static AnimationManager* getInstance();
    int getAnimation(const Data::AnimationSet& set, int animation) const;
};

class Character : public LevelObject {
public:
    void thrownOutOfVehicle(bool left);
    void reparentToWorld();
    void removeSubAnimation(int layer);
    void reparentNodeAndInheritOrientation(glitch::scene::ISceneNode* parent, glitch::scene::ISceneNode* node);
    bool isInDeepWater() const;
    void finishThrownOutOfVehicle();
    const Data::AnimationSet& animations() const
    {
        return *reinterpret_cast<const Data::AnimationSet*>(animationSet);
    }

    unsigned char pad_0004[0x10 - 4];
    glitch::scene::ISceneNode* sceneNode;     // 0x10
    HighlightModel* highlightModel;           // 0x14
    PhysicAttributes* physics;                // 0x18
    unsigned char pad_001c[0x2c - 0x1c];
    unsigned char animationSet[1];             // 0x2c, Data::AnimationSet storage
    unsigned char pad_002d[0x558 - 0x2d];
    Vehicle* vehicle;                          // 0x558
    unsigned char pad_055c[0x584 - 0x55c];
    unsigned int stateFlags;                   // 0x584
};

void Character::thrownOutOfVehicle(bool left)
{
    if (!vehicle)
        return;

    stateFlags |= 0x10000;
    removeSubAnimation(0);

    int animation;
    if (left) {
        animation = 145;
        if (AnimationManager::getInstance()->getAnimation(animations(), animation) >= 0)
            goto play;
        if (vehicle->hasLeftEjectAnimation()
            && AnimationManager::getInstance()->getAnimation(animations(), vehicle->getLeftEjectAnimation()) >= 0
            && (animation = vehicle->getLeftEjectAnimation()) >= 0)
            goto play;
        reparentNodeAndInheritOrientation(vehicle->leftExitNode, sceneNode);
    } else {
        animation = 146;
        if (AnimationManager::getInstance()->getAnimation(animations(), animation) >= 0)
            goto play;
        reparentNodeAndInheritOrientation(vehicle->rightExitNode, sceneNode);
    }
    if (!isInDeepWater())
        playAnimation(73, 1.0f, false, 6, 125, false);
    else
        playAnimation(134, 1.0f, false, 6, 125, false);
    finishThrownOutOfVehicle();
    goto detach;

play:
    playAnimation(animation, 1.0f, false, 6, 125, false);

detach:
    reparentToWorld();
    glitch::core::CMatrix4<float> transform;
    glitch::core::nativeMatrixCopy(&transform, sceneNode->getRelativeTransformation());
    transform[14] = vehicle->GetPosition().Z;
    if (GameObjectManager::isBoat(vehicle))
        transform[14] += 50.0f;
    sceneNode->setRelativeTransformation(transform);
    physics->SetPhysicInfo(*vehicle->physics, 0, 0);

    if (this == vehicle->driver) {
        if (highlightModel && (highlightModel->flags & 1))
            vehicle->showHighlight(-1);
        vehicle->onDriverLeft();
        vehicle->setDriver(0);
    }
}
