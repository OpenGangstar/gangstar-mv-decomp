// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/ASprite.cpp:248-255. See src/game/world/WCH-LICENSE.txt.

struct SpriteBounds { int left, right, top, bottom; };

class ASpriteData {
public:
    // 28-byte frame record, read bytewise in Miami.
    struct __attribute__((packed)) Frame {
        short moduleCount, unknown2;
        SpriteBounds bounds;
        short firstModule, firstRect;
        unsigned int nameOffset;
    };
    int imageCount, moduleCount, rectangleCount, frameCount;       // +0..+12
    int frameModuleCount, animationCount, animationFrameCount;     // +16..+24
    unsigned int images, modules, rectangles, frames;              // +28..+40
    unsigned int frameModules, animations, animationFrames;        // +44..+52
};

namespace {
// Element offset on the blob base first, then the section offset.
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
    void PaintFModule(int frame, int module, int x, int y, int flags) const;
    void PaintFrame(int frame, int x, int y, int flags) const;

private:
    ASpriteData* data; // +4
};

void ASprite::PaintFrame(int frame, int x, int y, int flags) const
{
    const ASpriteData::Frame* entry = sectionRecord<ASpriteData::Frame>(data, data->frames, frame);
    short count = entry->moduleCount;
    for (int i = 0; i < count; ++i)
        PaintFModule(frame, i, x, y, flags);
}
