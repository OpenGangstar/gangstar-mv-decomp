// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only. Both functions are static animation-end
// callbacks of type bool (*)(Character*, AnimationManager::Clip); field and
// slot names describe observed use only.

class Character;

class AnimationManager {
public:
    struct Clip {
        bool loop;
        bool started;
        bool finished;
        int blendIn;
        int anim;
        int blendOut;
        float speed;
        int requestedAnim;
        int clipId;
        bool (*onEnd)(Character*, Clip);
    };
};

typedef bool (*AnimationEndCallback)(Character*, AnimationManager::Clip);

struct CharacterDispatch {
    void* unknown0[98];
    // +392
    bool (*playAnimation)(Character*, int anim, float speed, bool loop, int blendIn, int blendOut,
        AnimationEndCallback callback);
};

class Character {
public:
    static bool onMeleeHitReturnAnimationEnd(Character* character, AnimationManager::Clip clip);
    static bool onMeleeKickAnimationEnd(Character* character, AnimationManager::Clip clip);

private:
    bool playAnimation(int anim, float speed, bool loop, int blendIn, int blendOut,
        AnimationEndCallback callback)
    {
        return dispatch->playAnimation(this, anim, speed, loop, blendIn, blendOut, callback);
    }

    const CharacterDispatch* dispatch;
    unsigned char unknown4[0x434 - 0x4];
    int kickCount;              // +0x434
    int kickState;              // +0x438
    unsigned char unknown1084[0x4a9 - 0x43c];
    bool hitReturned;           // +0x4a9
};

bool Character::onMeleeHitReturnAnimationEnd(Character* character, AnimationManager::Clip)
{
    character->hitReturned = true;
    return character->playAnimation(1, 1.0f, false, 1, 125, 0);
}

bool Character::onMeleeKickAnimationEnd(Character* character, AnimationManager::Clip)
{
    if (character->kickCount > 0) {
        character->kickCount--;
        character->kickState = 0;
    } else {
        character->kickState = -1;
    }
    return character->playAnimation(1, 1.0f, false, 1, 125, 0);
}
