// Reconstructed from Miami retail assembly (no WCH counterpart).
// Player keeps the locked target at +0x650 and the time of the last
// weapon draw at +0x688. Flags: +0x66a blocks aiming, +0x678 marks
// "lock but do not aim", +0x679 is the manual lock (the target must stay
// visible), and +0x67a is the sticky lock (skips automatic targeting).
// The Character part of Player lives at +4. Player virtual slots used here:
// +20 busy check, +72 current weapon, +136 dead check.

class Weapon {
public:
    bool isMelee() const;
    int getWeaponType() const;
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
    virtual bool isDead() const;              // +136

    bool isVisibleOnScreen();
};

class Character {
public:
    bool isInAVehicle() const;
    LevelObject* getAttackableTarget();
    void aim(bool fromFoot);
    void drawWeapon();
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

class Player {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual int isBusy();                     // +20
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
    virtual Weapon* getWeapon();              // +72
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
    virtual bool isDead() const;              // +136

    void lockTarget(LevelObject* target, bool manual);
    void delockTarget();
    void updateLockTarget();

private:
    Character character;                    // +0x004
    unsigned char unknown005[0x650 - 0x005];
    LevelObject* lockedTarget;              // +0x650
    unsigned char unknown654[0x66a - 0x654];
    bool aimBlocked;                        // +0x66a
    unsigned char unknown66b[0x678 - 0x66b];
    bool lockWithoutAim;                    // +0x678
    bool manualLock;                        // +0x679
    bool stickyLock;                        // +0x67a
    unsigned char unknown67b[0x688 - 0x67b];
    unsigned int weaponDrawTime;            // +0x688
};

void Player::updateLockTarget()
{
    Application::GetInstance();
    if (!stickyLock) {
        LevelObject* target = character.getAttackableTarget();
        if (!target)
            delockTarget();
        else if (target != lockedTarget)
            lockTarget(target, false);
        if (!stickyLock && !manualLock) {
            if (!isBusy() && !character.isInAVehicle() && weaponDrawTime &&
                !getWeapon()->isMelee() && getWeapon()->getWeaponType() != 15)
                character.aim(true);
            else
                lockWithoutAim = true;
            return;
        }
    }
    if (!lockedTarget || lockedTarget->isDead() ||
        (manualLock && !lockedTarget->isVisibleOnScreen())) {
        delockTarget();
        return;
    }
    if (isDead())
        return;
    if (aimBlocked)
        return;
    if (!weaponDrawTime) {
        character.drawWeapon();
        weaponDrawTime = Application::GetInstance()->device->timer->getTime();
        return;
    }
    if (getWeapon()->isMelee())
        return;
    if (getWeapon()->getWeaponType() == 15)
        return;
    character.aim(!(character.isInAVehicle() || isBusy()));
}
