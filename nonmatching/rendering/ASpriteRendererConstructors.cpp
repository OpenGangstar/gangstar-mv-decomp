// Reconstructed from Miami retail assembly (emitted from ASprite.cpp).
// ASprite::Renderer's constructor (retail has C1 and C2 with identical
// bodies).
// - Registers the instance as s_renderer.
// - Creates a material instance of type 7 and binds the texture to it.
//   Driver option 16 is cleared around the texture handle copy, then
//   restored.
// - Caches the reciprocal texture size.
// - Builds one vertex stream set with 1024 vertices of 24 bytes:
//   position (3 floats at 0), texture coordinates (2 floats at 12) and
//   color (4 unsigned bytes at 20).
// - Backs the streams with a CustomAlloc'd 24 KiB driver buffer.
// The material pointer destructor is out of line (explicit
// specialization). The inline setStream(index, data) calls GCC's IPA
// clone of setStream, which drops the constant bool argument. Slot and field names are inferred
// from use.

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

#define ASPRITE_FILE "..\\..\\..\\project_vs2008/..\\sources\\Data\\ASprite\\ASprite.cpp"

void operator delete(void*) throw();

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
    typedef intrusive_ptr this_type;
public:
    intrusive_ptr() : px(0) {}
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
    intrusive_ptr& operator=(const intrusive_ptr& other)
    {
        this_type(other).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr& other)
    {
        T* temporary = px;
        px = other.px;
        other.px = temporary;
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
    virtual ~IReferenceCounted();
    void grab() const { ++referenceCounter; }
    bool drop() const;
private:
    mutable int referenceCounter;   // +4
};
inline void intrusive_ptr_add_ref(const IReferenceCounted* object)
{
    object->grab();
}
inline void intrusive_ptr_release(const IReferenceCounted* object)
{
    object->drop();
}
template <class T>
class ISharedMemoryBlockHeader {};

namespace video {
enum E_MATERIAL_TYPE { EMT_SPRITE = 7 };
enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2 };

class ITexture : public IReferenceCounted {
public:
    int getWidth() const { return width; }
    int getHeight() const { return height; }
private:
    unsigned char unknown8[0x24 - 8];
    int width;    // +0x24
    int height;   // +0x28
};

class IBuffer : public IReferenceCounted {
public:
    void reset(unsigned int size, void* data, bool own);
};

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
    int referenceCount;              // +0
private:
    CMaterialRenderer* renderer;     // +4
};
inline void intrusive_ptr_add_ref(CMaterial* material)
{
    ++material->referenceCount;
}
void intrusive_ptr_release(CMaterial* material);

class CMaterialRendererManager {
public:
    boost::intrusive_ptr<CMaterial> createMaterialInstance(E_MATERIAL_TYPE type);
};

struct SVertexStream {
    boost::intrusive_ptr<IBuffer> buffer;
    unsigned int offset;
    unsigned int valueType;
    unsigned short componentCount;
    unsigned short stride;
};

struct SVertexStreamData {
    SVertexStreamData(const boost::intrusive_ptr<IBuffer>& buffer, unsigned int offset,
                      unsigned int valueType, unsigned short componentCount,
                      unsigned short stride)
        : buffer(buffer), offset(offset), valueType(valueType),
          componentCount(componentCount), stride(stride)
    {
    }
    boost::intrusive_ptr<IBuffer> buffer;   // +0
    unsigned int offset;                    // +4
    unsigned int valueType;                 // +8
    unsigned short componentCount;          // +0xc
    unsigned short stride;                  // +0xe
};

class CVertexStreams;
void CVertexStreams_setStream(CVertexStreams* streams, SVertexStream* stream,
                              const SVertexStreamData& data)
    __asm__("_ZN6glitch5video14CVertexStreams9setStreamEPNS0_13SVertexStreamERKNS0_17SVertexStreamDataEb.clone.5");

