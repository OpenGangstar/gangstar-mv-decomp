// Reconstructed from Miami retail assembly.
// CLowResCitySceneManager constructors (C1, C2). It derives from
// CCustomSceneManager (same glitch hierarchy as
// CustomSceneManagerConstructor.cpp; IReferenceCounted moves to +0x2b8). It
// zero-initializes the float vector at +0x2a8 and sets the far plane at
// +0x2b4 to 20000. Retail's LowRes vtable, VTT and construction vtables are
// weak. The undefined m1 override keeps them out of this object; retail
// reaches them through the GOT either way. The inline IReferenceCounted
// constructor emits the weak IReferenceCounted vtable and functions here.
// Member names are placeholders.

namespace glitch {
namespace io { class IFileSystem; }
namespace video { class IVideoDriver; }
namespace gui { class ICursorControl; class IGUIEnvironment; }
namespace scene { class IMeshCache; }
}

namespace boost {
template <class T>
class intrusive_ptr {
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
    void drop() const;
};

namespace io {
class IAttributes;
class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(IAttributes* out) const {}
    virtual void deserializeAttributes(IAttributes* in) {}
    virtual ~IAttributeExchangingObject() {}
};
}

namespace scene {
class ISceneTarget {
public:
    virtual void s0();  virtual void s1();  virtual void s2();  virtual void s3();
    virtual void s4();  virtual void s5();  virtual void s6();  virtual void s7();
    virtual void s8();  virtual void s9();  virtual void s10(); virtual void s11();
    virtual void s12(); virtual void s13(); virtual void s14(); virtual void s15();
    virtual void s16(); virtual void s17(); virtual void s18(); virtual void s19();
    virtual void s20(); virtual void s21(); virtual void s22(); virtual void s23();
    virtual void s24();
    virtual void release();   // slot 25
};

class ISceneHelper : public virtual IReferenceCounted {
public:
    ISceneTarget* target;   // +4
};

class CSceneManager : public virtual io::IAttributeExchangingObject {
public:
    virtual void m0();
    virtual void m1();
    virtual void m2();
    virtual void m3();
    virtual void m4();
    virtual void m5();
    virtual void m6();
    virtual void m7();
    virtual void m8();
    virtual void m9();
    virtual void m10();
    virtual void m11();
    virtual void m12();
    virtual void m13();
    virtual void m14();
    virtual void m15();
    virtual void m16();
    virtual void m17();
    virtual void m18();
    virtual void m19();
    virtual void m20();
    virtual void m21();
    virtual void m22();
    virtual void m23();
    virtual void m24();
    virtual void m25();
    virtual void m26();
    virtual void m27();
    virtual void m28();
    virtual void m29();
    CSceneManager(video::IVideoDriver* driver, const boost::intrusive_ptr<io::IFileSystem>& fileSystem,
                  gui::ICursorControl* cursorControl, IMeshCache* meshCache, gui::IGUIEnvironment* gui);
    ~CSceneManager();
    unsigned char unknown4[0x28c - 4];
};
}
}

namespace glitch { namespace core {
template <typename T>
struct vector3d {
    vector3d() : X(0), Y(0), Z(0) {}
    T X;
    T Y;
    T Z;
};
} }

class CCustomSceneManager : public glitch::scene::CSceneManager {
public:
    CCustomSceneManager(glitch::video::IVideoDriver* driver,
                        const boost::intrusive_ptr<glitch::io::IFileSystem>& fileSystem,
                        glitch::gui::ICursorControl* cursorControl, glitch::scene::IMeshCache* meshCache,
                        glitch::gui::IGUIEnvironment* gui);
    virtual void m0();
    virtual ~CCustomSceneManager();
    unsigned char unknown298[0x2a4 - 0x298];

    glitch::scene::ISceneHelper* helper;   // +0x28c
    int unknown290;                         // +0x290
    void* ocean;                            // +0x294
};

class CLowResCitySceneManager : public CCustomSceneManager {
public:
    CLowResCitySceneManager(glitch::video::IVideoDriver* driver,
                            const boost::intrusive_ptr<glitch::io::IFileSystem>& fileSystem,
                            glitch::gui::ICursorControl* cursorControl, glitch::scene::IMeshCache* meshCache,
                            glitch::gui::IGUIEnvironment* gui);
    virtual void m1();

    int unknown2a4;                               // +0x2a4
    glitch::core::vector3d<float> waterPosition;  // +0x2a8
    float farPlane;                               // +0x2b4
};

CLowResCitySceneManager::CLowResCitySceneManager(glitch::video::IVideoDriver* driver,
                                                 const boost::intrusive_ptr<glitch::io::IFileSystem>& fileSystem,
                                                 glitch::gui::ICursorControl* cursorControl,
                                                 glitch::scene::IMeshCache* meshCache,
                                                 glitch::gui::IGUIEnvironment* gui)
    : CCustomSceneManager(driver, fileSystem, cursorControl, meshCache, gui), farPlane(20000.0f)
{
}
