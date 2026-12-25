// RetroEffect.cpp: one source for the retail translation unit RetroEffect.cpp (STT_FILE #3567,
// retail path Game/HUD/Elements/RetroEffect.cpp), verified in got-tools-v3.7 per-TU mode
// (miami_tu_v1). It merges RetroEffectDestructors.cpp, RetroEffectConstructor.cpp and
// RetroEffect::getDrawingLayer from SceneNodeStubs.cpp. Functions appear in retail address order;
// the compiler emits the this-adjusting thunks of the IDrawable subobject next to their targets.
// -finline-limit=60 stands in for retail's inlining: retail keeps the two-argument
// IVideoDriver::setMaterial out of line as a local clone, and GCC does so for an ordinary class-body
// definition only below a limit of about 80.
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
extern "C" void* memset(void* destination, int value, unsigned int size);

struct PhonePerf {
    unsigned char unknown0[7];
    bool retroEffect;   // +7
};
extern PhonePerf gPhonePerf;
extern bool gTweakEnableRetroEffect;
extern float gTopBottomRatio;   // per cent of the screen height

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
    intrusive_ptr(int) : px(0) {}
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

namespace core {
template <class T>
class CMatrix4 {
public:
    CMatrix4()
    {
        memset(M, 0, sizeof(M));
        M[0] = 1;
        M[5] = 1;
        M[10] = 1;
        M[15] = 1;
        definitelyIdentityMatrix = true;
    }
    T M[16];
    bool definitelyIdentityMatrix;   // +64
};

template <class T>
struct position2d {
    position2d() {}
    position2d(T x, T y) : X(x), Y(y) {}
    position2d(const position2d& other) : X(other.X), Y(other.Y) {}
    T X, Y;
};

template <class T>
class rect {
public:
    rect() {}
    rect(T left, T top, T right, T bottom) : UpperLeftCorner(left, top), LowerRightCorner(right, bottom) {}
    rect(const position2d<T>& upperLeft, const position2d<T>& lowerRight)
        : UpperLeftCorner(upperLeft), LowerRightCorner(lowerRight)
    {
    }
    T getWidth() const { return LowerRightCorner.X - UpperLeftCorner.X; }
    T getHeight() const { return LowerRightCorner.Y - UpperLeftCorner.Y; }
    position2d<T> UpperLeftCorner;
    position2d<T> LowerRightCorner;
};
}

namespace video {
class SColor {
public:
    SColor() {}
    SColor(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
    {
        a = alpha;
        b = blue;
        g = green;
        r = red;
    }
    // Copied as one word.
    union {
        struct {
            unsigned char r, g, b, a;
        };
        unsigned int color;
    };
};

enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2 };

class ITexture : public IReferenceCounted {
public:
    unsigned char unknown0[40];
    int height;   // +40
};

class CVertexAttributeMap;

class C2DDriver {
public:
    void draw2DRectangle(const core::rect<int>& destination, const core::rect<int>& source,
                         const SColor* colors, const core::rect<int>* clip);
};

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
    unsigned char getTechnique() const;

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

class IRenderTarget {
public:
    const core::rect<int>& getViewport() const { return viewport; }

private:
    unsigned char unknown0[20];
    core::rect<int> viewport;   // +20
};

class IVideoDriver {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18();
    virtual void setTransform(int state, const core::CMatrix4<float>& matrix);   // slot 19

    void setMaterial(const boost::intrusive_ptr<CMaterial>& material, unsigned char technique,
                     const boost::intrusive_ptr<CVertexAttributeMap>* map);
    // Retail keeps this header-inline overload out of line, as a local clone without the map.
    void setMaterial(const boost::intrusive_ptr<CMaterial>& material,
                     const boost::intrusive_ptr<CVertexAttributeMap>* map = 0)
    {
        setMaterial(material, material ? material->getTechnique() : 0xff, map);
    }
    IRenderTarget* getCurrentRenderTarget() const { return renderTargetsEnd[-1]; }
    CTextureManager* getTextureManager() const { return textureManager; }

private:
    unsigned char unknown4[200];
    IRenderTarget** renderTargetsEnd;   // +204
    unsigned char unknown208[16];
    CTextureManager* textureManager;    // +224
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

struct SDeviceView {
    unsigned char unknown0[16];
    glitch::video::IVideoDriver* driver;     // +16
    glitch::video::C2DDriver* driver2D;      // +20
};

class Application {
public:
    static Application* GetInstance();
    void GetScreenScaleFactors(float& x, float& y) const;
    SDeviceView* GetDevice() const { return device; }

private:
    unsigned char unknown0[0x179bc];
    SDeviceView* device;   // +0x179bc
};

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
    glitch::video::SColor colors[3];                           // +0x60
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

// Splits the viewport into a top band, the middle and a bottom band, with colors that fade
// between them. Only the bottom band is drawn, as in retail.
void RetroEffect::draw2d() const
{
    if (gPhonePerf.retroEffect && gTweakEnableRetroEffect && (flags & 1)) {
        const Application* application = Application::GetInstance();
        float scaleX = 0.0f;
        float scaleY = 0.0f;
        application->GetScreenScaleFactors(scaleX, scaleY);
        glitch::video::IVideoDriver* driver = Application::GetInstance()->GetDevice()->driver;
        glitch::video::C2DDriver* driver2D = Application::GetInstance()->GetDevice()->driver2D;
        const glitch::core::rect<int>& viewport = driver->getCurrentRenderTarget()->getViewport();
        const int width = viewport.getWidth();
        const int height = viewport.getHeight();
        driver->setTransform(1, glitch::core::CMatrix4<float>());

        const unsigned char opacity = static_cast<unsigned char>(alpha * 255.0f);
        const glitch::video::SColor bands[3] = {
            glitch::video::SColor(colors[0].r, colors[0].g, colors[0].b, opacity),
            glitch::video::SColor(colors[1].r, colors[1].g, colors[1].b, opacity),
            glitch::video::SColor(colors[2].r, colors[2].g, colors[2].b, opacity),
        };
        const glitch::video::SColor corners[3][4] = {
            { bands[0], bands[1], bands[1], bands[0] },
            { bands[1], bands[1], bands[1], bands[1] },
            { bands[1], bands[2], bands[2], bands[1] },
        };
        const int band = static_cast<int>(static_cast<float>(height) * (gTopBottomRatio / 100.0f));
        const glitch::core::rect<float> areas[3] = {
            glitch::core::rect<float>(0.0f, 0.0f, width, band),
            glitch::core::rect<float>(0.0f, band, width, height - band),
            glitch::core::rect<float>(0.0f, height - band, width, height),
        };

        driver->setMaterial(material);
        for (int i = 0; i < 3; ++i) {
            const glitch::core::position2d<int> upperLeft(static_cast<int>(areas[i].UpperLeftCorner.X),
                                                          static_cast<int>(areas[i].UpperLeftCorner.Y));
            const glitch::core::position2d<int> lowerRight(static_cast<int>(areas[i].LowerRightCorner.X),
                                                           static_cast<int>(areas[i].LowerRightCorner.Y));
            if (i < 2)
                continue;
            const glitch::core::rect<int> destination(upperLeft, lowerRight);
            // Retail makes both calls and uses neither result.
            Application::GetInstance();
            Application::GetInstance();
            boost::intrusive_ptr<glitch::video::ITexture> texture =
                driver->getTextureManager()->getTexture(gRetroEffectTexName, 0);
            const glitch::core::rect<int> source(64, 0, 96, texture->height);
            driver2D->draw2DRectangle(destination, source, corners[i], 0);
        }
        driver->setMaterial(0);
    }
}
