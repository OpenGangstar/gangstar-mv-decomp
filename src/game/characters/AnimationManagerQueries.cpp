// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; field names are provisional.

namespace Data {
class AnimationSet {
public:
    int unknown0;
    int animations[171]; // +4
};
}

struct AnimationDescriptor {
    unsigned char unknown0[0x18];
    int type; // +24
};

class AnimationManager {
public:
    static AnimationDescriptor* getAnimationDescriptor(int animation);
    static bool isBlend2Animation(int animation);
    static bool isBlend9Animation(int animation);
    int getAnimationsSetSize(const Data::AnimationSet& set) const;
    int getAnimation(const Data::AnimationSet& set, int animation) const;
    void setAnimation(Data::AnimationSet& set, int animation, int value) const;
    void switchAnimation(Data::AnimationSet& set, int animation,
                         const Data::AnimationSet& source, int sourceAnimation) const;
};

bool AnimationManager::isBlend2Animation(int animation)
{
    if (animation < 0)
        return false;
    return getAnimationDescriptor(animation)->type == 4;
}

bool AnimationManager::isBlend9Animation(int animation)
{
    if (animation < 0)
        return false;
    return getAnimationDescriptor(animation)->type == 5;
}

int AnimationManager::getAnimationsSetSize(const Data::AnimationSet&) const
{
    return 171;
}

int AnimationManager::getAnimation(const Data::AnimationSet& set, int animation) const
{
    return set.animations[animation];
}

void AnimationManager::setAnimation(Data::AnimationSet& set, int animation, int value) const
{
    set.animations[animation] = value;
}
