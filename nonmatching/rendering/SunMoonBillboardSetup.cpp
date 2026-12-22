// Reconstructed from Miami retail assembly.
// SunMoonBillboardSetup: create a 1024x1024 white billboard (MyBillboard,
// whose inline constructor is expanded here) for the sky box's sun or
// moon. Give it the named texture as a material of type 8, turn off its
// culling, give it a fixed value of 100 (slot 53) and attach it under the
// scene manager's root node. MyBillboard derives from glitch's
// CBillboardSceneNode (IBillboardSceneNode at +0, ISceneNode at +4,
// IReferenceCounted virtually at +0x1fc). Vtable sizes from retail fix the
// group shapes: the primary group has 16 entries, ISceneNode's group 300
// bytes. An undefined override keeps MyBillboard's vtable out of this
// object. Slot and member names are placeholders.

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

inline void* operator new(unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

// The retail allocation records the original source path.
#define SKY_BOX_SOURCE "..\\..\\..\\project_vs2008/..\\sources\\Game\\GLitchExtensions\\CustomSkyBoxSceneNode.cpp"

namespace glitch {
namespace video { class CMaterial; class IVideoDriver; }
}

namespace boost {
template <class T>
class intrusive_ptr {
public:
    ~intrusive_ptr();
private:
    T* px;
};
}

namespace glitch {
struct SReferenceCount {
    SReferenceCount() : referenceCount(1) {}
    int referenceCount;
};

class IReferenceCounted : public SReferenceCount {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete() {}
};

namespace io {
class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes();
    virtual void deserializeAttributes();
    virtual ~IAttributeExchangingObject() {}
};
}

namespace core {
template <typename T>
struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X;
    T Y;
    T Z;
};
template <typename T>
struct dimension2d {
    dimension2d(T width, T height) : Width(width), Height(height) {}
    T Width;
    T Height;
};
}

namespace video {
enum E_MATERIAL_TYPE { EMT_TYPE_8 = 8 };
struct SColor {
    SColor(unsigned char a, unsigned char r, unsigned char g, unsigned char b)
        : A(a), R(r), G(g), B(b) {}
    unsigned char A;
    unsigned char R;
    unsigned char G;
    unsigned char B;
};
}

namespace scene {
class ISceneNode : public virtual io::IAttributeExchangingObject {
public:
    virtual ~ISceneNode();
    virtual void s0();
    virtual void s1();
    virtual void s2();
    virtual void s3();
    virtual void s4();
    virtual void s5();
    virtual void s6();
    virtual void s7();
    virtual void s8();
    virtual void s9();
    virtual void s10();
    virtual void s11();
    virtual void s12();
    virtual void s13();
    virtual void setAutomaticCulling(bool enabled);   // slot 14
    virtual void s15();
    virtual void s16();
    virtual void s17();
    virtual void s18();
    virtual void addChild(ISceneNode* child);   // slot 19
    virtual void s20();
    virtual void s21();
    virtual void s22();
    virtual void s23();
    virtual void s24();
    virtual void s25();
    virtual void s26();
    virtual void s27();
    virtual void s28();
    virtual void s29();
    virtual void s30();
    virtual void s31();
    virtual void s32();
    virtual void s33();
    virtual void s34();
    virtual void s35();
    virtual void s36();
    virtual void s37();
    virtual void s38();
    virtual void s39();
    virtual void s40();
    virtual void s41();
    virtual void s42();
    virtual void s43();
    virtual void s44();
    virtual void s45();
    virtual void s46();
    virtual void s47();
    virtual void s48();
    virtual void setFixedValue(int value);   // slot 49
    virtual void s50();
    virtual void s51();
    virtual void s52();
    virtual void s53();
    virtual void s54();
    virtual void s55();
    virtual void s56();
    unsigned char unknown4[0x12c - 4];
};

class IBillboardBase {
public:
    virtual void b0();
    virtual void b1();
    virtual void b2();
    virtual void b3();
    virtual void b4();
};

class IBillboardSceneNode : public IBillboardBase, public ISceneNode {
};

class CBillboardSceneNode : public IBillboardSceneNode {
public:
    CBillboardSceneNode(video::IVideoDriver* driver, int id, const core::vector3d<float>& position,
                        const core::dimension2d<float>& size, video::SColor topColor,
                        video::SColor bottomColor);
    virtual void c0();
    virtual void c1();
    virtual void c2();
    virtual void c3();
    virtual void c4();
    virtual void c5();
    virtual void c6();
    virtual void c7();
    virtual void c8();

    void setMaterial(const boost::intrusive_ptr<video::CMaterial>& material);

    unsigned char unknown130[0x1e8 - 0x130];
};
}
}

class CustomSkyBoxSceneNode;

class MyBillboard : public glitch::scene::CBillboardSceneNode {
public:
    MyBillboard(glitch::video::IVideoDriver* driver, int id, const glitch::core::vector3d<float>& position,
                const glitch::core::dimension2d<float>& size)
        : glitch::scene::CBillboardSceneNode(driver, id, position, size,
                                             glitch::video::SColor(255, 255, 255, 255),
                                             glitch::video::SColor(255, 255, 255, 255)),
          billboardSize(size), offsetX(0), offsetY(0), offsetZ(0)
    {
    }
    virtual void c0();   // key function placeholder, defined elsewhere

    glitch::core::dimension2d<float> billboardSize;   // +0x1e8
    float offsetX;                                    // +0x1f0
    float offsetY;                                    // +0x1f4
    float offsetZ;                                    // +0x1f8
};

class GS3DStuff {
public:
    static boost::intrusive_ptr<glitch::video::CMaterial> CreateMaterial(
        const char* name, glitch::video::E_MATERIAL_TYPE type);
};

struct SSceneManagerView {
    unsigned char unknown0[4];
    glitch::scene::ISceneNode* root;   // +4
};

struct SDeviceView {
    unsigned char unknown0[0x1c];
    SSceneManagerView* sceneManager;   // +0x1c
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unknown0[0x179bc];
    SDeviceView* device;   // +0x179bc
};

MyBillboard* SunMoonBillboardSetup(glitch::video::IVideoDriver* driver, CustomSkyBoxSceneNode* skyBox,
                                   const char* texture)
{
    SSceneManagerView* sceneManager = Application::GetInstance()->device->sceneManager;
    MyBillboard* billboard = new (SKY_BOX_SOURCE, 48, 1) MyBillboard(
        driver, 0, glitch::core::vector3d<float>(0, 0, 0),
        glitch::core::dimension2d<float>(1024.0f, 1024.0f));
    boost::intrusive_ptr<glitch::video::CMaterial> material =
        GS3DStuff::CreateMaterial(texture, glitch::video::EMT_TYPE_8);
    billboard->setMaterial(material);
    billboard->setAutomaticCulling(false);
    billboard->setFixedValue(100);
    sceneManager->root->addChild(billboard);
    return billboard;
}
