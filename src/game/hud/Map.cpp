// The Map.cpp translation unit (file symbol 3416, Game/HUD/Elements/Map.cpp),
// reconstructed from Miami retail assembly. Map::clean is adapted from
// gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/Map.cpp:24; see src/game/world/WCH-LICENSE.txt.
//
// Merged from hud-map-clean, hud-map-instance and map-destructors. Map::draw is open (see
// nonmatching/hud/MapDraw.md).
//
// Map is a lazily created singleton stored in the global gMap. It is not
// polymorphic: it holds a map texture handle at +0 and a material at +76 whose
// two shader parameter IDs are cached at +80/+82.

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

void* CustomAlloc(unsigned int size, const char* filename, int line, int category);

inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

namespace glitch {
class IReferenceCounted {
public:
    void** vtable;       // +0
    int referenceCount;  // +4

    bool drop() const;
};

namespace video {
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
    }
    // The test reads the field of setMagFilter, as retail does.
    void setMipFilter(unsigned int filter)
    {
        if (((samplerState >> 21) & 7) != filter) {
            samplerState = (samplerState & ~(7u << 24)) | (filter << 24);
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

enum E_MATERIAL_TYPE { EMT_SOLID };
enum E_SHADER_PARAMETER_TYPE { ESPT_NONE };

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index) const;
};

class CMaterial {
public:
    int referenceCount;           // +0
    CMaterialRenderer* renderer;  // +4
};
}  // namespace video
}  // namespace glitch

namespace boost {
template<class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px)
            ++px->referenceCount;
    }
    ~intrusive_ptr();
    intrusive_ptr& operator=(const intrusive_ptr& other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr& other)
    {
        T* temporary = px;
        px = other.px;
        other.px = temporary;
    }
    T* operator->() const { return px; }

    T* px;
};

// The texture handle's release is inlined; the material's is not.
template<>
inline intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr()
{
    if (px)
        px->drop();
}
}  // namespace boost

namespace glitch {
namespace video {
class CTextureManager {
public:
    void removeTexture(boost::intrusive_ptr<ITexture>& texture);
    boost::intrusive_ptr<ITexture> getTexture(const char* filename, const char* name);
};

class CMaterialRendererManager {
public:
    boost::intrusive_ptr<CMaterial> createMaterialInstance(E_MATERIAL_TYPE type);
};
}  // namespace video
}  // namespace glitch

struct HudVideoDriver {
    unsigned char unknown0[220];
    glitch::video::CMaterialRendererManager* materialRendererManager;  // +220
    glitch::video::CTextureManager* textureManager;                    // +224
};

struct HudDevice {
    unsigned char unknown0[16];
    HudVideoDriver* videoDriver;  // +16
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    HudDevice* device;  // +0x179bc
};

class Map {
public:
    enum eMapType { MAP_CITY, MAP_PRISON };

    Map();
    ~Map();
    static Map* getGMapInstance();
    static void FreeInstance();
    static Map* getInstance();
    void clean();
    void setMap(eMapType type);

private:
    boost::intrusive_ptr<glitch::video::ITexture> texture;    // +0
    float unknown4;
    float unknown8;
    float unknown12;
    float unknown16;
    int unknown20;
    int unknown24;
    int unknown28;
    int unknown32;
    int unknown36;
    int unknown40;
    float unknown44;
    float unknown48;
    float unknown52;
    float unknown56;
    float unknown60;
    float unknown64;
    float pixelsPerUnit;                                       // +68
    float unitsPerPixel;                                       // +72
    boost::intrusive_ptr<glitch::video::CMaterial> material;  // +76
    unsigned short colorParameter;                             // +80
    unsigned short textureParameter;                           // +82
};

extern Map* gMap;

// The source path is a plain literal, as in WCH; it lands in the pooled
// .rodata.str1.4 at its retail address in CarBar.cpp's .rodata.

Map* Map::getGMapInstance()
{
    return gMap;
}

// Guards each step of the device/driver lookup (including the 0xfeeefeee
// freed-heap marker) and releases the texture handle.
void Map::clean()
{
    if (!texture.px)
        return;
    Application* app = Application::GetInstance();
    if (app) {
        HudDevice* device = app->device;
        if (device != reinterpret_cast<HudDevice*>(0xfeeefeee)) {
            if (device) {
                HudVideoDriver* driver = device->videoDriver;
                if (driver)
                    driver->textureManager->removeTexture(texture);
            }
        }
    }
    glitch::video::ITexture* old = texture.px;
    texture.px = 0;
    if (old)
        old->drop();
}

Map::~Map()
{
    clean();
    gMap = 0;
}

void Map::FreeInstance()
{
    if (gMap)
        delete gMap;
    gMap = 0;
}

// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/Map.cpp:99. It stands before the constructor because GCC then expands it after
// getInstance, which puts its file names after the source path in the string pool, as in retail.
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
        map->setMipFilter(2);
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

Map::Map()
    : unknown12(0.0f), unknown16(0.0f),
      unknown20(0), unknown24(0), unknown28(0), unknown32(0), unknown36(0), unknown40(0),
      unknown44(0.0f), unknown48(0.0f), unknown52(0.0f), unknown56(0.0f), unknown60(0.0f),
      unknown64(0.0f), colorParameter(0), textureParameter(0)
{
    gMap = this;
    material = Application::GetInstance()->device->videoDriver->materialRendererManager
        ->createMaterialInstance(static_cast<glitch::video::E_MATERIAL_TYPE>(7));
    colorParameter = material->renderer->getParameterID(
        static_cast<glitch::video::E_SHADER_PARAMETER_TYPE>(3), 0);
    textureParameter = material->renderer->getParameterID(
        static_cast<glitch::video::E_SHADER_PARAMETER_TYPE>(2), 0);
}

Map* Map::getInstance()
{
    if (!gMap)
        gMap = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\HUD\\Elements\\Map.cpp", 23, 1) Map();
    return gMap;
}
