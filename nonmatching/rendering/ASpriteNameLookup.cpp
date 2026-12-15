// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/ASprite.cpp:328-437. See src/game/world/WCH-LICENSE.txt.
//
// Miami reads the 32-bit relative name offsets with byte loads, so the
// animation (12-byte, name at +8) and frame (28-byte, name at +24) records
// are packed views. Counts: frameCount +12, animationCount +20.

extern "C" int strcmp(const char*, const char*);

struct SpriteBounds { int left, right, top, bottom; };

class ASpriteData {
public:
    struct __attribute__((packed)) Frame {
        short moduleCount, unknown2;
        SpriteBounds bounds;
        short firstModule, firstRect;
        unsigned int nameOffset;
    };
    struct __attribute__((packed)) Anim {
        short count, firstFrame;
        unsigned int unknown4, nameOffset;
    };

    int imageCount, moduleCount, rectangleCount, frameCount;       // +0..+12
    int frameModuleCount, animationCount, animationFrameCount;     // +16..+24
    unsigned int images, modules, rectangles, frames;              // +28..+40
    unsigned int frameModules, animations, animationFrames;        // +44..+52
};

class ASprite {
public:
    virtual ~ASprite();
    int GetAnimIdx(const char* name);
    int GetFrameIdx(const char* name);

private:
    ASpriteData* data; // +4
};

int ASprite::GetAnimIdx(const char* name)
{
    ASpriteData* bytes = data;
    int count = bytes->animationCount;
    for (int index = 0; index < count; ++index) {
        const ASpriteData::Anim* animations = reinterpret_cast<const ASpriteData::Anim*>(
            reinterpret_cast<const unsigned char*>(bytes) + bytes->animations);
        const char* animationName = reinterpret_cast<const char*>(bytes) + animations[index].nameOffset;
        if (strcmp(name, animationName) == 0)
            return index;
    }
    return -1;
}

int ASprite::GetFrameIdx(const char* name)
{
    ASpriteData* bytes = data;
    int count = bytes->frameCount;
    for (int index = 0; index < count; ++index) {
        const ASpriteData::Frame* frames = reinterpret_cast<const ASpriteData::Frame*>(
            reinterpret_cast<const unsigned char*>(bytes) + bytes->frames);
        const char* frameName = reinterpret_cast<const char*>(bytes) + frames[index].nameOffset;
        if (strcmp(name, frameName) == 0)
            return index;
    }
    return -1;
}
