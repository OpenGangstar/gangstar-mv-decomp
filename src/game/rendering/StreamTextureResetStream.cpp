// Reconstructed from Miami retail assembly; glitch declarations follow
// GS3DStuffCreateMaterial.cpp.
// CStreamTexture::resetStream(bool release). When releasing:
// 1. bind the pool texture (+0x44) to the texture parameter
//    (E_SHADER_PARAMETER_TYPE 2, index 0) of both materials (+0x50, +0x54);
// 2. return the streamed texture: to the stream texture manager pool when
//    gUseVRAMPooling is set, otherwise remove it from the video driver's
//    texture manager.
// Every reset then:
// - records whether the texture is still in use (+0x61);
// - moves the current texture to the previous slot (+0x4c), clearing +0x48;
// - clears the stream position (+0x3c, set to -1).
// __builtin_expect on gUseVRAMPooling reproduces the retail block layout
// (pool path inline). Member names are placeholders.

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
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    T* operator->() const { return px; }
private:
    T* px;
};
}

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    void grab() const { ++referenceCounter; }
    void drop() const;
private:
    mutable int referenceCounter;   // +4
};

template <class T>
class ISharedMemoryBlockHeader {};

namespace video {
enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2 };

class ITexture : public IReferenceCounted {};

inline void intrusive_ptr_add_ref(ITexture* texture)
{
    texture->grab();
}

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

class CTextureManager {
public:
    void removeTexture(ITexture* texture);
};

struct IVideoDriverView {
    unsigned char unknown0[0xe0];
    CTextureManager* textureManager;   // +0xe0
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

class CStreamTextureManager {
public:
    static CStreamTextureManager* Get();
    void SetFreeTexture(int index);
};

struct SPoolSlot {
    int unknown0;
    int index;   // +4
};

extern bool gUseVRAMPooling;

class CStreamTexture {
public:
    void resetStream(bool release);

    unsigned char unknown0[0x3c];
    int streamPosition;                                          // +0x3c
    unsigned char unknown40[4];
    boost::intrusive_ptr<glitch::video::ITexture> poolTexture;   // +0x44
    glitch::video::ITexture* texture;                            // +0x48
    glitch::video::ITexture* previousTexture;                    // +0x4c
    glitch::video::CMaterial* material;                          // +0x50
    glitch::video::CMaterial* nightMaterial;                     // +0x54
    unsigned char unknown58[9];
    bool inUse;                                                  // +0x61
    unsigned char unknown62[14];
    SPoolSlot* poolSlot;                                         // +0x70
};

void CStreamTexture::resetStream(bool release)
{
    if (release) {
        boost::intrusive_ptr<glitch::video::ITexture> pool = poolTexture;
        material->setParameter(
            material->getMaterialRenderer()->getParameterID(glitch::video::ESPT_TEXTURE, 0), 0, pool);
        nightMaterial->setParameter(
            nightMaterial->getMaterialRenderer()->getParameterID(glitch::video::ESPT_TEXTURE, 0), 0, pool);
        if (__builtin_expect(gUseVRAMPooling, 1))
            CStreamTextureManager::Get()->SetFreeTexture(poolSlot->index);
        else
            Application::GetInstance()->GetDevice()->driver->textureManager->removeTexture(texture);
    }
    inUse = !release;
    previousTexture = texture;
    texture = 0;
    streamPosition = -1;
}
