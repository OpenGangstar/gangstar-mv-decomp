// CharacterAnimator::setSubAnimation(const AnimationManager::Clip&, int), Miami reconstruction.
// Reconstructed from Miami retail assembly. Partial ABI views only; field names are
// descriptive guesses from observed use, not recovered identities.

namespace Data { class AnimationSet; }

class AnimationManager {
public:
    struct Clip {
        int unknown0;
        int unknown4;
        int id;                     // 0x08: -1 none, -2 clears the sub layer
        int weight;                 // 0x0c
        float scale;                // 0x10
        int unknown20;
        int animation;              // 0x18
        int unknown28;
    };
    static const Clip* getFilter(const Data::AnimationSet& set, const Clip& main, const Clip& sub);
    static bool isSubAnimation(int animation);
};

class AnimatorTreeSelector {
public:
    void setSubScale(float scale);
    void switchAnimation(int database, AnimationManager::Clip* main, int blend,
                         AnimationManager::Clip* sub, int filter);
};

class Character {
public:
    int getAnimationDataBaseID();
    unsigned char unknown0[0x2c];
    unsigned char animationSet[4];  // 0x2c, Data::AnimationSet storage
    const Data::AnimationSet& animations() const { return *reinterpret_cast<const Data::AnimationSet*>(animationSet); }
};

class CharacterAnimator {
public:
    bool setSubAnimation(const AnimationManager::Clip& clip, int blend);
    unsigned char unknown0[0x2b8];
    Character* character;           // 0x2b8
    unsigned char unknown2bc[0x2d4 - 0x2bc];
    AnimatorTreeSelector* tree;     // 0x2d4
    unsigned char unknown2d8[0x2f8 - 0x2d8];
    AnimationManager::Clip mainClip; // 0x2f8
    AnimationManager::Clip subClip;  // 0x318
};

bool CharacterAnimator::setSubAnimation(const AnimationManager::Clip& clip, int blend)
{
    const int current = subClip.id;
    const int id = clip.id;
    if (id != current) {
        if (mainClip.weight <= 0)
            blend = 0;
        if (id != -2 && mainClip.id == -1) {
            mainClip = clip;
            if (AnimationManager::isSubAnimation(clip.animation))
                subClip = clip;
            tree->switchAnimation(character->getAnimationDataBaseID(), &mainClip, blend, 0, 0);
        } else if (id == -2 && mainClip.id != -1) {
            tree->switchAnimation(character->getAnimationDataBaseID(), &mainClip, blend, 0, 0);
            subClip.id = id;
        } else {
            subClip = clip;
            tree->switchAnimation(character->getAnimationDataBaseID(), &mainClip, blend, &subClip,
                                  (int)AnimationManager::getFilter(character->animations(), mainClip, subClip));
        }
        return true;
    }

    subClip.scale = clip.scale;
    tree->setSubScale(clip.scale);
    return false;
}
