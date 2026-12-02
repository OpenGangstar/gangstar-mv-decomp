// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/AnimObject.cpp and AnimObject.h.
// MIT notice retained in ../rendering/WCH-LICENSE.txt.
class ASprite;

// Isolated storage and virtual-interface view supported by Miami constructor,
// Reset, Update and vtable evidence. Full class declarations remain provisional.
// Update is the observed key function; this unit does not define the vtable.
class AnimObject {
public:
    AnimObject();
    virtual void Update(int);
    void Reset();
private:
    float x, y, z;
    int animation;
    float frame;
    int frameLimit;
    float speed;
    bool unknown32;
    float frameStep;
    ASprite* sprite;
};

AnimObject::AnimObject() : sprite(0)
{
    Reset();
    frameStep = 0.5f;
}
