// Adapted from WCH src/game/missions/Mission.cpp getFrameModuleRect, with
// record layouts from core/ASprite.h and core/Rct.h.
// getFrameModuleRect returns the rectangle of the occurrence-th placement
// of a module in a sprite frame (all zero when it is absent). Miami reads
// the sprite records bytewise, so the records are packed here. The Rct
// vtable is the retail weak instance; an explicit instantiation
// declaration keeps it out of this unit. The match needs the result
// assigned from a temporary Rct, with each extent added before its origin.

struct __attribute__((packed)) SpriteBounds {
    short coordinates[8];
};

struct __attribute__((packed)) SpriteFrame {
    short moduleCount;
    unsigned char unknown2[2];
    SpriteBounds bounds;
    short firstModule;
    unsigned char unknown22[2];
    unsigned int nameOffset;
};

struct __attribute__((packed)) SpriteFrameModule {
    unsigned short module;
    short x;
    short y;
    unsigned char unknown6;
    unsigned char flags;
};

struct __attribute__((packed)) SpriteModule {
    unsigned char kind;
    unsigned char unknown1[5];
    short width;
    short height;
};

class ASprite {
public:
    const SpriteFrame* GetFrame(int index) const;
    const SpriteFrameModule* GetFModule(int index) const;
    const SpriteModule* GetModule(int index) const;
};

template <class T>
struct Rct {
    Rct(T left, T top, T right, T bottom) : left(left), top(top), right(right), bottom(bottom) {}
    virtual ~Rct() {}
    T left;
    T top;
    T right;
    T bottom;
};

extern template struct Rct<int>;

Rct<int> getFrameModuleRect(ASprite* sprite, int frameIndex, int moduleIndex, int occurrence)
{
    Rct<int> result(0, 0, 0, 0);
    const SpriteFrame* frame = sprite->GetFrame(frameIndex);
    for (int i = frame->firstModule; i < frame->firstModule + frame->moduleCount; ++i) {
        const SpriteFrameModule* placement = sprite->GetFModule(i);
        if (placement->module == moduleIndex) {
            if (occurrence > 0) {
                --occurrence;
            } else {
                const SpriteModule* module = sprite->GetModule(moduleIndex);
                result = Rct<int>(placement->x, placement->y, module->width + placement->x,
                                  module->height + placement->y);
                break;
            }
        }
    }
    return result;
}
