// Player::initDriving(bool), Miami reconstruction.
// Adapted from gangstar-wch 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ai/PlayerTest.cpp:1976 (see src/game/world/WCH-LICENSE.txt).
// Miami lowers the weapon first, drops the target lock, toggles the HUD screen instead of the
// touch-screen camera inputs, and finishes a car theft through stopStealingVehicle.
// Partial ABI views only: virtual slots without a known name are placeholders named by slot index.

namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
};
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
};

class Vehicle;

class Character : public LevelObject {
public:
    void lowerWeapon(bool immediate);

    unsigned char pad_0004[0x584 - 4];
    unsigned int stateFlags;                   // 0x584
};

class PlayerInterface {
public:
    virtual void p0(); virtual void p1(); virtual void p2(); virtual void p3();
    virtual void p4(); virtual void p5(); virtual void p6(); virtual void p7();
    virtual void p8(); virtual void p9(); virtual void p10(); virtual void p11();
    virtual void p12(); virtual void p13(); virtual void p14(); virtual void p15();
    virtual void p16(); virtual void p17(); virtual void p18(); virtual void p19();
    virtual void p20(); virtual void p21(); virtual void p22(); virtual void p23();
    virtual void p24(); virtual void p25(); virtual void p26(); virtual void p27();
    virtual void p28(); virtual void p29(); virtual void p30(); virtual void p31();
    virtual void p32();
    virtual void stopAiming();                 // slot 33 (+132)
    virtual bool isAiming();                   // slot 34 (+136)
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

class CameraManager {
public:
    static CameraManager* getInstance();
    void goBehind(LevelObject* object);
};

class CHudManager {
public:
    void activateScreen();
    void deactivateScreen();
    static CHudManager* s_hudManager;
};

class Player : public PlayerInterface, public Character {
public:
    void initDriving(bool value);
    void _SetTarget(LevelObject* target, bool);
    void delockTarget();
    void justStoleCar(Vehicle* vehicle);
    void stopStealingVehicle();

    unsigned char pad_058c[0x704 - 0x58c];
    LevelObject* targetVehicle;                // 0x704
    unsigned char pad_0708[0x710 - 0x708];
    LevelObject* drivenVehicle;                // 0x710
    unsigned char pad_0714[1];
    bool drivingValue;                         // 0x715
    unsigned char pad_0716[0x79c - 0x716];
    int aimState;                              // 0x79c
};

void Player::initDriving(bool value)
{
    lowerWeapon(true);
    if (aimState == 1)
        aimState = 4;
    if (isAiming())
        stopAiming();
    drivingValue = value;
    if (ScriptManager::getInstance()->isInCinematic() && value)
        return;
    slot96(-1, true, false, 6);
    _SetTarget(0, true);
    delockTarget();
    if (drivenVehicle) {
        if (__builtin_expect(!(stateFlags & 0x10000), 1)) {
            if (__builtin_expect(!ScriptManager::getInstance()->isInCinematic(), 0))
                CHudManager::s_hudManager->activateScreen();
            playAnimation(83, 1.0f, false, 6, 125, false);
            justStoleCar(reinterpret_cast<Vehicle*>(targetVehicle));
            stopStealingVehicle();
        }
    } else {
        aiSetVehicle(targetVehicle);
        slot53(2);
        drivenVehicle = targetVehicle;
        justStoleCar(reinterpret_cast<Vehicle*>(drivenVehicle));
        if (!ScriptManager::getInstance()->isInCinematic()) {
            CameraManager::getInstance()->goBehind(drivenVehicle);
            CHudManager::s_hudManager->deactivateScreen();
        }
    }
}
