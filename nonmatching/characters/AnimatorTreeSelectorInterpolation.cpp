// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: each animator owns pointers to interpolation
// settings at 8-byte strides; field names are provisional.

struct InterpolationState {
    unsigned char unknown0[0xc];
    int disabled; // +12
};

struct AnimatorNode {
    unsigned char unknown0[4];
    InterpolationState* slot[17]; // +4, stride 8 (odd entries unused here)
};

struct AnimatorRoot {
    bool setDisabled(bool value)
    {
        if (value != state->disabled) {
            state->disabled = value;
            return true;
        }
        return false;
    }

    unsigned char unknown0[4];
    InterpolationState* state; // +4
};

namespace {
inline void setDisabled(AnimatorNode* node, int index, int value)
{
    node->slot[index * 2]->disabled = value;
}
}

class AnimatorTreeSelector {
public:
    void enableInterpolation(bool enable);

private:
    const void* vtable;
    AnimatorRoot* root;      // +4
    AnimatorNode* blend2b;   // +8
    AnimatorNode* blend2a;   // +12
    AnimatorNode* blend3;    // +16
    AnimatorNode* blend4;    // +20
    AnimatorNode* blend5;    // +24
};

void AnimatorTreeSelector::enableInterpolation(bool enable)
{
    const bool disabled = !enable;
    if (!root->setDisabled(disabled))
        return;
    if (AnimatorNode* node = blend2a) {
        setDisabled(node, 1, disabled);
        setDisabled(node, 2, disabled);
        setDisabled(node, 0, disabled);
    }
    if (AnimatorNode* node = blend2b) {
        setDisabled(node, 1, disabled);
        setDisabled(node, 2, disabled);
        setDisabled(node, 0, disabled);
    }
    if (AnimatorNode* node = blend3) {
        setDisabled(node, 2, disabled);
        setDisabled(node, 3, disabled);
        setDisabled(node, 1, disabled);
        setDisabled(node, 4, disabled);
        setDisabled(node, 0, disabled);
    }
    if (AnimatorNode* node = blend4) {
        setDisabled(node, 1, disabled);
        setDisabled(node, 4, disabled);
        setDisabled(node, 5, disabled);
        setDisabled(node, 3, disabled);
        setDisabled(node, 6, disabled);
        setDisabled(node, 2, disabled);
        setDisabled(node, 0, disabled);
    }
    if (AnimatorNode* node = blend5) {
        setDisabled(node, 2, disabled);
        setDisabled(node, 5, disabled);
        setDisabled(node, 6, disabled);
        setDisabled(node, 4, disabled);
        setDisabled(node, 7, disabled);
        setDisabled(node, 3, disabled);
        setDisabled(node, 1, disabled);
        setDisabled(node, 8, disabled);
        setDisabled(node, 0, disabled);
    }
}
