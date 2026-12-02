// Adapted from WCH 69988911f45f44aa0abe5305ed57be7161e1d984,
// rendering/ASprite.cpp and core/ASprite{,Data}.h; MIT notice in WCH-LICENSE.txt.
// Observed isolated prefixes/record strides only; see ASprite-const-getters.md.
struct SpriteBounds { int left, right, top, bottom; };
struct SpriteFrame {
    short moduleCount, unknown2;
    SpriteBounds bounds;
    short firstModule, unknown22;
    unsigned int nameOffset;
};
struct SpriteFrameModule {
    unsigned short module;
    short x, y;
    unsigned char unknown6, flags;
};
struct SpriteModule {
    unsigned char kind, unknown1;
    short unknown2, unknown4, width, height;
};
struct SpriteData {
    int imageCount, moduleCount, rectangleCount, frameCount;
    int frameModuleCount, animationCount, animationFrameCount;
    unsigned int images, modules, rectangles, frames, frameModules, animations, animationFrames;
};
class ASpriteData {
public:
    struct Anim { short count, firstFrame; unsigned int unknown4, nameOffset; };
    struct Frame {
        short moduleCount, unknown2;
        SpriteBounds bounds;
        short firstModule, unknown22;
        unsigned int nameOffset;
    };
    struct Module {
        unsigned char kind, unknown1;
        short unknown2, unknown4, width, height;
    };
    struct FModule {
        unsigned short module;
        short x, y;
        unsigned char unknown6, flags;
    };
    int imageCount, moduleCount, rectangleCount, frameCount;
    int frameModuleCount, animationCount, animationFrameCount;
    unsigned int images, modules, rectangles, frames, frameModules, animations, animationFrames;
};
class ASprite {
public:
    virtual ~ASprite(); // declaration only: actual constructor installs vptr0, data4.
    const ASpriteData::Anim* GetAnim(int) const;
    const unsigned char* GetAFrame(int) const;
    const SpriteFrame* GetFrame(int) const;
    const SpriteFrameModule* GetFModule(int) const;
    const SpriteModule* GetModule(int) const;
private:
    SpriteData* data;
};

const ASpriteData::Anim* ASprite::GetAnim(int index) const
{
    const ASpriteData* spriteData = reinterpret_cast<const ASpriteData*>(data);
    const ASpriteData::Anim* animations = reinterpret_cast<const ASpriteData::Anim*>(
        reinterpret_cast<const unsigned char*>(spriteData) + spriteData->animations);
    return animations + index;
}

const unsigned char* ASprite::GetAFrame(int index) const
{
    // Opaque array view records the actual nine-byte serialized stride.
    typedef unsigned char FrameBytes[9];
    const FrameBytes* frames = reinterpret_cast<const FrameBytes*>(
        reinterpret_cast<const unsigned char*>(data) + data->animationFrames);
    return reinterpret_cast<const unsigned char*>(frames + index);
}

const SpriteFrame* ASprite::GetFrame(int index) const
{
    const ASpriteData* blob = reinterpret_cast<const ASpriteData*>(data);
    const ASpriteData::Frame* frames = reinterpret_cast<const ASpriteData::Frame*>(
        reinterpret_cast<const char*>(blob) + blob->frames);
    return reinterpret_cast<const SpriteFrame*>(frames + index);
}

const SpriteFrameModule* ASprite::GetFModule(int index) const
{
    const ASpriteData* blob = reinterpret_cast<const ASpriteData*>(data);
    const ASpriteData::FModule* modules = reinterpret_cast<const ASpriteData::FModule*>(
        reinterpret_cast<const unsigned char*>(blob) + blob->frameModules);
    return reinterpret_cast<const SpriteFrameModule*>(modules + index);
}

const SpriteModule* ASprite::GetModule(int index) const
{
    const ASpriteData* spriteData = reinterpret_cast<const ASpriteData*>(data);
    const ASpriteData::Module* modules = reinterpret_cast<const ASpriteData::Module*>(
        reinterpret_cast<const unsigned char*>(spriteData) + spriteData->modules);
    return reinterpret_cast<const SpriteModule*>(modules + index);
}
