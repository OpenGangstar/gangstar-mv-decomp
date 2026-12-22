// CharacterSFXManager::triggerAnimationMapSound(), Miami reconstruction from retail assembly.
// CharacterSFXManager has no West Coast Hustle counterpart. Field and parameter names are
// inferred from use: each animation has a sorted list of trigger frames and one sound. When the
// frame window [previous, current] passes a trigger frame, the sound plays once. A reversed
// (wrapped) window plays for frames outside (current, previous). Sound 37 is skipped unless the
// phone-performance profile enables it.

class Character;

struct PhonePerformance {
    unsigned char unknown0[3];
    bool allSounds; // +3
};

extern PhonePerformance gPhonePerf;

struct AnimationSoundTriggers {
    int count;   // +0
    int* frames; // +4
    int sound;   // +8
};

enum { ANIMATION_SOUND_LOW_PERFORMANCE_SKIP = 37 };

class CharacterSFXManager {
public:
    bool playSFX(Character* character, int type) const;
    void triggerAnimationMapSound(Character* character, int animation, int previousFrame,
                                  int currentFrame, bool wrapped) const;

private:
    unsigned char unobserved0[16];
    AnimationSoundTriggers** animationTriggers; // +16
};

void CharacterSFXManager::triggerAnimationMapSound(Character* character, int animation,
                                                   int previousFrame, int currentFrame,
                                                   bool wrapped) const
{
    if (!gPhonePerf.allSounds
        && animationTriggers[animation]->sound == ANIMATION_SOUND_LOW_PERFORMANCE_SKIP)
        return;

    AnimationSoundTriggers* triggers = animationTriggers[animation];

    if (wrapped) {
        for (int i = triggers->count - 1; i >= 0; --i) {
            int frame = triggers->frames[i];
            if (previousFrame <= frame || currentFrame > frame) {
                playSFX(character, triggers->sound);
                return;
            }
        }
    } else {
        for (int i = 0; i < triggers->count; ++i) {
            int frame = triggers->frames[i];
            if ((previousFrame < frame || (previousFrame == 0 && frame == 0)) && currentFrame >= frame) {
                playSFX(character, triggers->sound);
                return;
            }
        }
    }
}
