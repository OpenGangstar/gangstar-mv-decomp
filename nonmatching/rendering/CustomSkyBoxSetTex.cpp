// Reconstructed from Miami retail assembly.
// CustomSkyBoxSceneNode::setTex: when the sky mesh node exists and the
// texture name changes, remember the name, load the texture, take the
// node's material 0, and set its two colour parameters (types 6 and 5),
// texture (type 2) and a 0.5 float (type 10). Then reset the texture's
// 3-bit wrap fields (bits 18-20 and 21-23 at +0x3c), marking dirty bits
// 0x10/0x20 at +0x44. The third setter tests the second field, so GCC drops
// its call here. Parameter and field names are inferred from use.

extern "C" unsigned int strlen(const char* string) __attribute__((pure));

namespace std {
template <class C> struct char_traits {};
template <class T> class allocator {};

template <class C, class T, class A>
class basic_string {
public:
    basic_string& operator=(const C* text)
    {
        _M_assign(text, text + strlen(text));
        return *this;
    }
    void _M_assign(const C* first, const C* last);
private:
    unsigned char storage[24];
};

template <class C, class T, class A>
bool operator==(const basic_string<C, T, A>& left, const C* right);

typedef basic_string<char, char_traits<char>, allocator<char> > string;
}

namespace glitch {
class IReferenceCounted {
public:
    void drop() const;
};

template <class T>
class ISharedMemoryBlockHeader {};

namespace video {
class ITexture;
class CMaterial;
}
}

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
    ~intrusive_ptr();
    intrusive_ptr& operator=(const intrusive_ptr& other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr& other)
    {
        T* temp = px;
        px = other.px;
        other.px = temp;
    }
    T* operator->() const { return px; }
    T* get() const { return px; }
private:
    T* px;
};
}

namespace glitch { namespace video {
struct SColor {
    SColor(unsigned char a, unsigned char r, unsigned char g, unsigned char b)
        : c0(b), c1(g), c2(r), alpha(a) {}
    unsigned char c0;
    unsigned char c1;
    unsigned char c2;
    unsigned char alpha;
};

enum E_SHADER_PARAMETER_TYPE {
    ESPT_TEXTURE = 2,
    ESPT_COLOR_5 = 5,
    ESPT_COLOR_6 = 6,
    ESPT_FLOAT_10 = 10
};

class ITexture : public IReferenceCounted {
public:
    void setWrapU(unsigned int value)
    {
        if (((flags >> 18) & 7) != value) {
            flags = (flags & ~(7u << 18)) | (value << 18);
            dirty |= 0x10;
        }
    }
    void setWrapV(unsigned int value)
    {
        if (((flags >> 21) & 7) != value) {
            flags = (flags & ~(7u << 21)) | (value << 21);
            dirty |= 0x20;
        }
    }
    // The test reads the V field, not its own.
    void setWrapW(unsigned int value)
    {
        if (((flags >> 21) & 7) != value) {
            flags = (flags & ~(7u << 24)) | (value << 24);
            dirty |= 0x40;
        }
    }

    unsigned char unknown0[0x3c];
    unsigned int flags;               // +0x3c: wrap U bits 18-20, wrap V bits 21-23
    unsigned int unknown40;
    unsigned short dirty;             // +0x44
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
    CMaterialRenderer* renderer;     // +4
};

inline void intrusive_ptr_add_ref(CMaterial* material)
{
    ++material->referenceCount;
}

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char* name, const char* path);
};

struct IVideoDriverView {
    unsigned char unknown0[0xe0];
    CTextureManager* textureManager;   // +0xe0
};
} }

// Declared for the copy constructor; texture copies are all elided.
namespace glitch { void intrusive_ptr_add_ref(IReferenceCounted* object); }

namespace boost {
template <>
inline intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr()
{
    if (__builtin_expect(px != 0, 0))
        px->drop();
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

class SkyMeshNodeView {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32();
    virtual boost::intrusive_ptr<glitch::video::CMaterial> getMaterial(unsigned int index);   // slot 33
};

class CustomSkyBoxSceneNode {
public:
    void setTex(const char* name);

    unsigned char unknown0[0x558];
    boost::intrusive_ptr<glitch::video::CMaterial> material;   // +0x558
    unsigned char unknown55c[0x564 - 0x55c];
    SkyMeshNodeView* skyNode;                                   // +0x564
    unsigned char unknown568[0x574 - 0x568];
    std::string textureName;                                    // +0x574
};

void CustomSkyBoxSceneNode::setTex(const char* name)
{
    if (!skyNode)
        return;
    if (textureName == name)
        return;

    textureName = name;
    boost::intrusive_ptr<glitch::video::ITexture> texture =
        Application::GetInstance()->GetDevice()->driver->textureManager->getTexture(name, 0);
    material = skyNode->getMaterial(0);

    material->setParameter(
        material->getMaterialRenderer()->getParameterID(glitch::video::ESPT_COLOR_6, 0), 0,
        glitch::video::SColor(255, 255, 255, 255));
    material->setParameter(
        material->getMaterialRenderer()->getParameterID(glitch::video::ESPT_COLOR_5, 0), 0,
        glitch::video::SColor(255, 128, 128, 128));

    unsigned short textureId =
        material->getMaterialRenderer()->getParameterID(glitch::video::ESPT_TEXTURE, 0);
    unsigned short floatId =
        material->getMaterialRenderer()->getParameterID(glitch::video::ESPT_FLOAT_10, 0);
    material->setParameter(textureId, 0, texture);
    material->setParameter(floatId, 0, 0.5f);

    glitch::video::ITexture* rawTexture = texture.get();
    rawTexture->setWrapU(0);
    rawTexture->setWrapV(0);
    rawTexture->setWrapW(0);
}
