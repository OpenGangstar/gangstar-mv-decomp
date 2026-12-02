// Related implementation and storage declarations from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/AnimObject.cpp and AnimObject.h.
// License retained in ../rendering/WCH-LICENSE.txt.
class ASprite {
public:
    int GetAnimDuration(int);
};

float PlayPolicy_Onetime(float, float, float);
float PlayPolicy_Loop(float, float, float);

// Partial storage view supported by Miami constructor, Reset and field uses.
// Complete class layout, original declarations and virtual slots are unknown.
class AnimObject {
    const void* vtable;
    float x;
    float y;
    float z;
    int animation;
    float frame;
    int frameLimit;
    float speed;
    bool unknown32;
    float frameStep;
    ASprite* sprite;
public:
    void UpdateFrame(float);
};

void AnimObject::UpdateFrame(float elapsed)
{
    if (!sprite || animation < 0)
        return;
    float duration = static_cast<float>(sprite->GetAnimDuration(animation));
    float next = (elapsed / 50.0f) * speed + frame;
    if (frameLimit)
        frame = PlayPolicy_Loop(0.0f, duration, next);
    else
        frame = PlayPolicy_Onetime(0.0f, duration, next);
    if (duration <= frame)
        frame = duration - 1.0f;
    else if (frame < 0.0f)
        frame = 0.0f;
}
