// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; slot and field names are provisional.

class AnimationManager {
public:
    static bool isSynchronizable(int animation, int other);
};

struct TreeAnimator;
struct TreeAnimatorDispatch {
    void* unknown0[3];
    void (*setTime)(TreeAnimator*, int); // +12
    void* unknown16[7];
    int (*getTime)(TreeAnimator*); // +44
};
struct TreeAnimator {
    int getTime() { return dispatch->getTime(this); }
    void setTime(int time) { dispatch->setTime(this, time); }

    const TreeAnimatorDispatch* dispatch;
    int length; // +4
};

struct AnimatorTree;
struct AnimatorTreeDispatch {
    void* unknown0[17];
    TreeAnimator* (*getAnimator)(AnimatorTree*); // +68
};
struct AnimatorTree {
    const AnimatorTreeDispatch* dispatch;
    TreeAnimator* animator() { return dispatch->getAnimator(this); }
};

struct BlendNode {
    unsigned char unknown0[0x34];
    float* weights; // +52
};

class AnimatorTreeSelector {
public:
    bool update(int elapsed, int animation, int other);
    void selectTree(bool first, bool second);

private:
    const void* vtable;
    void* active;              // +4
    unsigned char unknown8[0x20 - 0x8];
    AnimatorTree* current;     // +32
    AnimatorTree* next;        // +36
    unsigned char unknown40[0x44 - 0x28];
    BlendNode* blend;          // +68
    unsigned char unknown72[0x4c - 0x48];
    int blendRemaining;        // +76
    int blendDuration;         // +80
};

bool AnimatorTreeSelector::update(int elapsed, int animation, int other)
{
    if (!active)
        return false;
    if (next && AnimationManager::isSynchronizable(animation, other)) {
        int currentTime = current->animator()->getTime();
        int length = current->animator()->length;
        int nextTime = next->animator()->getTime() + length;
        next->animator()->setTime(nextTime - currentTime);
    }
    BlendNode* node = blend;
    if (!node)
        return false;
    if (blendRemaining <= 0)
        return false;
    blendRemaining -= elapsed;
    if (blendRemaining <= 0) {
        blendDuration = 0;
        blendRemaining = 0;
        selectTree(false, true);
        return true;
    }
    float weight = (float)blendRemaining / (float)blendDuration;
    node->weights[0] = 1.0f - weight;
    blend->weights[1] = weight;
    return true;
}
