// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/AnimObject.cpp and AnimObject.h.
// License retained in ../rendering/WCH-LICENSE.txt.
class ASprite;

// Storage view supported by Miami constructor, Reset and field accessors.
// Virtual slots and the original source declarations remain provisional.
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
    void Unload();
    void SetPosition(float, float, float);
    void ChangeAnim(int);
};

void AnimObject::Unload()
{
    sprite = 0;
}

void AnimObject::SetPosition(float px, float py, float pz)
{
    x = px;
    y = py;
    z = pz;
}

void AnimObject::ChangeAnim(int id)
{
    animation = id;
}
