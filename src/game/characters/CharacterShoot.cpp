// Reconstructed from Miami retail assembly (no WCH counterpart).
// Character::shoot fires the current weapon. An NPC first stores the
// distance to its target (+0x64c) at +0x5b4, which the weapon reads at
// +108. A successful shot plays the shooting animation. Every attempt
// records the combat time (+0x688/+0x68c) and calls onCombat.

extern "C" double sqrt(double);

struct Vector3 {
    float X, Y, Z;
    Vector3() : X(0), Y(0), Z(0) {}
    Vector3(float x, float y, float z) : X(x), Y(y), Z(z) {}
    Vector3(const Vector3& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    Vector3 operator-(const Vector3& other) const { return Vector3(X - other.X, Y - other.Y, Z - other.Z); }
    float getLength() const { return (float)sqrt((double)(X * X + Y * Y + Z * Z)); }
};

class Weapon {
public:
    int getWeaponType() const;
    bool isGrenade() const;
    bool shoot(class Character* owner, bool held);
    void startGrenadeTimer();

    unsigned char unknown00[108];
    unsigned int targetDistance;            // +108
};

class LevelObject {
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
    virtual Vector3 getPosition() const;      // +92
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

class GameObjectManager {
public:
    static bool isBoat(LevelObject* object);
    static bool isMoto(LevelObject* object);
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
    virtual Vector3 getPosition() const;      // +92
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
    virtual void unknownSlot67();
    virtual bool isInCover();                 // +272
    virtual void unknownSlot69();
    virtual void unknownSlot70();
    virtual void unknownSlot71();
    virtual void unknownSlot72();
    virtual void unknownSlot73();
    virtual void unknownSlot74();
    virtual void unknownSlot75();
    virtual void unknownSlot76();
    virtual void unknownSlot77();
    virtual void unknownSlot78();
    virtual Weapon* getWeapon();              // +316
    virtual void unknownSlot80();
    virtual void unknownSlot81();
    virtual void unknownSlot82();
    virtual void unknownSlot83();
    virtual void unknownSlot84();
    virtual void unknownSlot85();
    virtual void unknownSlot86();
    virtual void unknownSlot87();
    virtual void unknownSlot88();
    virtual void unknownSlot89();
    virtual void unknownSlot90();
    virtual void unknownSlot91();
    virtual void unknownSlot92();
    virtual void unknownSlot93();
    virtual void unknownSlot94();
    virtual void unknownSlot95();
    virtual void unknownSlot96();
    virtual void unknownSlot97();
    virtual void playAnimation(int animation, float speed, bool loop, int blend, int priority, bool queued); // +392

    void shoot(bool held);
    bool isCurrentPlayer() const;
    bool isInAVehicle() const;
    static void hearGunshot();
    void setNextAnimation2(int animation, float speed, bool loop, int blendIn, int blendOut);
    void onCombat();

    unsigned char unknown004[0x558 - 0x4];
    LevelObject* vehicle;                   // +0x558
    unsigned char unknown55c[0x5b4 - 0x55c];
    unsigned int targetDistance;            // +0x5b4
    unsigned char unknown5b8[0x64c - 0x5b8];
    LevelObject* target;                    // +0x64c
    unsigned char unknown650[0x688 - 0x650];
    unsigned int lastCombatTime;            // +0x688
    unsigned int lastShotTime;              // +0x68c
    unsigned char unknown690[0x6ad - 0x690];
    bool coverShotPending;                  // +0x6ad
};

void Character::shoot(bool held)
{
    if (getWeapon() && getWeapon()->getWeaponType() == 1)
        return;
    if (!getWeapon())
        return;

    if (!isCurrentPlayer() && target)
        targetDistance = (unsigned int)(getPosition() - target->getPosition()).getLength();
    getWeapon()->targetDistance = targetDistance;
    if (getWeapon() && !isCurrentPlayer())
        getWeapon()->startGrenadeTimer();

    if (getWeapon()->shoot(this, held)) {
        if (getWeapon()->getWeaponType() != 15)
            hearGunshot();
        if (!getWeapon()->isGrenade()) {
            if (isInAVehicle() &&
                (GameObjectManager::isBoat(vehicle) || GameObjectManager::isMoto(vehicle))) {
                setNextAnimation2(2, 1.0f, true, 1, 125);
            } else {
                playAnimation(127, 1.0f, false, 6, 125, false);
                setNextAnimation2(1, 1.0f, true, 1, 125);
            }
        }
        if (isInCover())
            coverShotPending = false;
    }
    unsigned int now = Application::GetInstance()->device->timer->getTime();
    lastCombatTime = now;
    lastShotTime = now;
    onCombat();
}
