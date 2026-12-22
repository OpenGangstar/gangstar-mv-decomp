// Character::takeCover(), Miami reconstruction.
// Reconstructed from Miami retail assembly (no WCH counterpart). Partial ABI views only;
// virtual slots and field names describe observed use, not recovered identities.

class Weapon;

class AnimationManager {
public:
    static AnimationManager* getInstance();
    void getCombatAnimList(class Character& character, const Weapon& weapon) const;
};

class CharacterAnimator {
public:
    bool isCurrentAnimation(int animation, bool main) const;
    bool isMainAnimationEnded() const;
};

struct CoverMarker { unsigned char unknown0[20]; bool active; };        // +0x14
struct CoverSlot { unsigned char unknown0[144]; CoverMarker* marker; }; // +0x90
struct CoverInfo { unsigned char unknown0[12]; CoverSlot* slot; };      // +0x0c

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
    virtual Weapon* getWeapon();       // slot 79 (+316)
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
    virtual bool isCoverBlocked();     // slot 93 (+372)
    virtual void slot94();
    virtual void slot95();
    virtual void slot96();
    virtual void slot97();
    virtual void playAnimation(int animation, float speed, bool loop, int blend, int priority, bool queued); // slot 98 (+392)

    void takeCover();
    bool isBehindCover() const;
    bool isGoingBehindCover() const;
    void setMoveAnimation(float speed, bool force);
    void setNextAnimation2(int animation, float speed, bool loop, int blend, int priority);

    unsigned char unknown4[0x2c - 4];
    CharacterAnimator animator;        // 0x2c
    unsigned char unknown2d[0x3d4 - 0x2d];
    bool coverEntered;                 // 0x3d4
    bool coverRequested;               // 0x3d5
    bool coverCrouched;                // 0x3d6
    bool coverMoving;                  // 0x3d7
    unsigned char unknown3d8[0x3e0 - 0x3d8];
    int coverDirection;                // 0x3e0
    unsigned char unknown3e4[0x42c - 0x3e4];
    CoverInfo* cover;                  // 0x42c
    unsigned char unknown430[0x456 - 0x430];
    bool coverLeft;                    // 0x456
    bool coverRight;                   // 0x457
    bool coverPeekLeft;                // 0x458
    bool coverPeekRight;               // 0x459
    unsigned char unknown45a[0x484 - 0x45a];
    int movementState;                 // 0x484
    unsigned char unknown488[0x6ab - 0x488];
    bool coverLocked;                  // 0x6ab
    unsigned char unknown6ac;
    bool coverPending;                 // 0x6ad
    unsigned char unknown6ae[0x6f0 - 0x6ae];
    bool coverTransition;              // 0x6f0
};

void Character::takeCover()
{
    if (coverLocked || isCoverBlocked())
        return;

    if (movementState != 2) {
        coverLeft = false;
        coverRight = false;
        coverPeekLeft = false;
        coverPeekRight = false;
        movementState = 2;
        coverEntered = true;
        coverDirection = -1;
        coverMoving = true;
        AnimationManager::getInstance()->getCombatAnimList(*this, *getWeapon());
        setMoveAnimation(0.0f, true);
        cover->slot->marker->active = true;
    }

    if (isBehindCover() || isGoingBehindCover())
        return;

    coverRequested = true;
    coverPending = true;
    if (coverCrouched) {
        if (animator.isCurrentAnimation(127, true)) {
            if (animator.isMainAnimationEnded()) {
                playAnimation(128, 1.0f, false, 6, 125, false);
                setNextAnimation2(84, 1.0f, true, 1, 125);
            }
        } else if (!coverTransition) {
            playAnimation(128, 1.0f, false, 6, 125, false);
            setNextAnimation2(84, 1.0f, true, 1, 125);
        }
    } else {
        if (animator.isCurrentAnimation(127, true)) {
            if (animator.isMainAnimationEnded())
                playAnimation(86, 1.0f, false, 6, 125, false);
        } else {
            playAnimation(86, 1.0f, false, 6, 125, false);
        }
    }
}
