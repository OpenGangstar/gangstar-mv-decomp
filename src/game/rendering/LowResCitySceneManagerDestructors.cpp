// Reconstructed from Miami retail assembly.
// CLowResCitySceneManager's destructor is header inline in retail: weak
// D1/D0 and the _ZTv0_n24_ (IAttributeExchangingObject) and _ZTv0_n12_
// (IReferenceCounted) virtual-base thunks, and no D2. D1 destroys the
// transparent-entry vector at +0x2a8 (the vector the constructor
// zero-initializes), calls CCustomSceneManager's base destructor, then runs
// the inline virtual-base destructors. The class model is the one in
// LowResCitySceneManagerConstructor.cpp. The undefined m1 override keeps
// the weak vtable out of this object, and the destructor is marked used so
// it is emitted; the D2 this also emits is discarded.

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
    struct STransparentNodeEntry;
    unsigned char unknown4[0x28c - 4];
};
}
}

namespace glitch {
namespace memory { enum E_MEMORY_HINT { EMH_DEFAULT }; }
namespace core { template <class T, memory::E_MEMORY_HINT Hint> class SAllocator; }
}

namespace std {
template <class T, class Allocator>
class vector {
public:
    ~vector();
private:
    T* start;
    T* finish;
    T* endOfStorage;
};
}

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
    virtual void m1();   // key function, defined elsewhere
    virtual __attribute__((used)) ~CLowResCitySceneManager() {}

    int unknown2a4;   // +0x2a4
    std::vector<glitch::scene::CSceneManager::STransparentNodeEntry,
                glitch::core::SAllocator<glitch::scene::CSceneManager::STransparentNodeEntry,
                                         glitch::memory::EMH_DEFAULT> > lowResEntries;   // +0x2a8
    float farPlane;   // +0x2b4
};

