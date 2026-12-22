// Reconstructed from Miami retail assembly (no WCH counterpart).
// Character::move(direction, speed) applies one frame of movement input.
// A zero speed stops the character: the moving bit (+0x584 bit 0) is
// cleared and the stop flag (+0x674) is set. Otherwise the character
// turns toward the input (calculateRotation) unless it is locked onto a
// target with a stationary weapon. Both paths then choose the move
// animation.

class Weapon {
public:
    bool isMelee() const;
    int getWeaponType() const;
};

struct Quaternion {
    float X, Y, Z, W;
};

class SceneNode {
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
    virtual void setRotation(const Quaternion& rotation);  // +156
};

class AnimationManager {
public:
    static bool isFullAnimation(int animation);
};

class CharacterAnimator {
public:
    bool isCurrentMainAnimation(int animation) const;
    bool isMainAnimationEnded() const;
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

    void move(float direction, float speed);
    void moveCovered(float direction, float speed);
    bool isLocked() const;
    bool canRotate(float direction, float speed, float tolerance);
    Quaternion calculateRotation(float direction, float speed);
    float setMoveAnimation(float speed, bool stopped);
    void updateCameraOffset(float amount);

    unsigned char unknown004[0x10 - 0x4];
    SceneNode* sceneNode;                   // +0x010
    unsigned char unknown014[0x2c - 0x14];
    CharacterAnimator animator;             // +0x02c
    unsigned char unknown02d[0x33c - 0x2d];
    int currentAnimation;                   // +0x33c
    unsigned char unknown340[0x3b0 - 0x340];
    bool cameraOffsetEnabled;               // +0x3b0
    unsigned char unknown3b1[0x430 - 0x3b1];
    bool actionPending;                     // +0x430
    unsigned char unknown431[0x434 - 0x431];
    int actionValue;                        // +0x434
    int actionId;                           // +0x438
    int actionTarget;                       // +0x43c
    int actionStep;                         // +0x440
    unsigned char unknown444[0x455 - 0x444];
    bool movementBlocked;                   // +0x455
    bool movementFrozen;                    // +0x456
    unsigned char unknown457[0x48c - 0x457];
    void* movementController;               // +0x48c
    unsigned char unknown490[0x4a9 - 0x490];
    bool actionInterruptible;               // +0x4a9
    unsigned char unknown4aa[0x584 - 0x4aa];
    unsigned int moveFlags;                 // +0x584
    unsigned char unknown588[0x674 - 0x588];
    bool stopped;                           // +0x674
    unsigned char unknown675[0x684 - 0x675];
    int meleeMode;                          // +0x684
};

void Character::move(float direction, float speed)
{
    if (isInCover()) {
        moveCovered(direction, speed);
        return;
    }
    if (movementBlocked || movementFrozen || movementController) {
        if (speed == 0.0f) {
            moveFlags &= ~1u;
            stopped = true;
        }
        return;
    }
    if (AnimationManager::isFullAnimation(currentAnimation) &&
        animator.isCurrentMainAnimation(1) && actionId != -1) {
        if (actionInterruptible) {
        } else {
            return;
        }
    }
    if (animator.isCurrentMainAnimation(103) && !animator.isMainAnimationEnded())
        return;

    actionPending = false;
    actionId = -1;
    actionValue = 0;
    actionTarget = -1;
    actionStep = -1;
    if (meleeMode && getWeapon() && getWeapon()->isMelee())
        meleeMode = 1;

    if (speed == 0.0f) {
        moveFlags &= ~1u;
        stopped = true;
    } else {
        moveFlags |= 1u;
        if (!isLocked() || getWeapon()->isMelee() || getWeapon()->getWeaponType() != 15 ||
            canRotate(direction, speed, 0.01f)) {
            Quaternion rotation = calculateRotation(direction, speed);
            sceneNode->setRotation(rotation);
        }
    }
    float offset = setMoveAnimation(speed, stopped);
    if (cameraOffsetEnabled)
        updateCameraOffset(offset);
}
