// Reconstructed from Miami retail assembly (no WCH counterpart).
// Weapon fields: +0x68 last shot time (ms), +0x7c/+0x80/+0x84 projectile
// slots, +0x88 shoot-sound handle. Application+0x179bc holds the device,
// whose +0x20 timer returns the current time from virtual slot 4.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d& operator=(const vector3d& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
};
class quaternion;
}
namespace scene { class ISceneNode; }
}

typedef glitch::core::vector3d<float> Vector3;

class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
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
    virtual void setProperty(int, int);
    virtual Vector3 getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual Vector3 GetPosition() const; // +92
};


class SoundManager {
public:
    static SoundManager* getInstance();
    int fireAndForget(int sound, const Vector3* position, bool loop, int flags);
};

class Character {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void unknownSlot9();
    virtual void unknownSlot10();
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual void unknownSlot14();
    virtual void unknownSlot15();
    virtual void unknownSlot16();
    virtual void unknownSlot17();
    virtual void unknownSlot18();
    virtual void unknownSlot19();
    virtual void unknownSlot20();
    virtual void unknownSlot21();
    virtual void unknownSlot22();
    virtual void unknownSlot23();
    virtual void unknownSlot24();
    virtual void unknownSlot25();
    virtual void unknownSlot26();
    virtual void unknownSlot27();
    virtual void unknownSlot28();
    virtual void unknownSlot29();
    virtual void unknownSlot30();
    virtual void unknownSlot31();
    virtual void unknownSlot32();
    virtual void unknownSlot33();
    virtual void unknownSlot34();
    virtual void unknownSlot35();
    virtual void unknownSlot36();
    virtual void unknownSlot37();
    virtual void unknownSlot38();
    virtual void unknownSlot39();
    virtual void unknownSlot40();
    virtual void unknownSlot41();
    virtual void unknownSlot42();
    virtual void unknownSlot43();
    virtual void unknownSlot44();
    virtual void unknownSlot45();
    virtual void unknownSlot46();
    virtual void unknownSlot47();
    virtual void unknownSlot48();
    virtual void unknownSlot49();
    virtual void unknownSlot50();
    virtual void unknownSlot51();
    virtual void unknownSlot52();
    virtual void unknownSlot53();
    virtual void unknownSlot54();
    virtual void unknownSlot55();
    virtual void unknownSlot56();
    virtual void unknownSlot57();
    virtual void unknownSlot58();
    virtual void unknownSlot59();
    virtual void unknownSlot60();
    virtual void unknownSlot61();
    virtual void unknownSlot62();
    virtual void unknownSlot63();
    virtual void unknownSlot64();
    virtual void unknownSlot65();
    virtual void unknownSlot66();
    virtual LevelObject* getVehicle();      // +268

    bool isInAVehicle() const;
};

class ITimer {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual unsigned int getTime();         // +16
};

struct Device {
    unsigned char unknown00[0x20];
    ITimer* timer;                          // +0x20
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown00000[0x179bc];
    Device* device;                         // +0x179bc
};

class Weapon : public LevelObject {
public:
    bool isAutomatic() const;
    bool isProjectile() const;
    int getShootfrequency() const;
    int getWeaponType() const;
    void stopShootSound();

    bool isReady(float multiplier);
    void playDrySound(Character* character);

private:
    unsigned char unknown04[0x68 - 0x04];
    unsigned int lastShotTime;              // +0x68
    unsigned char unknown6c[0x7c - 0x6c];
    void* projectile0;                      // +0x7c
    void* projectile1;                      // +0x80
    void* projectile2;                      // +0x84
    int shootSoundHandle;                   // +0x88
};

bool Weapon::isReady(float multiplier)
{
    if (isAutomatic())
        multiplier = 1.0f;
    if (isProjectile() && !projectile0 && !projectile1 && !projectile2)
        return false;
    int frequency = getShootfrequency();
    unsigned int now = Application::GetInstance()->device->timer->getTime();
    float delay = 1000.0f / (static_cast<float>(frequency) * multiplier);
    float elapsed = static_cast<float>(now - lastShotTime);
    return elapsed >= delay;
}

void Weapon::playDrySound(Character* character)
{
    Vector3 position(0.0f, 0.0f, 0.0f);
    if (character && character->isInAVehicle())
        position = character->getVehicle()->GetPosition();
    else
        position = GetPosition();
    if (getWeaponType() == 10 && shootSoundHandle >= 0)
        stopShootSound();
    SoundManager::getInstance()->fireAndForget(260, &position, false, 0);
}
