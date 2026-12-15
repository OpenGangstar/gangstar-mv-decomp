// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/ASprite.cpp:257, :387 and :409. See src/game/world/WCH-LICENSE.txt.
// Miami reads the serialized animation records byte by byte (unaligned views).

class Application {
public:
    static Application* GetInstance();
};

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
    int GetAFrame(int animation, int time);
    int GetAnimDuration(int animation);

private:
    SpriteData* data; // +0x04
};

static inline const SpriteAnimation* animationEntry(const SpriteData* blob, int animation)
{
    return reinterpret_cast<const SpriteAnimation*>(
        reinterpret_cast<const char*>(blob) + blob->animations) + animation;
}

static inline const SpriteAnimationFrame* animationFrames(const SpriteData* blob)
{
    return reinterpret_cast<const SpriteAnimationFrame*>(
        reinterpret_cast<const char*>(blob) + blob->animationFrames);
}

void ASprite::PaintAFrame(int animation, int frame, int x, int y, int flags) const
{
    const SpriteData* blob = data;
    unsigned int animations = blob->animations;
    unsigned int frames = blob->animationFrames;
    const char* bytes = reinterpret_cast<const char*>(blob);
    const SpriteAnimation* entry = reinterpret_cast<const SpriteAnimation*>(bytes + animation * 12 + animations);
    const SpriteAnimationFrame* record =
        reinterpret_cast<const SpriteAnimationFrame*>(bytes + frames) + (entry->firstFrame + frame);
    PaintFrame(record->frame, x, y, flags ^ ((record->flags << 4) & 0xff));
}

// Aligned record views whose halfword fields are read through unaligned overlays.
struct UnalignedShort { short value; } __attribute__((packed));
struct UnalignedUShort { unsigned short value; } __attribute__((packed));

struct AnimRecord {
    short count;
    short firstFrame;
    unsigned int unknown4, nameOffset;
};

static inline short readShort(const short& field)
{
    return reinterpret_cast<const UnalignedShort*>(&field)->value;
}

int ASprite::GetAFrame(int animation, int time)
{
    const SpriteData* blob = data;
    const AnimRecord* animations = reinterpret_cast<const AnimRecord*>(
        reinterpret_cast<const char*>(blob) + blob->animations);
    const AnimRecord* entry = animations + animation;
    Application::GetInstance();
    short count = readShort(entry->count);
    if (count > 0) {
        const SpriteData* frameBlob = data;
        const char* frames = reinterpret_cast<const char*>(frameBlob) + frameBlob->animationFrames;
        int total = 0;
        for (int i = 0; i < count; ++i) {
            total += reinterpret_cast<const SpriteAnimationFrame*>(frames + (readShort(entry->firstFrame) + i) * 9)->time;
            if (time < total)
                return i;
        }
    }
    return count - 1;
}

int ASprite::GetAnimDuration(int animation)
{
    const SpriteData* blob = data;
    const AnimRecord* animations = reinterpret_cast<const AnimRecord*>(
        reinterpret_cast<const char*>(blob) + blob->animations);
    const AnimRecord* entry = animations + animation;
    Application::GetInstance();
    int total = 0;
    for (int i = 0; i < readShort(entry->count); ++i) {
        const SpriteData* frameBlob = data;
        const char* frames = reinterpret_cast<const char*>(frameBlob);
        frames += frameBlob->animationFrames;
        total += reinterpret_cast<const SpriteAnimationFrame*>(frames + (readShort(entry->firstFrame) + i) * 9)->time;
    }
    return total;
}
