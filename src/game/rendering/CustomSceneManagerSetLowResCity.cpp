// Reconstructed from Miami retail assembly.
// CCustomSceneManager::setLowResCity creates the low-resolution city scene
// manager (+0x28c) on first use and places the given city node in it.
// The new manager shares this manager's driver, file system, cursor
// control, mesh cache and GUI environment. With gUseBatching set it does
// more: it builds a 48x48 CCustomBatchGridSceneNode over a fresh
// CBatchMesh and adds the grid and the city node to the low-resolution
// root. It registers the pair through the manager's vtable slot 22 while
// flag +0x250 is cleared, then calls the city node's slot 26. Otherwise it
// only adds the city node to the low-resolution root. Scene nodes reach
// IReferenceCounted through a virtual base. Slot and field names are
// placeholders.

namespace glitch {
class IReferenceCounted {
public:
    bool drop() const;
};

namespace io {
class IFileSystem;
class IAttributeExchangingObject : public virtual IReferenceCounted {
};
}
namespace video { class IVideoDriver; }
namespace gui {
class ICursorControl;
class IGUIEnvironment;
}

namespace core {
template <typename T>
struct dimension2d {
    dimension2d(T width, T height) : Width(width), Height(height) {}
    T Width;
    T Height;
};
template <typename T>
struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X;
    T Y;
    T Z;
};
}

namespace scene {
class IMeshCache;

class ISceneNode : public virtual io::IAttributeExchangingObject {
public:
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
    virtual void s14();
    virtual void s15();
    virtual void s16();
    virtual void s17();
    virtual void s18();
    virtual void s19();
    virtual void s20();
    virtual void s21();
    virtual void s22();
    virtual void addChild(ISceneNode* child);   // slot 23
    virtual void s24();
    virtual void s25();
    virtual void refresh();                    // slot 26
};

class CBatchMesh : public IReferenceCounted {
public:
    CBatchMesh();
    virtual ~CBatchMesh();
    int referenceCount;   // +4
    unsigned char unknown8[124 - 8];
};

typedef char CBatchMeshSize[sizeof(CBatchMesh) == 124 ? 1 : -1];
}
}

namespace boost {
inline void intrusive_ptr_add_ref(glitch::scene::CBatchMesh* mesh) { ++mesh->referenceCount; }
inline void intrusive_ptr_release(glitch::scene::CBatchMesh* mesh) { mesh->drop(); }

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr(T* p) : px(p)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
private:
    T* px;
};
}

void* operator new(unsigned int size, int hint, int flags, const char* file, int line);

// The retail allocations record the original source path.
#define CUSTOM_SCENE_MANAGER_SOURCE \
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\GLitchExtensions\\CCustomSceneManager.cpp"

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

inline void* operator new(unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

class CCustomBatchGridSceneNode : public glitch::scene::ISceneNode {
public:
    CCustomBatchGridSceneNode(const glitch::core::dimension2d<unsigned int>& cells, unsigned int levels,
                              int id, boost::intrusive_ptr<glitch::scene::CBatchMesh>& mesh);

    unsigned char storage[536 - 4];   // everything after the vtable pointer
};

typedef char CCustomBatchGridSceneNodeSize[sizeof(CCustomBatchGridSceneNode) == 536 ? 1 : -1];

extern bool gUseBatching;

class CLowResCitySceneManager;

class CCustomSceneManager {
public:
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
    virtual void s14();
    virtual void s15();
    virtual void s16();
    virtual void s17();
    virtual void s18();
    virtual void s19();
    virtual void s20();
    virtual void s21();
    virtual void registerCity(glitch::scene::ISceneNode* city, glitch::scene::ISceneNode* grid, int a,
                              int b, int c, const glitch::core::vector3d<float>& offset);   // slot 22

    void setLowResCity(glitch::scene::ISceneNode* city);

    glitch::scene::ISceneNode* root;                   // +4
    unsigned char unknown8[0x14 - 8];
    glitch::video::IVideoDriver* driver;               // +0x14
    unsigned char unknown18[0x20 - 0x18];
    boost::intrusive_ptr<glitch::io::IFileSystem> fileSystem;   // +0x20
    glitch::gui::IGUIEnvironment* gui;                 // +0x24
    glitch::gui::ICursorControl* cursorControl;        // +0x28
    unsigned char unknown2c[0x170 - 0x2c];
    glitch::scene::IMeshCache* meshCache;              // +0x170
    unsigned char unknown174[0x250 - 0x174];
    bool registeringCity;                              // +0x250
    unsigned char unknown251[0x28c - 0x251];
    CLowResCitySceneManager* lowResCity;               // +0x28c
};

class CLowResCitySceneManager : public CCustomSceneManager {
public:
    CLowResCitySceneManager(glitch::video::IVideoDriver* driver,
                            const boost::intrusive_ptr<glitch::io::IFileSystem>& fileSystem,
                            glitch::gui::ICursorControl* cursorControl, glitch::scene::IMeshCache* meshCache,
                            glitch::gui::IGUIEnvironment* gui);

    unsigned char unknown290[0x2c0 - 0x290];
};

typedef char CLowResCitySceneManagerSize[sizeof(CLowResCitySceneManager) == 0x2c0 ? 1 : -1];

void CCustomSceneManager::setLowResCity(glitch::scene::ISceneNode* city)
{
    if (lowResCity != 0)
        return;
    lowResCity = new (CUSTOM_SCENE_MANAGER_SOURCE, 306, 1)
        CLowResCitySceneManager(driver, fileSystem, cursorControl, meshCache, gui);
    if (gUseBatching) {
        boost::intrusive_ptr<glitch::scene::CBatchMesh> mesh(
            new (0, 0, CUSTOM_SCENE_MANAGER_SOURCE, 310) glitch::scene::CBatchMesh());
        CCustomBatchGridSceneNode* grid = new (0, 0, CUSTOM_SCENE_MANAGER_SOURCE, 314)
            CCustomBatchGridSceneNode(glitch::core::dimension2d<unsigned int>(48, 48), 2, -1, mesh);
        lowResCity->root->addChild(grid);
        grid->drop();
        registeringCity = false;
        lowResCity->root->addChild(city);
        city->drop();
        lowResCity->registerCity(city, grid, 0, 0, 0, glitch::core::vector3d<float>(0, 0, 0));
        registeringCity = true;
        city->refresh();
    } else {
        lowResCity->root->addChild(city);
    }
}
