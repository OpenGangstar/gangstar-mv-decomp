// AnimationManager table accessors.
// Reconstructed from Miami retail assembly. The descriptor table holds 28-byte
// records and the animation-set table 692-byte Data::AnimationSet records.

namespace Data {
struct AnimationSet {
    unsigned char unobserved[692];
};
}  // namespace Data

struct AnimationDescriptor {
    unsigned char unobserved[28];
};

extern Data::AnimationSet* s_animationSet;

class AnimationManager {
public:
    static AnimationDescriptor* getAnimationDescriptor(int index);
    const Data::AnimationSet* getAnimationSet(int index) const;
    int getAnimation(int set, int animation) const;
    int getAnimation(const Data::AnimationSet& set, int animation) const;

    static AnimationDescriptor* s_animationDescriptor;
};

AnimationDescriptor* AnimationManager::getAnimationDescriptor(int index)
{
    return &s_animationDescriptor[index];
}

const Data::AnimationSet* AnimationManager::getAnimationSet(int index) const
{
    return &s_animationSet[index];
}

int AnimationManager::getAnimation(int set, int animation) const
{
    return getAnimation(s_animationSet[set], animation);
}
