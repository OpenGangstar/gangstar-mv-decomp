// The Map.cpp translation unit (file symbol 3416, Game/HUD/Elements/Map.cpp),
// reconstructed from Miami retail assembly. Map::clean is adapted from
// gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/Map.cpp:24; see src/game/world/WCH-LICENSE.txt.
//
// Merged from hud-map-clean, hud-map-instance and map-destructors.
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

template <class T>
struct vector2d {
    vector2d() {}
    vector2d(T x, T y) : X(x), Y(y) {}
    T X, Y;
};

template <class T>
struct dimension2d {
    dimension2d(T width, T height) : Width(width), Height(height) {}
    T Width, Height;
};

template <class T>
struct rect {
    rect() {}
    rect(T x, T y, T x2, T y2) : UpperLeftCorner(x, y), LowerRightCorner(x2, y2) {}
    rect(const vector2d<T>& position, const dimension2d<T>& size)
        : UpperLeftCorner(position), LowerRightCorner(position.X + size.Width, position.Y + size.Height) {}
    T getWidth() const { return LowerRightCorner.X - UpperLeftCorner.X; }
    T getHeight() const { return LowerRightCorner.Y - UpperLeftCorner.Y; }
    vector2d<T> UpperLeftCorner, LowerRightCorner;
};

template <class T>
struct CMatrix4 {
    T M[16];
    bool definitelyIdentityMatrix;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

extern "C" int abs(int value);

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
    unsigned char getTechnique() const;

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
    T* get() const { return px; }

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

namespace glitch {
namespace video {
class CVertexAttributeMap;

struct SColor {
    SColor(unsigned char alpha, unsigned char red, unsigned char green, unsigned char blue)
        : b(blue), g(green), r(red), a(alpha) {}
    unsigned char b, g, r, a;
};

class IVideoDriver {
public:
    void setMaterial(const boost::intrusive_ptr<CMaterial>& material, unsigned char technique,
                     const boost::intrusive_ptr<CVertexAttributeMap>* attributes);
};
}  // namespace video
}  // namespace glitch

// glitch::core::buildTextureTransform<float>(float, const vector2d<float>&,
// const vector2d<float>&, const vector2d<float>&).
extern "C" glitch::core::CMatrix4<float> _ZN6glitch4core21buildTextureTransformIfEENS0_8CMatrix4IT_EES3_RKNS0_8vector2dIS3_EES8_S8_(
    float rotate, const glitch::core::vector2d<float>& center,
    const glitch::core::vector2d<float>& translate, const glitch::core::vector2d<float>& scale);

// IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> >::setParameter(
// unsigned short, unsigned int, const CMatrix4<float>&).
extern "C" bool _ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterEtjRKNS_4core8CMatrix4IfEE(
    glitch::video::CMaterial* material, unsigned short id, unsigned int index,
    const glitch::core::CMatrix4<float>& value);

// IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> >::setParameter<
// intrusive_ptr<ITexture> >(unsigned short, unsigned int, const intrusive_ptr<ITexture>&).
extern "C" bool _ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_(
    glitch::video::CMaterial* material, unsigned short id, unsigned int index,
    const boost::intrusive_ptr<glitch::video::ITexture>& value);

struct HudVideoDriver : public glitch::video::IVideoDriver {
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void unknownSlot9();
    virtual void unknownSlot10();
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void draw2DImage(const glitch::core::rect<int>& destination, const glitch::core::rect<int>& source,
                             const glitch::video::SColor* colors, bool useAlphaChannel);  // slot 13 (+52)

    unsigned char unknown4[216];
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
    void GetScreenScaleFactors(float& scaleX, float& scaleY) const;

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
    void draw();

private:
    static int s_iPadOffSet;

