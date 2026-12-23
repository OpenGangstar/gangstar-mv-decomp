// Nonmatching candidate for Map::setMap(Map::eMapType) (0x2bb218, 400 bytes), see MapSetMap.md.
// Compile inside src/game/hud/Map.cpp. IReferenceCounted needs a vtable pointer (+0) and
// int referenceCount (+4); CTextureManager needs
// boost::intrusive_ptr<ITexture> getTexture(const char*, const char*); Map needs
// enum eMapType { MAP_CITY, MAP_PRISON }, float pixelsPerUnit (+68) and unitsPerPixel (+72).
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/Map.cpp:99; see src/game/world/WCH-LICENSE.txt.

class ITexture : public IReferenceCounted {
public:
    // Two three-bit filters share the sampler word; each change marks its own dirty bit.
    void setMinFilter(unsigned int filter)
    {
        if (((samplerState >> 18) & 7) != filter) {
            samplerState = (samplerState & ~(7u << 18)) | (filter << 18);
            dirty |= 0x10;
        }
    }
    void setMagFilter(unsigned int filter)
    {
        if (((samplerState >> 21) & 7) != filter) {
            samplerState = (samplerState & ~(7u << 21)) | (filter << 21);
            dirty |= 0x20;
        }
        if (((samplerState >> 21) & 7) == 0) {
            samplerState = (samplerState & ~(7u << 24)) | (2u << 24);
            dirty |= 0x40;
        }
    }

    unsigned char unknown8[0x24 - 0x8];
    int width;                          // +36
    unsigned char unknown40[0x3c - 0x28];
    unsigned int samplerState;          // +60
    unsigned char unknown64[4];
    unsigned short dirty;               // +68
};

void Map::setMap(eMapType type)
{
    HudVideoDriver* driver = Application::GetInstance()->device->videoDriver;
    if (type != MAP_PRISON) {
        if (texture.px)
            driver->textureManager->removeTexture(texture);
        texture = driver->textureManager->getTexture("./minimap_map.bmp", 0);
        glitch::video::ITexture* map = texture.px;
        map->setMinFilter(2);
        map->setMagFilter(2);
        unknown60 = -104820.0f;
        unknown64 = -112900.0f;
        unknown44 = unknown60;
        unknown48 = unknown64;
        unknown52 = 95180.0f;
        unknown56 = 87100.0f;
    } else {
        if (texture.px)
            driver->textureManager->removeTexture(texture);
        texture = driver->textureManager->getTexture("./prison_map.bmp", 0);
        unknown60 = 184700.0f;
        unknown64 = 6000.0f;
        unknown44 = unknown60;
        unknown48 = unknown64;
        unknown52 = 190700.0f;
        unknown56 = 12000.0f;
    }
    float width = static_cast<float>(texture->width);
    pixelsPerUnit = width / (unknown52 - unknown44);
    unitsPerPixel = (unknown52 - unknown44) / width;
}
