// Constructors and destructors of the Miami HUD map (gMap). Map is not
// polymorphic: it holds a map texture handle at +0 and a material at +76
// whose two shader parameter IDs are cached at +80/+82.

namespace glitch {
class IReferenceCounted {
public:
    bool drop() const;
};
namespace video {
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
}
}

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
private:
    T* px;
};
}

namespace glitch {
namespace video {
class CMaterialRendererManager {
public:
    boost::intrusive_ptr<CMaterial> createMaterialInstance(E_MATERIAL_TYPE type);
};
}
}

struct HudVideoDriver {
    unsigned char unknown0[220];
    glitch::video::CMaterialRendererManager* materialRendererManager;  // +220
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

// Owning handle whose release is inlined.
struct ReferenceHandle {
    ReferenceHandle() : object(0) {}
    ~ReferenceHandle()
    {
        if (object)
            object->drop();
    }
    glitch::IReferenceCounted* object;
};

class Map {
public:
    Map();
    ~Map();
    void clean();
private:
    ReferenceHandle texture;                                   // +0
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
    unsigned char unknown68[8];
    boost::intrusive_ptr<glitch::video::CMaterial> material;  // +76
    unsigned short colorParameter;                             // +80
    unsigned short textureParameter;                           // +82
};

extern Map* gMap;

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

Map::~Map()
{
    clean();
    gMap = 0;
}
