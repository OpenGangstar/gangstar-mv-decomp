// Adapted from gangstar-wch-decomp commit
// 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/AnimObject.cpp.
// License retained in ../rendering/WCH-LICENSE.txt.
extern "C" float fmodf(float value, float divisor);
float FSelect(float value, float positive, float negative);

float PlayPolicy_Loop(float start, float end, float next)
{
    float duration = end - start;
    if (next >= 0.0f)
        return fmodf(next, duration);
    float wrapped = fmodf(next + duration, duration);
    return wrapped + FSelect(wrapped, 0.0f, duration);
}
