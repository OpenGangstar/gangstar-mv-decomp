// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/ASprite.cpp:540-570. See src/game/world/WCH-LICENSE.txt.
//
// Miami reads the serialized records bytewise, so the record views are
// packed: 28-byte frames, 8-byte frame modules and 10-byte modules.

struct SpriteBounds { int left, right, top, bottom; };

class ASpriteData {
public:
    struct __attribute__((packed)) Frame {
        short moduleCount, unknown2;
        SpriteBounds bounds;
        short firstModule, firstRect;  // +20
        unsigned int nameOffset;
    };
    struct __attribute__((packed)) Module {
        unsigned char kind, image;
        short x, y, width, height;     // width +6, height +8
    };
    struct __attribute__((packed)) FModule {
        unsigned short module;         // +0
        short x, y;                    // +2, +4
        unsigned char unknown6, flags; // flags +7
    };

    int imageCount, moduleCount, rectangleCount, frameCount;       // +0..+12
    int frameModuleCount, animationCount, animationFrameCount;     // +16..+24
    unsigned int images, modules, rectangles, frames;              // +28..+40
    unsigned int frameModules, animations, animationFrames;        // +44..+52
};

class ASprite {
public:
    virtual ~ASprite();
    void PaintModule(int module, int x, int y, int flags) const;
    void PaintFModule(int frame, int module, int x, int y, int flags) const;
    void PaintFrame(int frame, int x, int y, int flags) const;

private:
    ASpriteData* data; // +4
};

namespace {
// Serialized record address: element offset on the blob base first, then
// the section offset (Miami's observed add order for frames and modules).
template<class T>
inline const T* sectionRecord(const ASpriteData* blob, unsigned int section, int index)
{
    const char* element = reinterpret_cast<const char*>(blob) + index * static_cast<int>(sizeof(T));
    return reinterpret_cast<const T*>(element + section);
}
}

void ASprite::PaintFModule(int frame, int module, int x, int y, int flags) const
{
    const ASpriteData* blob = data;
    const ASpriteData::Frame* entry = sectionRecord<ASpriteData::Frame>(blob, blob->frames, frame);
    int index = entry->firstModule + module;
    const ASpriteData::FModule* frameModules = reinterpret_cast<const ASpriteData::FModule*>(
        reinterpret_cast<const unsigned char*>(blob) + blob->frameModules);
    const ASpriteData::FModule* record = frameModules + index;
    int moduleIndex = record->module;
    // Module flags moved into the transform-flag nibble; bit 7 marks a nested frame.
    int transform = (record->flags & 15) << 4;
    if (transform & 0x80) {
        PaintFrame(moduleIndex, x + record->x, y + record->y, flags ^ transform);
    } else {
        int flipX = flags & 16;
        int px = flipX ? x - record->x : x + record->x;
        int flipY = flags & 32;
        int py = flipY ? y - record->y : y + record->y;
        if (flipX)
            px -= sectionRecord<ASpriteData::Module>(blob, blob->modules, moduleIndex)->width;
        if (flipY)
            py -= sectionRecord<ASpriteData::Module>(blob, blob->modules, moduleIndex)->height;
        PaintModule(moduleIndex, px, py, flags ^ transform);
    }
}
