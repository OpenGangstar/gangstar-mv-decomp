// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/ASprite.cpp and src/game/core/ASpriteData.h.
// MIT notice retained in src/game/rendering/WCH-LICENSE.txt.
class Application {
public:
    static Application* GetInstance();
};

// Miami data-header words agree with the existing ASpriteData.cpp view.
// Semantic names and complete class declarations remain provisional.
struct ASpriteData {
    int imageCount, moduleCount, rectangleCount, frameCount;
    int frameModuleCount, animationCount, animationFrameCount;
    unsigned int images, modules, rectangles, frames, frameModules;
    unsigned int animations, animationFrames;
    struct __attribute__((packed)) Anim {
        short count, firstFrame;
        unsigned int unknown4, nameOffset;
    };
};

// Only the observed primary vtable word and data pointer prefix are modeled.
class ASprite {
    const void* vtable;
    const ASpriteData* data;
public:
    int GetAnimDuration(int animation);
};

int ASprite::GetAnimDuration(int animation)
{
    const ASpriteData* blob = data;
    const ASpriteData::Anim* animations = reinterpret_cast<const ASpriteData::Anim*>(
        reinterpret_cast<const unsigned char*>(blob) + blob->animations);
    const ASpriteData::Anim* entry = animations + animation;
    Application::GetInstance();
    int total = 0;
    for (int i = 0; i < entry->count; ++i) {
        const ASpriteData* frameBlob = data;
        const char* frames = reinterpret_cast<const char*>(frameBlob);
        frames += frameBlob->animationFrames;
        const unsigned char* frame = reinterpret_cast<const unsigned char*>(frames)
            + (entry->firstFrame + i) * 9;
        total += static_cast<unsigned int>(frame[2])
            | (static_cast<unsigned int>(frame[3]) << 8);
    }
    return total;
}
