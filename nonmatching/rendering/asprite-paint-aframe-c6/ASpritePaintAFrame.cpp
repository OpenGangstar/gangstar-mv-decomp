// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/ASprite.cpp:257. See src/game/world/WCH-LICENSE.txt.
// Miami reads the serialized animation records byte by byte (unaligned views).

struct SpriteData {
    unsigned char unknown00[48];
    unsigned int animations;      // +0x30
    unsigned int animationFrames; // +0x34
};

// Serialized 12-byte animation record.
struct __attribute__((packed)) SpriteAnimation {
    short count;
    short firstFrame;
    unsigned char unknown4[8];
};

// Serialized 9-byte animation frame record.
struct __attribute__((packed)) SpriteAnimationFrame {
    unsigned short frame;
    unsigned short time;
    unsigned char unknown4[4];
    unsigned char flags;
};

class ASprite {
public:
    virtual ~ASprite();
    void PaintFrame(int frame, int x, int y, int flags) const;
    void PaintAFrame(int animation, int frame, int x, int y, int flags) const;

private:
    SpriteData* data; // +0x04
};

void ASprite::PaintAFrame(int animation, int frame, int x, int y, int flags) const
{
    const SpriteData* blob = data;
    const char* bytes = reinterpret_cast<const char*>(blob);
    unsigned int frameOffset = blob->animationFrames;
    unsigned int animationOffset = blob->animations;
    const SpriteAnimationFrame* frames = reinterpret_cast<const SpriteAnimationFrame*>(bytes + frameOffset);
    const char* animationBase = bytes + animation * 12;
    const SpriteAnimation* entry = reinterpret_cast<const SpriteAnimation*>(animationBase + animationOffset);
    const SpriteAnimationFrame* record = frames + (entry->firstFrame + frame);
    PaintFrame(record->frame, x, y, flags ^ ((record->flags << 4) & 0xff));
}
