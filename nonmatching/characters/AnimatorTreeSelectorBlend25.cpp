// Nonmatching candidate; see the .md file next to this source.
// Uses the class views of src/game/characters/AnimatorTree.cpp plus the declaration
// `void setBlend2_5Weights(int clip, float amount, float direction);`.

// Clip offset of a side: 0 for none, 1 for positive and 2 for negative values.
static inline int sideIndex(float direction)
{
    if (direction > 0.0f)
        return 1;
    if (direction < 0.0f)
        return 2;
    return 0;
}

void AnimatorTreeSelector::setBlend2_5Weights(int clip, float amount, float direction)
{
    clip += sideIndex(direction);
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
