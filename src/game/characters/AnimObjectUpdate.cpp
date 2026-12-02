// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/AnimObject.cpp and AnimObject.h.
// MIT notice retained in ../rendering/WCH-LICENSE.txt.
// Miami forwards elapsed time as float to its observed float overload.
class ASprite;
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
    void Update(int elapsed);
    void UpdateFrame(float elapsed);
};

void AnimObject::Update(int elapsed)
{
    UpdateFrame(static_cast<float>(elapsed));
}
