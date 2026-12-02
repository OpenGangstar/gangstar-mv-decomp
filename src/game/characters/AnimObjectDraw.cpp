// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/AnimObject.cpp, AnimObject.h and ../core/ASprite.h.
// MIT notice retained in ../rendering/WCH-LICENSE.txt.
// Isolated verification view: allocation extent and complete class API unproved.
class ASprite {
public:
    int GetAFrame(int animation, int frame);
    void PaintAFrame(int animation, int frame, int x, int y, int flags) const;
};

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
    void Draw();
};

void AnimObject::Draw()
{
    if (sprite && animation >= 0) {
        int animationFrame = sprite->GetAFrame(animation, static_cast<int>(frame));
        int px = static_cast<int>(x);
        int py = static_cast<int>(y);
        sprite->PaintAFrame(animation, animationFrame, px, py, 0);
    }
}
