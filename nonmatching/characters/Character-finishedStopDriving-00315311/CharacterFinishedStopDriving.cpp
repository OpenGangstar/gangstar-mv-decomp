// Character::finishedStopDriving(), Miami reconstruction from retail assembly.
// No West Coast Hustle counterpart was found; the views follow CharacterEjectFromVehicle.cpp.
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
    virtual bool slot31(); // slot 31 (+124)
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
    virtual void slot66(int); // slot 66 (+264)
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

class Character;
class Vehicle : public LevelObject {
public:
    void removePassenger(Character* passenger);
    void mobilize();
    unsigned char pad_0004[0x124 - 4];
    bool animationLocked;             // 0x124
    unsigned char pad_0125[0x3fb - 0x125];
    bool immobilized;                 // 0x3fb
};

class Character : public LevelObject {
public:
    void finishedStopDriving();
    bool isCurrentPlayer() const;
    void reparentToWorld();
    void resetCollisions();

    unsigned char pad_0004[0x460 - 4];
    unsigned int vehicleFlags;                 // 0x460
    unsigned char pad_0464[0x558 - 0x464];
    Vehicle* vehicle;                          // 0x558
    unsigned char pad_055c[0x584 - 0x55c];
    unsigned int stateFlags;                   // 0x584
    unsigned char pad_0588[0x679 - 0x588];
    bool stoppedDriving;                       // 0x679
};

void Character::finishedStopDriving()
{
    stoppedDriving = true;
    if (isCurrentPlayer() && getVehicle() && getVehicle()->GetMetatype() == 62)
        WeaponManager::s_weaponManager->lockWeapon(4, Player::s_player->getWeaponInfos());
    if (__builtin_expect((stateFlags & 0x2000000) != 0, 0)) {
        vehicle->removePassenger(this);
        stateFlags &= ~0x2000000u;
    }
    stateFlags &= ~0x800400u;
    if (__builtin_expect((stateFlags & 0x40000000) != 0, 0))
        stateFlags &= ~0x40000000u;
    resetCollisions();
    if (vehicle && __builtin_expect(vehicle->slot31(), 1) && vehicle->immobilized)
        vehicle->mobilize();
    const bool animationLocked = vehicle->animationLocked;
    slot66(0);
    aiSetVehicle(0);
    vehicleFlags &= ~12u;
    reparentToWorld();
    stateFlags &= ~0x10000u;
    if (animationLocked)
        playAnimation(134, 1.0f, false, 6, 125, false);
}
