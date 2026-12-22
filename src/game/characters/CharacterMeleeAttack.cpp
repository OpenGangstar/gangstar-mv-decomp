// Character::meleeAttack(), Miami reconstruction.
// Reconstructed from Miami retail assembly (no WCH counterpart). Partial ABI views only;
// field names describe observed use and are not recovered identities.

extern "C" long lrand48();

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

class CControlManager {
public:
    bool isLocked() const;
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unknown0[0x179bc];
    IrrlichtDevice* device;           // 0x179bc
    unsigned char unknown179c0[0x179e4 - 0x179c0];
    CControlManager* controls;        // 0x179e4
};

class CharacterAnimator {
public:
    bool isCurrentMainAnimation(int animation) const;
    bool isMainAnimationEnded() const;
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

    void meleeAttack();
    bool isCurrentPlayer() const;
    void onCombat();
    int meleeChance() const
    {
        if (meleeCombo <= 0)
            return 2;
        return 8;
    }

    unsigned char unknown4[0x2c - 4];
    CharacterAnimator animator;       // 0x2c
    unsigned char unknown2d[0x430 - 0x2d];
    bool meleeChained;                // 0x430
    int meleeHits;                    // 0x434
    int meleeCombo;                   // 0x438
    unsigned char unknown43c[0x684 - 0x43c];
    int lastCombatTime;               // 0x684
    int lastMeleeTime;                // 0x688
};

static inline int currentTime()
{
    return Application::GetInstance()->device->timer->getTime();
}

void Character::meleeAttack()
{
    if (isMeleeBlocked() || (isCurrentPlayer() && Application::GetInstance()->controls->isLocked())) {
        meleeHits = 0;
        meleeCombo = -1;
        meleeChained = false;
        return;
    }

    const int now = currentTime();
    const int elapsed = now - lastMeleeTime;
    if (!isCurrentPlayer()) {
        const int roll = lrand48() % 100;
        const int chance = meleeChance();
        if ((roll > chance || elapsed > 250) && elapsed <= 999)
            return;
    }

    if (meleeCombo < 0) {
        if (!animator.isCurrentMainAnimation(103) || animator.isMainAnimationEnded()) {
            meleeChained = false;
            meleeCombo = 0;
            meleeHits = 0;
        } else if (meleeHits <= 0) {
            meleeHits++;
        }
    } else {
        meleeChained = elapsed <= 250;
        if (meleeHits <= 0)
            meleeHits++;
    }

    lastMeleeTime = now;
    lastCombatTime = currentTime();
    onCombat();
}
