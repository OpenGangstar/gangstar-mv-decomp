// Reconstructed from Miami retail assembly; WCH NPC::Update is unrelated.
// Only the virtual slots this function uses are named: GetPosition (+92),
// a per-frame behavior update (+252) and an animation request (+388);
// the remaining slots are placeholders that keep the offsets.

namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
};
} }

typedef glitch::core::vector3d<float> Vector3;

class SoundManager {
public:
    static SoundManager* getInstance();
    bool isSoundPlaying(int sound, int handle);
    void setSourcePos(int sound, int handle, const Vector3& position);
};

class CharacterAnimator {
public:
    bool isCurrentMainAnimation(int animation) const;
    bool updateAnimation(int elapsed);
};

struct AnimationOwner {
    unsigned char unknown000[0x11c];
    unsigned int flags;                     // +0x11c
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
    virtual Vector3 GetPosition() const;                         // +92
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
    virtual void updateBehavior(int elapsed);                    // +252
    virtual void unknownSlot64();
    virtual void unknownSlot65();
    virtual void unknownSlot66();
    virtual void unknownSlot67();
    virtual void unknownSlot68();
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
    virtual void unknownSlot79();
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
    virtual void playAnimation(int id, float speed, bool loop, int layer, int blend, bool force); // +388

    void Update(int elapsed);

protected:
    unsigned char unknown004[0x10 - 0x04];
    AnimationOwner* animationOwner;         // +0x010
    unsigned char unknown014[0x2c - 0x14];
    CharacterAnimator animator;             // +0x02c
};

class NPC : public Character {
public:
    void Update(int elapsed);

private:
    unsigned char unknown02d[0x6e0 - 0x2d];
    int pendingAnimation;                   // +0x6e0
    unsigned char unknown6e4[0x70c - 0x6e4];
    int soundId;                            // +0x70c
    int soundHandle;                        // +0x710
};

void NPC::Update(int elapsed)
{
    Character::Update(elapsed);
    if (!animator.isCurrentMainAnimation(-1) && animationOwner &&
        (animationOwner->flags & 1)) {
        bool finished = animator.updateAnimation(elapsed);
        if (finished && pendingAnimation != -1) {
            playAnimation(pendingAnimation, 1.0f, true, 7, 125, false);
            pendingAnimation = -1;
        }
    }
    if (soundId >= 0) {
        if (SoundManager::getInstance()->isSoundPlaying(soundId, soundHandle)) {
            SoundManager::getInstance()->setSourcePos(soundId, soundHandle, GetPosition());
        } else {
            soundId = -1;
            soundHandle = -1;
        }
    }
    updateBehavior(elapsed);
}
