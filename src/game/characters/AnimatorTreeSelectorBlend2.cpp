// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only.

extern "C" float fabsf(float value);

class AnimatorTreeSelector {
public:
    void setAnimatorClip(int animator, int clip);
    void setBlenderWeight(int blender, int input, float weight);
    void setBlend2Weights(int clip, float x, float y);
};

void AnimatorTreeSelector::setBlend2Weights(int clip, float x, float y)
{
    if (x > 0.0f)
        setAnimatorClip(2, clip + 2);
    else if (x < 0.0f)
        setAnimatorClip(2, clip + 1);
    else
        setAnimatorClip(2, clip);
    if (y > 0.0f)
        setAnimatorClip(3, clip + 4);
    else if (y < 0.0f)
        setAnimatorClip(3, clip + 3);
    else
        setAnimatorClip(3, clip);
    float absX = fabsf(x);
    float absY = fabsf(y);
    float sum = absX + absY;
    setBlenderWeight(1, 0, fabsf(sum));
    setBlenderWeight(1, 1, fabsf(1.0f - sum));
    setBlenderWeight(2, 0, absX);
    setBlenderWeight(2, 1, absY);
}
