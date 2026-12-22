// Reconstructed from Miami retail assembly (no WCH counterpart).
// Character::reloadWeapon reloads the current weapon. A character whose
// scene object is hidden (+16 -> +284 bit 0 clear) reloads instantly.
// Otherwise thrown weapons refill right away, a sniping player leaves the
// scope, and everyone else plays the reload animation (121).

class WeaponInfos;

class Weapon {
public:
    bool isGrenade() const;
    int getWeaponType() const;
    void reload(WeaponInfos* infos);
    void reloadGrenade(WeaponInfos* infos);
    void reloadMolotov(WeaponInfos* infos);
    void playReloadSound(class Character* owner);
};

namespace Data {
class AnimationSet {
public:
    unsigned char unknown00[1];
};
}

class AnimationManager {
public:
    static AnimationManager* getInstance();
    int getAnimation(const Data::AnimationSet& set, int animation) const;
};

class CharacterAnimator : public Data::AnimationSet {
public:
    bool isCurrentMainAnimation(int animation) const;
    bool isMainAnimationEnded() const;
    bool isSubAnimationEnded() const;
};

class SceneObject {
public:
    virtual void unknownSlot0();

    unsigned char unknown004[284 - 4];
    unsigned int flags;                     // +284: bit 0 visible
};

class CControlManager {
public:
    void exitSniping(bool immediate, bool restore);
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
    unsigned char unknown179c0[0x179e4 - 0x179c0];
    CControlManager* controlManager;        // +0x179e4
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
    virtual WeaponInfos* getWeaponInfos();    // +320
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
    virtual bool isSniping();                 // +372
    virtual void unknownSlot94();
    virtual void unknownSlot95();
    virtual void unknownSlot96();
    virtual void unknownSlot97();
    virtual void playAnimation(int animation, float speed, bool loop, int blend, int priority, bool queued); // +392

    void reloadWeapon();
    bool isInAVehicle() const;
    bool isBehindCover() const;

    unsigned char unknown004[0x10 - 0x4];
    SceneObject* sceneObject;               // +0x010
    unsigned char unknown014[0x2c - 0x14];
    CharacterAnimator animator;             // +0x02c
    unsigned char unknown02d[0x3d5 - 0x2d];
    bool reloading;                         // +0x3d5
    unsigned char unknown3d6[0x684 - 0x3d6];
    unsigned int throwReloadTime;           // +0x684
    unsigned char unknown688[0x6ad - 0x688];
    bool coverShotPending;                  // +0x6ad
};

void Character::reloadWeapon()
{
    if (!sceneObject || !(sceneObject->flags & 1)) {
        getWeapon()->reload(getWeaponInfos());
        getWeapon()->playReloadSound(this);
        return;
    }
    if (animator.isCurrentMainAnimation(121))
        return;
    if (isInAVehicle() && getWeapon()) {
        getWeapon()->reload(getWeaponInfos());
        return;
    }
    if (getWeapon() && getWeapon()->isGrenade()) {
        getWeapon()->reload(getWeaponInfos());
        if (getWeapon()->getWeaponType() != 12)
            getWeapon()->reloadMolotov(getWeaponInfos());
        else
            getWeapon()->reloadGrenade(getWeaponInfos());
        throwReloadTime = Application::GetInstance()->device->timer->getTime();
    }
    if (isInCover() && !isBehindCover() && !animator.isMainAnimationEnded() &&
        (getWeapon()->getWeaponType() != 14 || getWeapon()->getWeaponType() != 15))
        return;
    if (isInCover() || animator.isSubAnimationEnded()) {
        if (isSniping()) {
            Application::GetInstance()->controlManager->exitSniping(true, false);
        } else if (AnimationManager::getInstance()->getAnimation(animator, 121) > 0) {
            reloading = true;
            playAnimation(121, 1.0f, false, 6, 125, false);
            getWeapon()->playReloadSound(this);
            if (isInCover())
                coverShotPending = true;
        }
    }
}