class CVertexStreams {
public:
    ~CVertexStreams();
    void setStream(unsigned int index, const SVertexStreamData& data)
    {
        CVertexStreams_setStream(this, streams + index, data);
    }
    static boost::intrusive_ptr<CVertexStreams> allocate(unsigned char streamCount,
                                                        unsigned int attributes);
    int referenceCounter;         // +0
    unsigned int unknown4;
    unsigned int vertexCount;     // +8
    unsigned int unknownC;
    unsigned int unknown10;
    SVertexStream streams[3];     // +0x14
};
inline void intrusive_ptr_add_ref(CVertexStreams* streams)
{
    ++streams->referenceCounter;
}
inline void intrusive_ptr_release(CVertexStreams* streams)
{
    if (__builtin_expect(--streams->referenceCounter == 0, 0))
        delete streams;
}

class IVideoDriver {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21();
    virtual boost::intrusive_ptr<IBuffer> createBuffer(int type, int usage, unsigned int size,
                                                       void* data, bool own);   // slot 22
    virtual void slot23(); virtual void slot24(); virtual void slot25(); virtual void slot26();
    virtual void slot27(); virtual void slot28(); virtual void slot29(); virtual void slot30();
    virtual void slot31();
    virtual void setOption(unsigned int option, bool enabled);   // slot 32
    bool getOption(unsigned int option) const { return (options & option) != 0; }

    unsigned char unknown4[0x88 - 4];
    unsigned int options;                                  // +0x88
    unsigned char unknown8c[0xdc - 0x8c];
    CMaterialRendererManager* materialRendererManager;     // +0xdc
};
}
}

namespace boost {
template <> intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
}

struct DeviceView {
    unsigned char unknown0[0x10];
    glitch::video::IVideoDriver* driver;   // +0x10
};

class Application {
public:
    static Application* GetInstance();
    DeviceView* GetDevice() const { return device; }
private:
    unsigned char unknown0[0x179bc];
    DeviceView* device;   // +0x179bc
};

namespace ASprite {
class Renderer {
public:
    Renderer(boost::intrusive_ptr<glitch::video::ITexture> texture);
    virtual ~Renderer();
private:
    boost::intrusive_ptr<glitch::video::ITexture> m_texture;        // +4
    boost::intrusive_ptr<glitch::video::CMaterial> m_material;      // +8
    float m_inverseWidth;                                           // +12
    float m_inverseHeight;                                          // +16
    boost::intrusive_ptr<glitch::video::CVertexStreams> m_streams;  // +20
    int m_quadCount;                                                // +24
};
extern Renderer* s_renderer;

Renderer::Renderer(boost::intrusive_ptr<glitch::video::ITexture> texture)
    : m_texture(texture), m_quadCount(0)
{
    using namespace glitch::video;
    s_renderer = this;
    IVideoDriver* driver = Application::GetInstance()->GetDevice()->driver;
    m_material = driver->materialRendererManager->createMaterialInstance(EMT_SPRITE);

    const bool option = driver->getOption(16);
    driver->setOption(16, false);
    boost::intrusive_ptr<ITexture> spriteTexture = m_texture;
    driver->setOption(16, option);

    const unsigned short id = m_material->getMaterialRenderer()->getParameterID(ESPT_TEXTURE, 0);
    if (spriteTexture) {
        m_material->setParameter(id, 0, spriteTexture);
        m_inverseWidth = 1.0f / spriteTexture->getWidth();
        m_inverseHeight = 1.0f / spriteTexture->getHeight();
    }

    m_streams = CVertexStreams::allocate(1, 0x40000);
    boost::intrusive_ptr<IBuffer> buffer = driver->createBuffer(0, 1, 0, 0, true);
    m_streams->setStream(0, SVertexStreamData(buffer, 0, 6, 3, 24));
    m_streams->setStream(1, SVertexStreamData(buffer, 12, 6, 2, 24));
    m_streams->setStream(2, SVertexStreamData(buffer, 20, 1, 4, 24));
    m_streams->vertexCount = 1024;
    buffer->reset(0x6000, CustomAlloc(0x6000, ASPRITE_FILE, 101, 2), true);
}
}
