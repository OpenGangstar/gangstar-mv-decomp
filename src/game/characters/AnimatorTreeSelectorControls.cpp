// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; slot and field names are provisional.

struct ClipControlDispatch {
    void* unknown0[4];
    void (*setClip)(void*, int); // +16
    void* unknown20[13];
    void (*setScale)(void*, float); // +72
};
struct ClipControl {
    const ClipControlDispatch* dispatch;
};

struct AnimatorDispatch {
    void* unknown0[17];
    ClipControl* (*getControl)(void*); // +68
};
struct Animator {
    const AnimatorDispatch* dispatch;

    ClipControl* getControl() { return dispatch->getControl(this); }
};

struct Blender {
    unsigned char unknown0[0x34];
    float* weights; // +52
};

class AnimatorTreeSelector {
public:
    void setBlenderWeight(int blender, int index, float weight);
    void setMainScale(float scale);
    void setSubScale(float scale);
    void setAnimatorClip(int animator, int clip);
    void reset();

    void resetAnimators();
    void resetBlenders();

private:
    unsigned char unknown0[0x1c];
    int current;              // +28
    Animator* animators[5];   // +32
    Blender* blenders[4];     // +52
    int unknown68;            // +68
    int unknown72;            // +72
    int unknown76;            // +76
    int unknown80;            // +80
    int unknown84;            // +84
};

void AnimatorTreeSelector::setBlenderWeight(int blender, int index, float weight)
{
    if (Blender* target = blenders[blender])
        target->weights[index] = weight;
}

void AnimatorTreeSelector::setMainScale(float scale)
{
    if (Animator* animator = animators[0]) {
        ClipControl* control = animator->getControl();
        control->dispatch->setScale(control, scale);
    }
}

void AnimatorTreeSelector::setSubScale(float scale)
{
    if (Animator* animator = animators[1]) {
        ClipControl* control = animator->getControl();
        control->dispatch->setScale(control, scale);
    }
}

void AnimatorTreeSelector::setAnimatorClip(int index, int clip)
{
    if (Animator* animator = animators[index]) {
        ClipControl* control = animator->getControl();
        control->dispatch->setClip(control, clip);
    }
}

void AnimatorTreeSelector::reset()
{
    current = -1;
    unknown68 = 0;
    unknown72 = 0;
    unknown84 = 0;
    resetAnimators();
    resetBlenders();
    unknown76 = 0;
    unknown80 = 0;
}
