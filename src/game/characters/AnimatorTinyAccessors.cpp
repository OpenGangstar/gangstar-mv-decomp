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

