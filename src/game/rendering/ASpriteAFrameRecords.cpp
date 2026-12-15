// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/ASprite.cpp:195-214 and 320-326. See src/game/world/WCH-LICENSE.txt.
//
// Miami reads every 16-bit serialized record field with byte loads, so the
// record views below are packed. Section offsets follow the verified
// ASpriteData constructor/getter views (+36 rectangles, +40 frames,
// +44 frame modules, +48 animations, +52 animation frames).

struct SpriteBounds { int left, right, top, bottom; };

class ASpriteData {
public:
    // 28-byte frame record; firstModule at +20, first rectangle at +22.
    struct __attribute__((packed)) Frame {
        short moduleCount, unknown2;
        SpriteBounds bounds;
        short firstModule, firstRect;
        unsigned int nameOffset;
    };
    // 12-byte animation record; firstFrame at +2.
    struct __attribute__((packed)) Anim {
        short count, firstFrame;
        unsigned int unknown4, nameOffset;
    };
    // 8-byte frame-module record; module index at +0.
    struct __attribute__((packed)) FModule {
        unsigned short module;
        short x, y;
        unsigned char unknown6, flags;
    };
    // 9-byte animation-frame record: frame at +0, time at +2, flags at +8.
    struct __attribute__((packed)) AFrame {
        unsigned short frame, time, unknown4, unknown6;
        unsigned char flags;
    };

    int imageCount, moduleCount, rectangleCount, frameCount;       // +0..+12
    int frameModuleCount, animationCount, animationFrameCount;     // +16..+24
    unsigned int images, modules, rectangles, frames;              // +28..+40
    unsigned int frameModules, animations, animationFrames;        // +44..+52
};

namespace {
// Serialized record address: the element offset is applied to the blob
// base first and the section offset second, as in every Miami record read.
template<class T>
inline const T* sectionRecord(const ASpriteData* blob, unsigned int section, int index)
{
    const char* element = reinterpret_cast<const char*>(blob) + index * static_cast<int>(sizeof(T));
    return reinterpret_cast<const T*>(element + section);
}
}

class ASprite {
public:
    virtual ~ASprite();
    int GetModuleFromAFrame(int frame, int module) const;
    int GetFrameFromAFrame(int animation, int frame) const;
    int GetAFrameTime(int animation, int frame) const;

private:
    ASpriteData* data; // +4
};

int ASprite::GetModuleFromAFrame(int frame, int module) const
{
    const ASpriteData::Frame* entry = sectionRecord<ASpriteData::Frame>(data, data->frames, frame);
    int index = entry->firstModule + module;
    return sectionRecord<ASpriteData::FModule>(data, data->frameModules, index)->module;
}

int ASprite::GetFrameFromAFrame(int animation, int frame) const
{
    const ASpriteData::Anim* entry = sectionRecord<ASpriteData::Anim>(data, data->animations, animation);
    int index = entry->firstFrame + frame;
    return sectionRecord<ASpriteData::AFrame>(data, data->animationFrames, index)->frame;
}

int ASprite::GetAFrameTime(int animation, int frame) const
{
    const ASpriteData::Anim* entry = sectionRecord<ASpriteData::Anim>(data, data->animations, animation);
    int index = entry->firstFrame + frame;
    return sectionRecord<ASpriteData::AFrame>(data, data->animationFrames, index)->time;
}
