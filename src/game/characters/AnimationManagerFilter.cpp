// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only.

namespace Data { class AnimationSet; }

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
        int requestedAnim;  // +20
        int clipId;         // +24
        bool (*onEnd)(Character*, Clip);
    };

    static AnimationManager* getInstance();
    static bool isFullAnimation(int clip);
    static int getFilter(const Data::AnimationSet& set, const Clip& current, const Clip& next);
    int getAnimation(const Data::AnimationSet& set, int animation) const;
};

static inline int getTransitionFilter(const Data::AnimationSet& set, const AnimationManager::Clip& next)
{
    int animation = AnimationManager::getInstance()->getAnimation(set, next.requestedAnim);
    if (animation == AnimationManager::getInstance()->getAnimation(set, 80)
        || animation == AnimationManager::getInstance()->getAnimation(set, 79))
        return 4;
    return 8;
}

int AnimationManager::getFilter(const Data::AnimationSet& set, const Clip& current, const Clip& next)
{
    if (isFullAnimation(current.clipId))
        return 1;
    int requested = current.requestedAnim;
    if (requested == 164 || requested == 123 || requested == 3 || requested == 5)
        return getTransitionFilter(set, next);
    return 2;
}
