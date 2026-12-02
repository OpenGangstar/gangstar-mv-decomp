// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/AnimObject.cpp. License: ../rendering/WCH-LICENSE.txt.
float FSelect(float value, float positive, float negative)
{
    float result;
    if (value >= 0.0f)
        result = positive;
    else
        result = negative;
    return result;
}
