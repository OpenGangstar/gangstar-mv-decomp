// Reconstructed from Miami retail assembly.
// Nonmatching candidate; see the .md file next to this source.
// Partial Miami ABI view only.

class AnimatorTreeSelector {
public:
    void setAnimatorClip(int animator, int clip);
    void setBlenderWeight(int blender, int input, float weight);
    void setBlend2_5Weights(int clip, float amount, float direction);
};

void AnimatorTreeSelector::setBlend2_5Weights(int clip, float amount, float direction)
{
    if (direction > 0.0f)
        clip += 2;
    else if (direction < 0.0f)
        clip += 1;
    setAnimatorClip(2, clip);
    setAnimatorClip(3, clip);
    float weight = amount / 160.0f;
    if (weight > 1.0f)
        weight = 1.0f;
    setBlenderWeight(1, 0, weight);
    setBlenderWeight(1, 1, 1.0f - weight);
    setBlenderWeight(2, 0, 0.5f);
    setBlenderWeight(2, 1, 0.5f);
}