    boost::intrusive_ptr<glitch::video::ITexture> texture;    // +0
    float rotation;                                            // +4
    float zoom;                                                // +8
    float centerX;                                             // +12
    float centerY;                                             // +16
    int x;                                                     // +20
    int y;                                                     // +24
    glitch::core::rect<int> source;                            // +28
    float unknown44;
    float unknown48;
    float unknown52;
    float unknown56;
    float unknown60;
    float unknown64;
    float pixelsPerUnit;                                       // +68
    float unitsPerPixel;                                       // +72
    boost::intrusive_ptr<glitch::video::CMaterial> material;  // +76
    unsigned short matrixParameter;                            // +80
    unsigned short textureParameter;                           // +82
};

Map* gMap = 0;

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
    : centerX(0.0f), centerY(0.0f), x(0), y(0),
      source(0, 0, 0, 0),
      unknown44(0.0f), unknown48(0.0f), unknown52(0.0f), unknown56(0.0f), unknown60(0.0f),
      unknown64(0.0f), matrixParameter(0), textureParameter(0)
{
    gMap = this;
    material = Application::GetInstance()->device->videoDriver->materialRendererManager
        ->createMaterialInstance(static_cast<glitch::video::E_MATERIAL_TYPE>(7));
    matrixParameter = material->renderer->getParameterID(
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

// Draws the visible part of the map texture. The material's texture matrix rotates and zooms the
// texture around the centre, and the destination is scaled to the screen. A map on the top edge
// (y == 0) records its horizontal scaling offset in s_iPadOffSet and keeps its unscaled x.
void Map::draw()
{
    Application* application = Application::GetInstance();
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    application->GetScreenScaleFactors(scaleX, scaleY);
    Application::GetInstance();

    glitch::core::CMatrix4<float> matrix =
        _ZN6glitch4core21buildTextureTransformIfEENS0_8CMatrix4IT_EES3_RKNS0_8vector2dIS3_EES8_S8_(
            rotation, glitch::core::vector2d<float>(centerX, centerY),
            glitch::core::vector2d<float>(centerX * (1.0f - zoom), centerY * (1.0f - zoom)),
            glitch::core::vector2d<float>(zoom, zoom));
    _ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterEtjRKNS_4core8CMatrix4IfEE(
        material.get(), matrixParameter, 0, matrix);
    _ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_(
        material.get(), textureParameter, 0, texture);

    HudVideoDriver* driver = Application::GetInstance()->device->videoDriver;
    driver->setMaterial(material, material.get() ? material->getTechnique() : 255, 0);

    glitch::core::dimension2d<int> size(source.getWidth(), source.getHeight());
    int width = abs(size.Width);
    int height = abs(size.Height);
    glitch::core::rect<int> area(glitch::core::vector2d<int>(x, y),
        glitch::core::dimension2d<int>(width, height));
    glitch::video::SColor colors[4] = {
        glitch::video::SColor(0xff, 0xff, 0xff, 0xff), glitch::video::SColor(0xff, 0xff, 0xff, 0xff),
        glitch::video::SColor(0xff, 0xff, 0xff, 0xff), glitch::video::SColor(0xff, 0xff, 0xff, 0xff)};
    glitch::core::rect<int> destination;
    destination.UpperLeftCorner.X = static_cast<int>(static_cast<float>(area.UpperLeftCorner.X) * scaleX);
    destination.UpperLeftCorner.Y = static_cast<int>(static_cast<float>(area.UpperLeftCorner.Y) * scaleY);
    destination.LowerRightCorner.X = static_cast<int>(scaleX * static_cast<float>(area.LowerRightCorner.X));
    destination.LowerRightCorner.Y = static_cast<int>(scaleY * static_cast<float>(area.LowerRightCorner.Y));
    if (area.UpperLeftCorner.Y == 0) {
        s_iPadOffSet = destination.UpperLeftCorner.X - area.UpperLeftCorner.X;
        destination.LowerRightCorner.X -= s_iPadOffSet;
        destination.UpperLeftCorner.X = x;
    }
    Application::GetInstance()->device->videoDriver->draw2DImage(destination, source, colors, false);
}

int Map::s_iPadOffSet = 0;
