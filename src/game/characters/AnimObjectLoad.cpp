// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/AnimObject.cpp and AnimObject.h.
// License retained in ../rendering/WCH-LICENSE.txt.
class ASprite;

// Same observed storage view as Miami's isolated AnimObject.cpp unit.
// This is not a complete shared class definition; see the research document.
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
    void Load();
};

void AnimObject::Load()
{
    Unload();
}
