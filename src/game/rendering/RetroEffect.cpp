// RetroEffect.cpp: one source for the retail translation unit RetroEffect.cpp (STT_FILE #3567,
// retail path Game/HUD/Elements/RetroEffect.cpp), verified in got-tools-v3.7 per-TU mode
// (miami_tu_v1). It merges RetroEffectDestructors.cpp, RetroEffectConstructor.cpp and
// RetroEffect::getDrawingLayer from SceneNodeStubs.cpp. Functions appear in retail address order;
// the compiler emits the this-adjusting thunks of the IDrawable subobject next to their targets.
// draw2d is not matched yet.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/RetroEffect.cpp, RetroEffect.h, hud/HudElement.h and core/FrameInterfaces.h
// (the WCH MIT notice is retained at src/game/world/WCH-LICENSE.txt), and reconstructed from Miami
// retail assembly. Miami builds the effect material from glitch data instead of an SMaterial:
// - the "Multiply" effect of ./AlphaTest.bdae, loaded through a temporary CColladaDatabase with
//   the default factory;
// - CMaterial::allocate on that renderer;
// - the gRetroEffectTexName texture, bound to texture parameter 0 (E_SHADER_PARAMETER_TYPE 2).
// The texture is not kept. The constructor then sets the effect alpha (+0x5c) to 1, clears the
// hidden and blinking flag bits, and clears the touch-region flag.
//
// The destructor is RetroEffect's key function, so this file emits _ZTV11RetroEffect. The bases
// follow the WCH HudElement layout, which matches the retail vtable (17 + 5 + 3 slots); their
// virtuals are only declared here, as their retail definitions are in other translation units.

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
public:
    intrusive_ptr() : px(0) {}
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
        T* tmp = px;
        px = other.px;
        other.px = tmp;
    }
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
enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2 };

class ITexture : public IReferenceCounted {};

class IVideoDriver;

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
    static boost::intrusive_ptr<CMaterial> allocate(const boost::intrusive_ptr<CMaterialRenderer>& renderer,
                                                    const char* name = 0, unsigned char flags = 0);
    CMaterialRenderer* getMaterialRenderer() const { return renderer; }

    int referenceCount;              // +0
    CMaterialRenderer* renderer;     // +4
};

inline void intrusive_ptr_add_ref(CMaterial* material)
{
    ++material->referenceCount;
}

// Copy elision means these are never called; they are declared so that
// copy-initialization type-checks.
void intrusive_ptr_add_ref(CMaterialRenderer* renderer);
void intrusive_ptr_add_ref(ITexture* texture);

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char* name, const char* path);
};

struct IVideoDriverView {
    unsigned char unknown0[0xe0];
    CTextureManager* textureManager;   // +0xe0
};
}

namespace collada {
class CRootSceneNode;
class CColladaFactory;

class CColladaDatabase {
public:
    static CColladaFactory DefaultFactory;

    CColladaDatabase(const char* file, CColladaFactory* factory);
    ~CColladaDatabase();
    boost::intrusive_ptr<video::CMaterialRenderer> constructEffect(video::IVideoDriver* driver, const char* name,
                                                                   CRootSceneNode* root) const;
private:
    void* resFile;   // 8-byte object, from the retail stack layout
    void* root;
};
}
}

namespace boost {
template <>
inline intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr()
{
    if (px)
        px->drop();
}
}

glitch::video::IVideoDriver* GetVideoDriver();

extern const char* gRetroEffectTexName;

glitch::video::IVideoDriver* GetVideoDriver();

extern const char* gRetroEffectTexName;

class ASprite;

class IUpdatable {
public:
    virtual ~IUpdatable();
    virtual void update(double) = 0;
};

class IDrawable {
public:
    virtual ~IDrawable();
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
};

class ITouchable {
public:
    virtual void processTouch(long) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

struct HudTouchRegion { float coordinates[4]; };

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    HudElement(ASprite*, int, bool);
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudTouchRegion getTouchRegion();
    virtual void reset();
    virtual void setHand(bool);
    virtual void processTouch(long);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
    virtual void setUsed(bool);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;

protected:
    unsigned int flags;              // +12
    HudTouchRegion touchRegion;      // +16
    float unknown32, unknown36;
    bool wasInRegionLastFrame;       // +40
    unsigned char unknown41[3];
    ASprite* sprite;                 // +44
    int frame;                       // +48
    int unknown52;                   // +52
};

class RetroEffect : public HudElement {
public:
    RetroEffect();
    virtual ~RetroEffect();
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;

private:
    unsigned char unknown56[32];
    boost::intrusive_ptr<glitch::video::CMaterial> material;   // +0x58
    float alpha;                                               // +0x5c
};

int RetroEffect::getDrawingLayer() const
{
    return 0;
}

RetroEffect::~RetroEffect()
{
}

RetroEffect::RetroEffect()
    : HudElement(0, 0, true)
{
    glitch::collada::CColladaDatabase database("./AlphaTest.bdae", &glitch::collada::CColladaDatabase::DefaultFactory);
    boost::intrusive_ptr<glitch::video::CMaterialRenderer> renderer =
        database.constructEffect(GetVideoDriver(), "Multiply", 0);
    material = glitch::video::CMaterial::allocate(renderer);
    boost::intrusive_ptr<glitch::video::ITexture> texture =
        reinterpret_cast<glitch::video::IVideoDriverView*>(GetVideoDriver())->textureManager->getTexture(
            gRetroEffectTexName, 0);
    if (texture) {
        unsigned short id = material->getMaterialRenderer()->getParameterID(glitch::video::ESPT_TEXTURE, 0);
        material->setParameter(id, 0, texture);
    }
    alpha = 1.0f;
    flags &= ~3u;
    wasInRegionLastFrame = false;
}
