// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; the descriptor type at +24 is 1 full, 3 sub,
// 4 blend2 and 5 blend9.

struct AnimationDescriptor {
    unsigned char unknown0[0x18];
    int type; // +24
};

class AnimationManager {
public:
    static AnimationDescriptor* getAnimationDescriptor(int animation);
    static bool isBlend2Animation(int animation);
    static bool isBlend9Animation(int animation);
    static bool isSubAnimation(int animation);
    static bool isFullAnimation(int animation);
    static bool canBeInterrupted(int animation);
};

bool AnimationManager::isSubAnimation(int animation)
{
    if (animation < 0 || getAnimationDescriptor(animation)->type == 3)
        return true;
    return isBlend9Animation(animation);
}

bool AnimationManager::isFullAnimation(int animation)
{
    if (animation < 0)
        return false;
    if (getAnimationDescriptor(animation)->type == 1)
        return true;
    return isBlend2Animation(animation);
}

bool AnimationManager::canBeInterrupted(int animation)
{
    switch (animation) {
    case 26 ... 30:
    case 145 ... 148:
    case 151 ... 152:
        return false;
    default:
        return true;
    }
}
