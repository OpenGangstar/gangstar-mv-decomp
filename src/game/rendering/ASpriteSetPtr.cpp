// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/ASprite.cpp:76. See src/game/world/WCH-LICENSE.txt.
// Miami additionally byte-swaps the attached data in place.

class ASpriteData {
public:
    void Swap();
};

class ASprite {
public:
    void _setPtr(unsigned char* bytes);

private:
    void* vtable;      // +0x00
    ASpriteData* data; // +0x04
};

void ASprite::_setPtr(unsigned char* bytes)
{
    data = reinterpret_cast<ASpriteData*>(bytes);
    if (data)
        data->Swap();
}
