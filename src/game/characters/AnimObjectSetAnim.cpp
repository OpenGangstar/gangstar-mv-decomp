// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/AnimObject.cpp and AnimObject.h.
// License retained in ../rendering/WCH-LICENSE.txt.
class ASprite;

// Existing Miami partial storage view; not a complete shared class header.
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
    void Restart();
    void SetAnim(int);
    void SetAnim(int, int);
};

void AnimObject::SetAnim(int id)
{
    if (id == animation) {
        if (id >= 0)
            return;
    }
    ChangeAnim(id);
    Restart();
    frameLimit = 0x00ffffff;
}
