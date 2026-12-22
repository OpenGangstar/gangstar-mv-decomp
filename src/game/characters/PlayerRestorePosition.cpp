// Player::restorePosition(), Miami reconstruction from retail assembly.
// Moves the player, or the vehicle it is driving, back to the saved position and reinitialises
// the physics ground triangle. The vehicle is placed 500 units above the saved point.
// Partial ABI views only: virtual slots without a known name are placeholders named by slot index.

extern "C" int printf(const char* format, ...);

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

class PhysicAttributes {
public:
    void Init(unsigned short matID, unsigned short triID, const glitch::core::vector3d<float>& position);
    void ResetPlaneGrounds();
};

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
    virtual void slot96(int, bool, bool, int); // slot 96 (+384)
    virtual void slot97();
    virtual void playAnimation(int animation, float speed, bool loop, int blend, int priority, bool queued); // slot 98 (+392)

    unsigned char pad_0004[0x18 - 4];
    PhysicAttributes* physicAttributes;        // 0x18
};

class Character : public LevelObject {
public:
    bool isInAVehicle() const;

    unsigned char pad_001c[0x584 - 0x1c];
    unsigned int stateFlags;                   // 0x584
};

class PlayerInterface {
public:
    virtual void p0(); virtual void p1(); virtual void p2(); virtual void p3();
    virtual void p4(); virtual void p5(); virtual void p6(); virtual void p7();
    virtual void p8(); virtual void p9(); virtual void p10(); virtual void p11();
    virtual void p12(); virtual void p13(); virtual void p14(); virtual void p15();
    virtual void p16();
    virtual LevelObject* getVehicle();         // slot 17 (+68)
    virtual void p18(); virtual void p19();
    virtual void p20(); virtual void p21(); virtual void p22(); virtual void p23();
    virtual void p24(); virtual void p25(); virtual void p26(); virtual void p27();
    virtual void p28(); virtual void p29(); virtual void p30(); virtual void p31();
    virtual void p32();
    virtual void stopAiming();                 // slot 33 (+132)
    virtual bool isAiming();                   // slot 34 (+136)
};

class Player : public PlayerInterface, public Character {
public:
    void restorePosition();

    unsigned char pad_058c[0x7c8 - 0x58c];
    bool restorePending;                       // 0x7c8
    Vector3 savedPosition;                     // 0x7cc
    unsigned short savedMatID;                 // 0x7d8
    unsigned short savedTriID;                 // 0x7da
};

void Player::restorePosition()
{
    if (!restorePending)
        return;
    printf("restorePosition: (% f, % f, % f)\n", savedPosition.X, savedPosition.Y, savedPosition.Z);
    if (isInAVehicle()) {
        LevelObject* vehicle = getVehicle();
        vehicle->SetPosition(Vector3(savedPosition.X + 0.0f, savedPosition.Y + 0.0f, savedPosition.Z + 500.0f));
        getVehicle()->physicAttributes->Init(savedMatID, savedTriID, getVehicle()->GetPosition());
        getVehicle()->physicAttributes->ResetPlaneGrounds();
    } else {
        SetPosition(savedPosition);
        physicAttributes->Init(savedMatID, savedTriID, GetPosition());
        physicAttributes->ResetPlaneGrounds();
    }
    restorePending = false;
}
