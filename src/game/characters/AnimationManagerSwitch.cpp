// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only.

namespace Data { class AnimationSet; }

class AnimationManager {
public:
    int getAnimation(const Data::AnimationSet& set, int animation) const;
    void setAnimation(Data::AnimationSet& set, int animation, int value) const;
    void switchAnimation(Data::AnimationSet& set, int animation,
                         const Data::AnimationSet& source, int sourceAnimation) const;
};

void AnimationManager::switchAnimation(Data::AnimationSet& set, int animation,
                                       const Data::AnimationSet& source, int sourceAnimation) const
{
    setAnimation(set, animation, getAnimation(source, sourceAnimation));
}
