// Car::playDriveSfx(unsigned int), Miami reconstruction from retail assembly.
// Player-driven cars only: starts or fades out the two looped driving sounds (299 while moving on
// the ground, 282 while the second drive state is active), plays the landing sound once the car
// touches down after being airborne, and adjusts the engine pitch for gears above 1.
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

class SoundManager {
public:
    static SoundManager* getInstance();
    int isSoundPlaying(int sound);
    void playEx(int sound, const glitch::core::vector3d<float>* position, bool loop, float volume,
                int delay, bool fade, float pitch, void (*callback)());
    void stop(int sound, int channel, float fadeTime);
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop, int flags);

    unsigned char unobserved0[0x27c];
    bool forcePlay;                            // 0x27c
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
    virtual int getLandingSound();             // slot 53 (+212)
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
};

class MarkerInterface {
public:
    virtual void m0();
};

class Player : public MarkerInterface, public Character {
public:
    static Player* s_player;
};

struct VehicleControls {
    bool pressed[272];                         // indexed by control id: 196 accelerate, 268 brake
};

class Vehicle : public LevelObject {
public:
    bool isAirborne() const;
    bool hasAWheelDown() const;
    bool isCompletelyGrounded() const;
    void _adjustEnginePitch(unsigned int gear);

    unsigned char pad_001c[0x64 - 0x1c];
    int driveMode;                             // 0x64
    unsigned char pad_0068[0x88 - 0x68];
    VehicleControls* controls;                 // 0x88
    unsigned char pad_008c[0x180 - 0x8c];
    unsigned int flags;                        // 0x180
    unsigned char pad_0184[0x1a8 - 0x184];
    bool noLandingSound;                       // 0x1a8
    unsigned char pad_01a9[0x224 - 0x1a9];
    bool wasAirborne;                          // 0x224
    unsigned char pad_0225[0x264 - 0x225];
    float speed;                               // 0x264
    unsigned char pad_0268[0x280 - 0x268];
    Character* driver;                         // 0x280
    unsigned char pad_0284[0x390 - 0x284];
    bool driveSoundStopping;                   // 0x390
    bool secondSoundStopping;                  // 0x391
};

class Car : public Vehicle {
public:
    void playDriveSfx(unsigned int gear);
};

void Car::playDriveSfx(unsigned int gear)
{
    if (!(flags & 0x10) || static_cast<Character*>(Player::s_player) != driver)
        return;

    const bool rolling = speed > 0.0f && isCompletelyGrounded();
    int playing = SoundManager::getInstance()->isSoundPlaying(299);
    if (!playing)
        driveSoundStopping = false;
    if (__builtin_expect(rolling, 0)) {
        if (!playing) {
            SoundManager* sound = SoundManager::getInstance();
            sound->forcePlay = true;
            sound->playEx(299, 0, true, 1.0f, 0, true, 1.0f, 0);
            sound->forcePlay = false;
        } else if (wasAirborne && !driveSoundStopping) {
            driveSoundStopping = true;
            SoundManager::getInstance()->stop(299, -1, 500.0f);
        }
    } else if (__builtin_expect(playing != 0, 0) && !driveSoundStopping) {
        driveSoundStopping = true;
        SoundManager::getInstance()->stop(299, -1, 500.0f);
    }

    const bool second = (flags & 2) && (controls->pressed[196] || controls->pressed[268]) && driveMode == 1;
    playing = SoundManager::getInstance()->isSoundPlaying(282);
    if (!playing)
        secondSoundStopping = false;
    if (__builtin_expect(second, 0)) {
        if (!playing) {
            SoundManager* sound = SoundManager::getInstance();
            sound->forcePlay = true;
            sound->playEx(282, 0, true, 1.0f, 0, true, 1.0f, 0);
            sound->forcePlay = false;
        } else if (wasAirborne && !secondSoundStopping) {
            secondSoundStopping = true;
            SoundManager::getInstance()->stop(282, -1, 500.0f);
        }
    } else if (__builtin_expect(playing != 0, 0) && !secondSoundStopping) {
        secondSoundStopping = true;
        SoundManager::getInstance()->stop(282, -1, 500.0f);
    }

    if (isAirborne() && !noLandingSound)
        wasAirborne = true;
    if (wasAirborne && hasAWheelDown()) {
        wasAirborne = false;
        SoundManager* sound = SoundManager::getInstance();
        const int landing = getLandingSound();
        Vector3 position = GetPosition();
        sound->fireAndForget(landing, &position, false, 0);
    }
    if (gear > 1)
        _adjustEnginePitch(gear);
}
