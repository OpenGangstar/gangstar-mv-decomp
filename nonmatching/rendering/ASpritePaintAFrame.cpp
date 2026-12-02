// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/ASprite.cpp and src/game/core/ASprite.h.
// MIT notice retained in ../../src/game/rendering/WCH-LICENSE.txt.
// Packed views reflect Miami's byte loads; unobserved fields remain unnamed.
struct __attribute__((packed)) SpriteAnimation {
    short count;
    short firstFrame;
    unsigned char unknown4[8];
};

struct __attribute__((packed)) SpriteAnimationFrame {
    unsigned short frame;
    unsigned char unknown2[6];
    unsigned char flags;
};

struct SpriteData {
    unsigned char unknown0[48];
    unsigned int animations;
    unsigned int animationFrames;
};

class ASprite {
    const void* vtable;
    SpriteData* data;
public:
    void PaintAFrame(int animation, int frame, int x, int y, int flags) const;
    void PaintFrame(int frame, int x, int y, int flags) const;
};

void ASprite::PaintAFrame(int animation, int frame, int x, int y, int flags) const
{
    const SpriteData* blob = data;
    unsigned int frames = blob->animationFrames;
    unsigned int animations = blob->animations;
    const unsigned char* bytes = reinterpret_cast<const unsigned char*>(blob);
    const unsigned char* frameData = bytes + frames;
    const unsigned char* entry = bytes + animation * 12 + animations;
    short firstFrame = static_cast<short>((entry[3] << 8) | entry[2]);
    const unsigned char* record = frameData + (firstFrame + frame) * 9;
    unsigned int selectedFrame = (record[1] << 8) | record[0];
    int frameFlags = (record[8] << 4) & 255;
    PaintFrame(selectedFrame, x, y, flags ^ frameFlags);
}
