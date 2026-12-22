// Reconstructed from Miami retail assembly.
// GS3DStuff::ChangeMaterialType: give one material slot of a collada mesh
// node a fresh material that uses another material renderer. The old
// material's texture is carried over when its renderer has a texture
// parameter (shader parameter type 2). The new material's colour parameter
// (type 6) is set to opaque white. Then it is installed in the node's mesh
// with no vertex attribute map. Vtable slot and field names are inferred
// from use.

namespace glitch {
template <class T> class ISharedMemoryBlockHeader;

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    bool drop() const;
    mutable int referenceCount;
};
namespace video {
class CMaterial;
class CMaterialRenderer;
class CMaterialVertexAttributeMap;
}
}

namespace boost {
inline void intrusive_ptr_add_ref(glitch::video::CMaterialRenderer* renderer);
void intrusive_ptr_add_ref(glitch::video::CMaterial* material);
inline void intrusive_ptr_release(const glitch::IReferenceCounted* object) { object->drop(); }

template <bool B, class T = void>
struct enable_if_c {
    typedef T type;
};
template <class Cond, class T = void>
struct enable_if : public enable_if_c<Cond::value, T> {
};

template <class T>
class intrusive_ptr {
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
    T* operator->() const { return px; }
private:
    T* px;
};

template <> intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
template <> intrusive_ptr<glitch::video::CMaterialRenderer>::~intrusive_ptr();
template <> intrusive_ptr<glitch::video::CMaterialVertexAttributeMap>::~intrusive_ptr();
}

namespace glitch {
namespace video {
enum E_SHADER_PARAMETER_TYPE {
    ESPT_TEXTURE = 2,
    ESPT_COLOR = 6
};

struct SColor {
    SColor(unsigned char a, unsigned char r, unsigned char g, unsigned char b)
        : A(a), R(r), G(g), B(b) {}
    unsigned char A;
    unsigned char R;
    unsigned char G;
    unsigned char B;
};

class ITexture : public IReferenceCounted {
};

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index) const;
    int referenceCount;   // +0
};

class CMaterial;

namespace detail {
template <class T>
struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

template <class TMaterial, class THeader>
class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T& value);
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    getParameter(unsigned short id, unsigned int index, T& value) const;
};

namespace materialrenderermanager { struct SProperties; }
}

class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    static boost::intrusive_ptr<CMaterial> allocate(
        const boost::intrusive_ptr<CMaterialRenderer>& renderer, const char* name,
        unsigned char flags);

    int referenceCount;              // +0
    CMaterialRenderer* renderer;     // +4
};

class IMesh : public IReferenceCounted {
public:
    virtual void slot1(); virtual void slot2(); virtual void slot3(); virtual void slot4();
    virtual void slot5(); virtual void slot6();
    virtual void setMaterial(unsigned int index, const boost::intrusive_ptr<CMaterial>& material,
                             const boost::intrusive_ptr<CMaterialVertexAttributeMap>& map);   // slot 8
};
}

namespace core {
namespace detail {
namespace sidedcollection { struct SValueTraits; }

template <class TValue, class TId, bool B, class TProperties, class TTraits>
class SIDedCollection {
public:
    static const TValue Invalid;
};
}
}

namespace video {
struct SMaterialRendererEntry {
    boost::intrusive_ptr<CMaterialRenderer> value;
    int properties;
};

class CMaterialRendererManager {
public:
    typedef core::detail::SIDedCollection<boost::intrusive_ptr<CMaterialRenderer>, unsigned short,
                                          false, detail::materialrenderermanager::SProperties,
                                          core::detail::sidedcollection::SValueTraits>
        Collection;

    boost::intrusive_ptr<CMaterialRenderer> getMaterialRenderer(unsigned short id) const
    {
        return id < static_cast<unsigned int>(entriesEnd - entriesBegin) ? entriesBegin[id].value
                                                                         : Collection::Invalid;
    }

    unsigned char unknown0[0x18];
    SMaterialRendererEntry* entriesBegin;   // +0x18
    SMaterialRendererEntry* entriesEnd;     // +0x1c
};

struct SDriverView {
    unsigned char unknown0[0xdc];
    CMaterialRendererManager* materialRendererManager;   // +0xdc
};
}

namespace collada {
class CMeshSceneNode {
public:
    virtual void s0();  virtual void s1();  virtual void s2();  virtual void s3();
    virtual void s4();  virtual void s5();  virtual void s6();  virtual void s7();
    virtual void s8();  virtual void s9();  virtual void s10(); virtual void s11();
    virtual void s12(); virtual void s13(); virtual void s14(); virtual void s15();
    virtual void s16(); virtual void s17(); virtual void s18(); virtual void s19();
    virtual void s20(); virtual void s21(); virtual void s22(); virtual void s23();
    virtual void s24(); virtual void s25(); virtual void s26(); virtual void s27();
    virtual void s28(); virtual void s29(); virtual void s30(); virtual void s31();
    virtual void s32();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index);   // slot 33
    virtual void s34(); virtual void s35(); virtual void s36(); virtual void s37();
    virtual void s38(); virtual void s39(); virtual void s40(); virtual void s41();
    virtual void s42(); virtual void s43(); virtual void s44(); virtual void s45();
    virtual void s46(); virtual void s47(); virtual void s48(); virtual void s49();
    virtual void s50(); virtual void s51(); virtual void s52(); virtual void s53();
    virtual void s54(); virtual void s55(); virtual void s56(); virtual void s57();
    virtual void s58(); virtual void s59(); virtual void s60(); virtual void s61();
    virtual boost::intrusive_ptr<video::IMesh> getMesh();   // slot 62
};
}
}

namespace boost {
inline void intrusive_ptr_add_ref(glitch::video::CMaterialRenderer* renderer)
{
    ++renderer->referenceCount;
}
}

struct SDeviceView {
    unsigned char unknown0[0x10];
    glitch::video::SDriverView* driver;   // +0x10
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unknown0[0x179bc];
    SDeviceView* device;   // +0x179bc
};

class GS3DStuff {
public:
    static void ChangeMaterialType(glitch::collada::CMeshSceneNode* node, int index,
                                   unsigned int type);
};

void GS3DStuff::ChangeMaterialType(glitch::collada::CMeshSceneNode* node, int index,
                                   unsigned int type)
{
    glitch::video::CMaterialRendererManager* manager =
        Application::GetInstance()->device->driver->materialRendererManager;
    boost::intrusive_ptr<glitch::video::CMaterial> material =
        glitch::video::CMaterial::allocate(manager->getMaterialRenderer(type), 0, 0);

    boost::intrusive_ptr<glitch::video::ITexture> texture;
    const unsigned short textureId =
        node->getMaterial(index)->renderer->getParameterID(glitch::video::ESPT_TEXTURE, 0);
    if (textureId != 0xffff) {
        node->getMaterial(index)->getParameter(textureId, 0, texture);
        const unsigned short newTextureId =
            material->renderer->getParameterID(glitch::video::ESPT_TEXTURE, 0);
        material->setParameter(newTextureId, 0, texture);
    }
    material->setParameter(material->renderer->getParameterID(glitch::video::ESPT_COLOR, 0), 0,
                           glitch::video::SColor(255, 255, 255, 255));
    node->getMesh()->setMaterial(index, material,
                                 boost::intrusive_ptr<glitch::video::CMaterialVertexAttributeMap>());
}
