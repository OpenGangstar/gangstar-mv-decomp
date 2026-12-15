// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/ASprite.cpp:75, 85-86, 203-206 and
// src/game/rendering/ASpriteData.cpp (Debug). See src/game/world/WCH-LICENSE.txt.

struct SpriteBounds { int left, right, top, bottom; };

struct SpriteFrame {
    short moduleCount, unknown2;
    SpriteBounds bounds;               // +4
};

class ASpriteData {
public:
    void Debug();
};

class ASprite {
public:
    void _trace(const char* text) const;
    int GetModuleIdx(const char* name);
    void MakeImage(int image, unsigned int flags);
    const SpriteFrame* GetFrame(int frame) const;
    const SpriteBounds& GetFrameBoundingRect(int frame) const;
};

void ASprite::_trace(const char*) const {}

int ASprite::GetModuleIdx(const char*) { return -1; }

void ASprite::MakeImage(int, unsigned int) {}

const SpriteBounds& ASprite::GetFrameBoundingRect(int frame) const
{
    return GetFrame(frame)->bounds;
}

void ASpriteData::Debug() {}
