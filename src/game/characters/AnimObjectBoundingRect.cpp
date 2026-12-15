// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/AnimObject.cpp:65. See src/game/world/WCH-LICENSE.txt.
// Miami returns a zeroed rectangle when there is no sprite and copies the
// sprite rectangle with memmove. Partial Miami ABI view only.
extern "C" void* memmove(void* destination, const void* source, unsigned int size);

struct SpriteBounds {
    int left, right, top, bottom;
};

class ASprite {
public:
    int GetAFrame(int animation, int frame);
    const SpriteBounds& GetAnimFrameBoundingRect(int animation, int frame) const;
};

class AnimObject {
    const void* vtable;
    float x;
    float y;
    float z;
    int animation;    // +16
    float frame;      // +20
    int frameLimit;
    float speed;
    bool unknown32;
    float frameStep;
    ASprite* sprite;  // +40
public:
    SpriteBounds GetCurrentBoundingRect();
};

SpriteBounds AnimObject::GetCurrentBoundingRect()
{
    SpriteBounds bounds;
    if (sprite) {
        int animationFrame = sprite->GetAFrame(animation, static_cast<int>(frame));
        memmove(&bounds, &sprite->GetAnimFrameBoundingRect(animation, animationFrame), sizeof(bounds));
    } else {
        bounds.left = 0;
        bounds.right = 0;
        bounds.top = 0;
        bounds.bottom = 0;
    }
    return bounds;
}
