// Reconstructed from Miami retail assembly.
// GS3DStuff::CreateMaterial: create a material instance of the requested
// type from the video driver's material renderer manager and, when the
// named texture loads, bind it to the renderer's texture parameter
// (E_SHADER_PARAMETER_TYPE 2, index 0).

namespace boost {
template <bool B, class T = void>
struct enable_if_c {
    typedef T type;
};
template <class T>
struct enable_if_c<false, T> {};
template <class Cond, class T = void>
struct enable_if : public enable_if_c<Cond::value, T> {};

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    T* get() const { return px; }
    T* operator->() const { return px; }
    operator bool() const { return px != 0; }
private:
    T* px;
};
}

namespace glitch {
class IReferenceCounted {
public:
    void drop() const;
};

template <class T>
class ISharedMemoryBlockHeader {};

namespace video {
enum E_MATERIAL_TYPE {};
enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2 };

class ITexture : public IReferenceCounted {};

inline void intrusive_ptr_release(ITexture* texture)
{
    texture->drop();
}

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index) const;
};

namespace detail {
template <class T>
struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

template <class Material, class Header>
class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T& value);
};
}

class CMaterial
    : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    CMaterialRenderer* getMaterialRenderer() const { return renderer; }
private:
    int referenceCount;              // +0
    CMaterialRenderer* renderer;     // +4
};

// Only needed for the (never emitted) material pointer destructor; the
// result is returned in place.
void intrusive_ptr_release(CMaterial* material);

class CMaterialRendererManager {
public:
    boost::intrusive_ptr<CMaterial> createMaterialInstance(E_MATERIAL_TYPE type);
};

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char* name, const char* path);
};

struct IVideoDriverView {
    unsigned char unknown0[0xdc];
    CMaterialRendererManager* materialRendererManager;   // +0xdc
    CTextureManager* textureManager;                     // +0xe0
};
}
}

struct DeviceView {
    unsigned char unknown0[0x10];
    glitch::video::IVideoDriverView* driver;   // +0x10
};

class Application {
public:
    static Application* GetInstance();
    DeviceView* GetDevice() const { return device; }
private:
    unsigned char unknown0[0x179bc];
    DeviceView* device;   // +0x179bc
};

class GS3DStuff {
public:
    static boost::intrusive_ptr<glitch::video::CMaterial> CreateMaterial(
        const char* textureName, glitch::video::E_MATERIAL_TYPE type);
};

boost::intrusive_ptr<glitch::video::CMaterial> GS3DStuff::CreateMaterial(
    const char* textureName, glitch::video::E_MATERIAL_TYPE type)
{
    glitch::video::IVideoDriverView* driver = Application::GetInstance()->GetDevice()->driver;
    boost::intrusive_ptr<glitch::video::CMaterial> material =
        driver->materialRendererManager->createMaterialInstance(type);
    boost::intrusive_ptr<glitch::video::ITexture> texture =
        driver->textureManager->getTexture(textureName, 0);
    if (texture) {
        unsigned short id = material->getMaterialRenderer()->getParameterID(
            glitch::video::ESPT_TEXTURE, 0);
        material->setParameter(id, 0, texture);
    }
    return material;
}
