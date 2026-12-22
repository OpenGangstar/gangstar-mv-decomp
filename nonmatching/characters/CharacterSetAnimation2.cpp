// Reconstructed from Miami retail assembly.
// Nonmatching candidate; see the .md file next to this source.
// Partial Miami ABI views only; slot and field names are provisional.

namespace Data {
struct AnimationSet {
};
}

struct AnimationDescriptor {
    unsigned char unknown0[0x4];
    int animation;      // +4
    unsigned char unknown8[0xc - 0x8];
    bool loop;          // +12
    unsigned char unknown13[0x10 - 0xd];
    int blendTime;      // +16
};

class AnimationManager {
public:
    struct Clip;

    static AnimationManager* getInstance();
    int getAnimation(const Data::AnimationSet& set, int animation) const;
    static const AnimationDescriptor* getAnimationDescriptor(int animation);
    static bool isSubAnimation(int animation);
    static bool isFullAnimation(int animation);
    static bool canBeInterrupted(int animation);
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

class CharacterAnimator : public Data::AnimationSet {
public:
    bool isMainAnimationEnded() const;
    bool isSubAnimationEnded() const;
};

class Character;
typedef bool (*AnimationCallback)(Character*, AnimationManager::Clip);

struct CharacterDispatch {
    void* unknown0[97];
    bool (*playAnimation)(Character*, int animation, float speed, bool loop, int blendTime,
        int priority, AnimationCallback callback); // +388
};

class Character {
public:
    bool setAnimation2(int animation, float speed, bool loop, int blendTime, int priority,
        AnimationCallback callback);

private:
    const CharacterDispatch* dispatch;
    unsigned char unknown4[0x2c - 0x4];
    CharacterAnimator animator;     // +44
    unsigned char unknown45[0x318 - 0x2d];
    int requestedAnimation;         // +0x318
    int currentAnimation;           // +0x31c
    unsigned char unknown800[0x330 - 0x320];
    int defaultBlendTime;           // +0x330
    unsigned char unknown820[0x338 - 0x334];
    int mainAnimation;              // +0x338
    int subAnimation;               // +0x33c
    unsigned char unknown832[0x358 - 0x340];
    int queuedAnimation;            // +0x358
    unsigned char unknown860[0x3a9 - 0x35c];
    bool resetBlendTime;            // +0x3a9
};

bool Character::setAnimation2(int animation, float speed, bool loop, int blendTime,
    int priority, AnimationCallback callback)
{
    if (resetBlendTime) {
        defaultBlendTime = 125;
        resetBlendTime = false;
    }
    requestedAnimation = animation;
    if (animation < 0)
        return dispatch->playAnimation(this, animation, speed, loop, blendTime, priority, callback);

    currentAnimation = AnimationManager::getInstance()->getAnimation(animator, animation);
    const AnimationDescriptor* descriptor = AnimationManager::getAnimationDescriptor(currentAnimation);
    if (!ScriptManager::getInstance()->isInCinematic()) {
        if (AnimationManager::isSubAnimation(currentAnimation) && !animator.isSubAnimationEnded()) {
            if (AnimationManager::isFullAnimation(subAnimation))
                return false;
            if (!AnimationManager::canBeInterrupted(queuedAnimation))
                return false;
        }
        if (!AnimationManager::isSubAnimation(currentAnimation)) {
            if (!animator.isMainAnimationEnded() && !AnimationManager::canBeInterrupted(mainAnimation))
                return false;
        }
    }
    return dispatch->playAnimation(this, descriptor->animation, speed, descriptor->loop,
        descriptor->blendTime, priority, callback);
}
