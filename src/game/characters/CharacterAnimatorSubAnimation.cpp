// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; field names are provisional. The animation set
// is the first member of CharacterAnimator.

namespace Data { class AnimationSet; }
namespace glitch { namespace scene { class ISceneNode; } }

class AnimationManager {
public:
    static AnimationManager* getInstance();
    int getAnimation(const Data::AnimationSet& set, int animation) const;
};

class CharacterAnimator {
public:
    bool isAnimationEnded(bool main) const;
    bool isCurrentAnimation(int animation, bool main) const;
    void resetMotion(glitch::scene::ISceneNode* node, int time);
    bool isCurrentSubAnimation(int animation) const;
    bool isCurrentMainAnimation(int animation) const;

    bool isMainAnimationEnded() const;
    bool isSubAnimationEnded() const;
    void animate(glitch::scene::ISceneNode* node);
    void updateMotion(bool, bool, int time);

private:
    const Data::AnimationSet& animationSet() const
    {
        return *reinterpret_cast<const Data::AnimationSet*>(this);
    }

    unsigned char unknown0[0x300];
    int mainAnimationId;  // +768
    unsigned char unknown772[0x310 - 0x304];
    int mainAnimation;    // +784
    unsigned char unknown788[0x330 - 0x314];
    int subAnimation;     // +816
};

bool CharacterAnimator::isCurrentSubAnimation(int animation) const
{
    const int current = subAnimation;
    const int requested = AnimationManager::getInstance()->getAnimation(animationSet(), animation);
    return current - requested == 0;
}
