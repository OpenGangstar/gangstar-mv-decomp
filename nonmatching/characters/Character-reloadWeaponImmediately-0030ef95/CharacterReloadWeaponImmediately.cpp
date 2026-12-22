// Character::reloadWeaponImmediately(), Miami reconstruction.
// Reconstructed from Miami retail assembly (no WCH counterpart). Partial ABI views only;
// virtual slots and field names describe observed use, not recovered identities.

namespace Data { class AnimationSet; }
class WeaponInfos;
class Character;

class Weapon {
public:
    bool hasAmmo(WeaponInfos* infos) const;
    void reload(WeaponInfos* infos);
    void reloadGrenade(WeaponInfos* infos);
    void reloadMolotov(WeaponInfos* infos);
    void playReloadSound(Character* owner);
    bool isGrenade() const;
    int getWeaponType() const;
};

class ITimer {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual int getTime() const;      // slot 4 (+16)
};

class IrrlichtDevice {
public:
    unsigned char unknown0[32];
    ITimer* timer;                    // 0x20
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unknown0[0x179bc];
    IrrlichtDevice* device;           // 0x179bc
};

class AnimationManager {
public:
    static AnimationManager* getInstance();
    int getAnimation(const Data::AnimationSet& set, int animation) const;
};

class CharacterAnimator {
public:
    bool isCurrentMainAnimation(int animation) const;
};

struct ModelNode {
    unsigned char unknown0[0x11c];
    unsigned int flags;               // 0x11c, bit 0: reload animation available
};

class Character {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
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
    virtual void slot51();
    virtual void slot52();
    virtual void slot53();
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void slot61();
    virtual void slot62();
    virtual void slot63();
    virtual void slot64();
    virtual void slot65();
    virtual void slot66();
    virtual void slot67();
    virtual bool isMeleeBlocked();    // slot 68 (+272)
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
    virtual Weapon* getWeapon();      // slot 79 (+316)
    virtual WeaponInfos* getWeaponInfos(); // slot 80 (+320)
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

    void reloadWeaponImmediately();

    unsigned char unknown4[0x10 - 4];
    ModelNode* model;                 // 0x10
    unsigned char unknown14[0x2c - 0x14];
    CharacterAnimator animator;       // 0x2c, shares storage with the Data::AnimationSet view
    unsigned char unknown2d[0x3d5 - 0x2d];
    bool coverRequested;              // 0x3d5
    unsigned char unknown3d6[0x684 - 0x3d6];
    int lastCombatTime;               // 0x684
    unsigned char unknown688[0x6ad - 0x688];
    bool coverPending;                // 0x6ad
};

void Character::reloadWeaponImmediately()
{
    if (!getWeapon()->hasAmmo(getWeaponInfos()))
        return;

    if (model && (model->flags & 1)) {
        if (animator.isCurrentMainAnimation(121))
            return;
    } else {
        getWeapon()->reload(getWeaponInfos());
        getWeapon()->playReloadSound(this);
        return;
    }

    if (getWeapon() && getWeapon()->isGrenade()) {
        getWeapon()->reload(getWeaponInfos());
        if (getWeapon()->getWeaponType() == 12)
            getWeapon()->reloadGrenade(getWeaponInfos());
        else
            getWeapon()->reloadMolotov(getWeaponInfos());
        lastCombatTime = Application::GetInstance()->device->timer->getTime();
    }

    if (AnimationManager::getInstance()->getAnimation(*reinterpret_cast<const Data::AnimationSet*>(&animator), 121) > 0) {
        coverRequested = true;
        playAnimation(121, 1.0f, false, 6, 125, false);
        getWeapon()->playReloadSound(this);
        if (isMeleeBlocked())
            coverPending = true;
    }
}
