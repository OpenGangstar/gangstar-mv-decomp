// Related implementation and storage declarations from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/AnimObject.cpp and AnimObject.h.
// License retained in ../rendering/WCH-LICENSE.txt.
class ASprite {
public:
    int GetAnimDuration(int);
};

// Partial storage view. Miami instructions establish the accessed words.
// Coordinate meanings, unused fields, complete layout and virtual slots
// remain provisional.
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
    bool IsAnimOver(float);
};

bool AnimObject::IsAnimOver(float elapsed)
{
    float duration = static_cast<float>(sprite->GetAnimDuration(animation));
    if (duration <= 1.0f)
        return false;
    float next = (elapsed / 50.0f) * speed + frame;
    if (speed < 0.0f && next <= 0.0f)
        return true;
    if (speed > 0.0f) {
        bool over = next >= duration;
        return over;
    }
    return false;
}
