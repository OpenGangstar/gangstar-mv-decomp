// Character::getOutOfVehicle(bool, bool), Miami reconstruction.
// Adapted from gangstar-wch 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/Character.cpp:734 (see src/game/world/WCH-LICENSE.txt).
// Miami reparents the character to the vehicle door node and plays the exit animation directly
// instead of calling positionInVehicle and setAnimation.
// Partial ABI views only: virtual slots without a known name are placeholders named by slot index.

namespace glitch { namespace core {
template<class T> class vector3d {
public:
    int GetMetatype();
    T X, Y, Z;
};
template<class T> class CMatrix4 {
public:
    int GetMetatype();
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
    int GetMetatype();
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
    virtual int getLeftExitAnimation(); // slot 65 (+260)
    virtual int getRightExitAnimation(); // slot 66 (+264)
    virtual LevelObject* getVehicle(); // slot 67 (+268)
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
    virtual void show(bool); // slot 87 (+348)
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


class PhysicAttributes {
public:
    void SetPhysicInfo(const PhysicAttributes& other, int, int);
};

class WeaponInfos;
class WeaponManager {
public:
    void lockWeapon(int weapon, WeaponInfos& infos);
    static WeaponManager* s_weaponManager;
};

class Player {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual WeaponInfos& getWeaponInfos(); // slot 36 (+144)
    static Player* s_player;
};

struct HighlightView {
    unsigned char pad_0000[0x11c];
    unsigned int flags;                        // 0x11c
};

class Character;
class Vehicle : public LevelObject {
public:
    void immobilize();
    void removePassenger(Character* passenger);
    void setDriver(Character* driver);
    void showHighlight(int value) __asm__("_ZN11LevelObject13showHighlightEi");
    unsigned char pad_0004[0x18 - 4];
    PhysicAttributes* physics;        // 0x18
    unsigned char pad_001c[0x14c - 0x1c];
    float doorAnimationScale;         // 0x14c
    glitch::scene::ISceneNode* leftDoorNode;  // 0x150
    glitch::scene::ISceneNode* rightDoorNode; // 0x154
    unsigned char pad_0158[0x280 - 0x158];
    LevelObject* driver;              // 0x280
};

class Character : public LevelObject {
public:
    void getOutOfVehicle(bool left, bool animate);
    bool isCurrentPlayer() const;
    void reparentToWorld();
    void removeSubAnimation(int layer);
    void reparentNodeAndInheritOrientation(glitch::scene::ISceneNode* parent, glitch::scene::ISceneNode* node);

    unsigned char pad_0004[0x10 - 4];
    glitch::scene::ISceneNode* sceneNode;      // 0x10
    HighlightView* highlight;                  // 0x14
    PhysicAttributes* physics;                 // 0x18
    unsigned char pad_001c[0x453 - 0x1c];
    bool inVehicleTransition;                  // 0x453
    unsigned char pad_0454[0x558 - 0x454];
    Vehicle* vehicle;                          // 0x558
    unsigned char pad_055c[0x584 - 0x55c];
    unsigned int stateFlags;                   // 0x584
    unsigned char pad_0588[0x649 - 0x588];
    bool exitingVehicle;                       // 0x649
};

void Character::getOutOfVehicle(bool left, bool animate)
{
    if (!vehicle)
        return;

    if (highlight && (highlight->flags & 1))
        vehicle->showHighlight(-1);
    stateFlags |= 0x10000;
    vehicle->immobilize();
    exitingVehicle = true;
    if (stateFlags & 0x2000000) {
        vehicle->removePassenger(this);
        stateFlags &= ~0x2000000u;
    }
    stateFlags &= ~0x400u;
    if (isCurrentPlayer() && getVehicle() && getVehicle()->GetMetatype() == 62)
        WeaponManager::s_weaponManager->lockWeapon(4, Player::s_player->getWeaponInfos());
    if (vehicle->physics)
        physics->SetPhysicInfo(*vehicle->physics, 0, 0);
    show(false);
    removeSubAnimation(0);

    int animation;
    if (left) {
        animation = vehicle->getLeftExitAnimation();
        reparentNodeAndInheritOrientation(vehicle->leftDoorNode, sceneNode);
    } else {
        animation = vehicle->getRightExitAnimation();
        reparentNodeAndInheritOrientation(vehicle->rightDoorNode, sceneNode);
    }
    if (animate && animation != -1) {
        playAnimation(animation, vehicle->doorAnimationScale, false, 0, 0, false);
    } else {
        reparentToWorld();
        inVehicleTransition = false;
        playAnimation(83, 1.0f, false, 6, 125, false);
        playAnimation(91, 1.0f, false, 6, 125, false);
    }

    if (vehicle->driver == this) {
        vehicle->onDriverLeft();
        vehicle->setDriver(0);
    }
}
