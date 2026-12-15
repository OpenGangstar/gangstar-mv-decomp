// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/ASprite.cpp:50-96 and 377-385. See src/game/world/WCH-LICENSE.txt.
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

class ASprite {
public:
    virtual ~ASprite();
    static int GetTransformFromFlags(unsigned int flags);
    void _erasePtr();
    const ASpriteData::Frame* GetFrame(int frame) const;
    const SpriteBounds* GetFrameRect(int frame, int rectangle) const;

private:
    ASpriteData* data; // +4
    bool ownsData;     // +8
};

int ASprite::GetTransformFromFlags(unsigned int flags)
{
    if (flags & 16) {
        if (flags & 32)
            return 2;
        return 1;
    }
    if (flags & 32)
        return 3;
    return 0;
}

const SpriteBounds* ASprite::GetFrameRect(int frameIndex, int rectangle) const
{
    const ASpriteData::Frame* frame = GetFrame(frameIndex);
    int index = frame->firstRect + rectangle;
    const SpriteBounds* rectangles = reinterpret_cast<const SpriteBounds*>(
        reinterpret_cast<const unsigned char*>(data) + data->rectangles);
    return rectangles + index;
}

void ASprite::_erasePtr()
{
    if (ownsData) {
        delete[] reinterpret_cast<unsigned char*>(data);
        data = 0;
        ownsData = false;
    }
    data = 0;
}
