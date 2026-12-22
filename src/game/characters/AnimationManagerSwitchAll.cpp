// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only.

namespace Data { class AnimationSet; }

class AnimationManager {
public:
    int getAnimationsSetSize(const Data::AnimationSet& set) const;
    int getAnimation(const Data::AnimationSet& set, int animation) const;
    void setAnimation(Data::AnimationSet& set, int animation, int value) const;
    void switchAnimations(Data::AnimationSet& set, const Data::AnimationSet& source) const;
};

void AnimationManager::switchAnimations(Data::AnimationSet& set, const Data::AnimationSet& source) const
{
    int count = getAnimationsSetSize(source);
    for (int i = 0; i < count; ++i) {
        int animation = getAnimation(source, i);
        if (animation != -3)
            setAnimation(set, i, animation);
    }
}
