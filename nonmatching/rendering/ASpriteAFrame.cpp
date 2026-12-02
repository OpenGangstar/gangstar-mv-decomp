// Adapted from gangstar-wch-decomp commit
// 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/ASprite.cpp and src/game/core/ASpriteData.h.
// License retained in ../../src/game/rendering/WCH-LICENSE.txt.
class Application {
public:
    static Application* GetInstance();
};

// Partial storage views. Only accessed offsets and record strides are
// established here; other field meanings follow the reference provisionally.
struct SpriteAnimationView {
    short count, firstFrame;
    unsigned int unknown4, nameOffset;
} __attribute__((packed));

struct SpriteAFrameView {
    unsigned short unknown0, duration, unknown4, unknown6;
    unsigned char flags;
} __attribute__((packed));

struct SpriteDataView {
    int imageCount, moduleCount, rectangleCount, frameCount;
    int frameModuleCount, animationCount, animationFrameCount;
    unsigned int images, modules, rectangles, frames, frameModules;
    unsigned int animations, animationFrames;
};

class ASprite {
    const void* vtable;
    SpriteDataView* data;
public:
    int GetAFrame(int animation, int time);
};

int ASprite::GetAFrame(int animation, int time)
{
    const SpriteDataView* blob = data;
    const SpriteAnimationView* animations = reinterpret_cast<const SpriteAnimationView*>(
        reinterpret_cast<const unsigned char*>(blob) + blob->animations);
    const SpriteAnimationView* entry = animations + animation;
    Application::GetInstance();
    short count = entry->count;
    if (count > 0) {
        const SpriteDataView* frameBlob = data;
        const char* frames = reinterpret_cast<const char*>(frameBlob) + frameBlob->animationFrames;
        int total = 0;
        for (int i = 0; i < count; ++i) {
            total += reinterpret_cast<const SpriteAFrameView*>(
                frames + (entry->firstFrame + i) * 9)->duration;
            if (__builtin_expect(time < total, 0))
                return i;
        }
    }
    return count - 1;
}
