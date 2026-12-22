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

    bool isMainAnimationEnded() const;
    bool isSubAnimationEnded() const;
    bool isCurrentMainAnimation(int animation) const;
    void animate(glitch::scene::ISceneNode* node);
    void updateMotion(bool, bool, int time);

private:
    const Data::AnimationSet& animationSet() const
    {
        return *reinterpret_cast<const Data::AnimationSet*>(this);
    }

    unsigned char unknown0[0x330];
    int subAnimation; // +816
};

bool CharacterAnimator::isAnimationEnded(bool main) const
{
    if (main)
        return isMainAnimationEnded();
    return isSubAnimationEnded();
}

bool CharacterAnimator::isCurrentAnimation(int animation, bool main) const
{
    if (main)
        return isCurrentMainAnimation(animation);
    return isCurrentSubAnimation(animation);
}

void CharacterAnimator::resetMotion(glitch::scene::ISceneNode* node, int time)
{
    animate(node);
    updateMotion(false, true, time);
}
