// Character::lowerWeapon(bool), Miami reconstruction.
// Reconstructed from Miami retail assembly (no WCH counterpart). Partial ABI views only;
// virtual slots and field names describe observed use, not recovered identities.

class Vehicle;

class LevelObject {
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
    virtual Vehicle* getVehicle();     // slot 67 (+268)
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
    virtual void slot96();
    virtual void slot97();
    virtual void playAnimation(int animation, float speed, bool loop, int blend, int priority, bool queued); // slot 98 (+392)
};

class Vehicle : public LevelObject {
public:
    bool isStopped() const;
};

class GameObjectManager {
public:
    static bool isMoto(LevelObject* object);
    static bool isBoat(LevelObject* object);
};

class AnimationManager {
public:
    static bool isFullAnimation(int animation);
};

class CharacterAnimator {
public:
    bool isCurrentSubAnimation(int animation) const;
};

class Character : public LevelObject {
public:
    void lowerWeapon(bool resetCombat);
    bool isInAVehicle() const;
    bool isInDeepWater() const;
    void removeSubAnimation(int layer);
    void updateSubAnimation();
    void playFullAnimation(int animation) { playAnimation(animation, 1.0f, false, 6, 125, false); }

    unsigned char unknown4[0x2c - 4];
    CharacterAnimator animator;        // 0x2c
    unsigned char unknown2d[0x33c - 0x2d];
    int currentAnimation;              // 0x33c
    unsigned char unknown340[0x4a8 - 0x340];
    bool aiming;                       // 0x4a8
    bool weaponRaised;                 // 0x4a9
    unsigned char unknown4aa[0x584 - 0x4aa];
    unsigned int stateFlags;           // 0x584
    unsigned char unknown588[0x684 - 0x588];
    int lastCombatTime;                // 0x684
    unsigned char unknown688[0x690 - 0x688];
    int aimTime;                       // 0x690
};

void Character::lowerWeapon(bool resetCombat)
{
    if (AnimationManager::isFullAnimation(currentAnimation)) {
        // Bit 16 is tested through the sign of a shifted copy, as retail does.
        if (isInAVehicle() || (static_cast<int>(stateFlags << 15) < 0)) {
            if (GameObjectManager::isMoto(getVehicle()) || GameObjectManager::isBoat(getVehicle())) {
                if (getVehicle()->isStopped())
                    playFullAnimation(159);
                else
                    playFullAnimation(156);
            }
        } else if (isInDeepWater()) {
            playFullAnimation(134);
        } else {
            playFullAnimation(83);
        }
    } else if (!animator.isCurrentSubAnimation(121)) {
        removeSubAnimation(125);
    }

    updateSubAnimation();
    aimTime = 0;
    aiming = false;
    weaponRaised = false;
    if (resetCombat)
        lastCombatTime = 0;
}
