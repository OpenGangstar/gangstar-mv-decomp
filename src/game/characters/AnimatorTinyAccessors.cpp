// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; field names are provisional.

class AnimatorTreeSelector {
public:
    void resetBlenders();
    void resetAnimators();

private:
    unsigned char unknown0[0x20];
    void* animators[5]; // +32
    void* blenders[4];  // +52
};

void AnimatorTreeSelector::resetBlenders()
{
    blenders[0] = 0;
    blenders[1] = 0;
    blenders[2] = 0;
    blenders[3] = 0;
}

void AnimatorTreeSelector::resetAnimators()
{
    animators[0] = 0;
    animators[1] = 0;
    animators[2] = 0;
    animators[3] = 0;
    animators[4] = 0;
}

class CharacterAnimator {
public:
    bool isMainAnimationEnded() const;
    bool isSubAnimationEnded() const;

private:
    unsigned char unknown0[0x2fa];
    bool mainAnimationEnded;   // +762
    unsigned char unknown763[0x31a - 0x2fb];
    bool subAnimationEnded;    // +794
};

bool CharacterAnimator::isMainAnimationEnded() const
{
    return mainAnimationEnded;
}

bool CharacterAnimator::isSubAnimationEnded() const
{
    return subAnimationEnded;
}

class PhysicAttributes {
public:
    void Update(int elapsed);

private:
    unsigned char unknown0[0x38];
    int timer; // +56
};

void PhysicAttributes::Update(int elapsed)
{
    if (timer > 0)
        timer -= elapsed;
}
