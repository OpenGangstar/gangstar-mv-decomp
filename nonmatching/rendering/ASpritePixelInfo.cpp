// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/ASprite.cpp:572-624. See src/game/world/WCH-LICENSE.txt.
//
// Miami differences, from retail assembly: the serialized records are read
// bytewise (packed views), and the hit test builds a validated Rct<int>
// (src/game/core/Rct.h in WCH) instead of the weak
// ASpriteData::__rect::isIntersecting.

class ASpriteData {
public:
    struct __attribute__((packed)) Frame {
        short moduleCount, unknown2;
        int bounds[4];
        short firstModule, firstRect;  // +20
        unsigned int nameOffset;
    };
    struct __attribute__((packed)) Module {
        unsigned char kind, image;     // +0, +1
        short x, y, width, height;     // +2, +4, +6, +8 (source rectangle)
    };
    struct __attribute__((packed)) FModule {
        unsigned short module;         // +0
        short x, y;                    // +2, +4
        unsigned char unknown6, flags;
    };
    // 20-byte image record: row stride, palette offset and pixel offset.
    struct __attribute__((packed)) Image {
        unsigned int stride;           // +0
        unsigned int unknown4, unknown8;
        unsigned int palette;          // +12
        unsigned int pixels;           // +16
    };

    int imageCount, moduleCount, rectangleCount, frameCount;       // +0..+12
    int frameModuleCount, animationCount, animationFrameCount;     // +16..+24
    unsigned int images, modules, rectangles, frames;              // +28..+40
    unsigned int frameModules, animations, animationFrames;        // +44..+52
};

namespace {
inline const int& minimum(const int& first, const int& second)
{
    return second < first ? second : first;
}
inline const int& maximum(const int& first, const int& second)
{
    return first < second ? second : first;
}

// Rct<int> as in WCH core/Rct.h, with _validate and isIntersecting inlined.
struct Rct {
    Rct(int left, int top, int right, int bottom)
        : left(left), top(top), right(right), bottom(bottom)
    {
        _validate();
    }
    virtual ~Rct() {}
    void _validate()
    {
        const int orderedLeft = minimum(left, right);
        const int orderedRight = maximum(left, right);
        const int orderedTop = minimum(top, bottom);
        const int orderedBottom = maximum(top, bottom);
        left = orderedLeft;
        top = orderedTop;
        right = orderedRight;
        bottom = orderedBottom;
    }
    bool isIntersecting(int x, int y) const
    {
        return left <= x && x <= right && top <= y && y <= bottom;
    }
    int left, top, right, bottom;
};
}

class ASprite {
public:
    virtual ~ASprite();
    bool GetPixelInfoInFrame(int frame, int x, int y, int& moduleIndex, int& color);

private:
    ASpriteData* data; // +4
};

bool ASprite::GetPixelInfoInFrame(int frame, int x, int y, int& moduleIndex, int& color)
{
    const ASpriteData* blob = data;
    const char* frames = reinterpret_cast<const char*>(blob);
    frames += blob->frames;
    const ASpriteData::Frame* entry = reinterpret_cast<const ASpriteData::Frame*>(frames) + frame;
    for (int i = 0; i < entry->moduleCount; ++i) {
        const ASpriteData* recordBlob = data;
        const char* records = reinterpret_cast<const char*>(recordBlob);
        records += recordBlob->frameModules;
        const int index = entry->firstModule + i;
        const ASpriteData::FModule* record = reinterpret_cast<const ASpriteData::FModule*>(records) + index;
        const char* modules = reinterpret_cast<const char*>(recordBlob);
        modules += recordBlob->modules;
        const ASpriteData::Module* module = reinterpret_cast<const ASpriteData::Module*>(modules) + record->module;
        if (module->kind == 0) {
            Rct rect(record->x, record->y, record->x + module->width, record->y + module->height);
            if (rect.isIntersecting(x, y)) {
                const ASpriteData* imageBlob = data;
                const char* images = reinterpret_cast<const char*>(imageBlob);
                images += imageBlob->images;
                const ASpriteData::Image* image = reinterpret_cast<const ASpriteData::Image*>(images) + module->image;
                const unsigned char* line = reinterpret_cast<const unsigned char*>(imageBlob) + x
                    + image->pixels + image->stride * (module->y - record->y + y);
                const unsigned char pixel = line[module->x - record->x];
                moduleIndex = index;
                const char* bytes = reinterpret_cast<const char*>(data);
                unsigned int paletteOffset =
                    reinterpret_cast<const ASpriteData::Image*>(bytes + image->palette)->unknown4;
                color = reinterpret_cast<const unsigned int*>(bytes + paletteOffset)[pixel] & 0x00ffffffu;
                return true;
            }
        }
    }
    return false;
}
