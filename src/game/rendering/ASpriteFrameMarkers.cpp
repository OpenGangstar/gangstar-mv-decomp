// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/ASprite.cpp:221-246. See src/game/world/WCH-LICENSE.txt.
//
// Miami's frame and frame-module records are read bytewise (packed views).
// A frame module whose flags carry bit 3 references a nested frame; module
// kind 5 marks a marker module.

struct SpriteBounds { int left, right, top, bottom; };

struct __attribute__((packed)) SpriteFrame {
    short moduleCount, unknown2;   // +0
    SpriteBounds bounds;           // +4
    short firstModule, firstRect;  // +20
    unsigned int nameOffset;       // +24
};
struct __attribute__((packed)) SpriteFrameModule {
    unsigned short module;         // +0
    short x, y;                    // +2
    unsigned char unknown6, flags; // +6
};
struct SpriteModule {
    unsigned char kind, unknown1;
    short unknown2, unknown4, width, height;
};

class ASprite {
public:
    virtual ~ASprite();
    const SpriteFrame* GetFrame(int frame) const;
    const SpriteFrameModule* GetFModule(int index) const;
    const SpriteModule* GetModule(int module) const;
    void GetFrameMarkers(int frame, int* output) const;
    int GetNumberOfFrameMarkers(int frame) const;
};

void ASprite::GetFrameMarkers(int frame, int* output) const
{
    const SpriteFrame* entry = GetFrame(frame);
    if (entry->moduleCount <= 0)
        return;
    int* cursor = output;
    for (int i = 0; i < entry->moduleCount; ++i) {
        const SpriteFrameModule* record = GetFModule(entry->firstModule + i);
        if (!(((record->flags & 15) << 4) & 0x80) && GetModule(record->module)->kind == 5) {
            *cursor++ = record->x;
            *cursor++ = record->y;
        }
    }
}

int ASprite::GetNumberOfFrameMarkers(int frame) const
{
    const SpriteFrame* entry = GetFrame(frame);
    int count = 0;
    for (int i = 0; i < entry->moduleCount; ++i) {
        const SpriteFrameModule* record = GetFModule(entry->firstModule + i);
        if (!(((record->flags & 15) << 4) & 0x80) && GetModule(record->module)->kind == 5)
            ++count;
    }
    return count;
}
