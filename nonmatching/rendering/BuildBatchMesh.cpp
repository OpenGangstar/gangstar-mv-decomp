// Reconstructed from Miami retail assembly.
// Loads the level scene, hides its lights, attaches the sun, compiles the
// static geometry into a CCustomBatchMeshExt owned by a
// CCustomBatchGridSceneNode, and writes the batch file.
// Uncalled virtuals are placeholders.

extern "C" void* fopen(const char* path, const char* mode);
extern "C" int fclose(void* file);
extern "C" int remove(const char* path);

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);
void GlitchFree(void* pointer);

inline void* operator new(unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

#define APPLICATION_FILE "..\\..\\..\\project_vs2008/..\\sources\\Core\\Application.cpp"

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    bool drop() const;

    int referenceCount;
};

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {
template<class T, memory::E_MEMORY_HINT Hint>
class SAllocator {
};

template<class T>
struct dimension2d {
    dimension2d(T width, T height) : Width(width), Height(height) {}
    T Width;
    T Height;
};
} // namespace core
} // namespace glitch

namespace std {
template<class T, class Allocator>
class vector {
public:
    vector() : _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
    ~vector()
    {
        if (_M_start)
            GlitchFree(_M_start);
    }
    unsigned int size() const
    {
        return _M_finish - _M_start;
    }
    T& operator[](unsigned int index)
    {
        return _M_start[index];
    }

    T* _M_start;
    T* _M_finish;
    T* _M_end_of_storage;
};
} // namespace std

namespace boost {
template<class T>
class intrusive_ptr {
public:
    intrusive_ptr(T* p) : px(p)
    {
        if (px)
            ++px->referenceCount;
    }
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px)
            ++px->referenceCount;
    }
    ~intrusive_ptr()
    {
        if (px)
            px->drop();
    }
    T* operator->() const
    {
        return px;
    }

    T* px;
};
} // namespace boost

namespace glitch {
namespace io {
class IWriteFile : public IReferenceCounted {
};

class IFileSystem {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual IWriteFile* createAndWriteFile(const char* name, bool append); // +20
};
} // namespace io

namespace video {
class CTextureManager {
public:
    unsigned char unknown0[116];
    unsigned int flags; // +116
};

class IVideoDriver {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void setTextureCreationFlag(int flag, bool enabled); // +128

    unsigned char unknown4[220];
    CTextureManager* textureManager; // +224
};
} // namespace video

namespace scene {
enum E_SCENE_NODE_TYPE { ESNT_LIGHT = 0x7468676c };

class ISceneNode : public virtual IReferenceCounted {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void setVisible(bool visible); // +72
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void addChild(ISceneNode* child); // +92
    virtual void slot24();
    virtual void slot25();
    virtual void remove(); // +104

    void getSceneNodesFromType(E_SCENE_NODE_TYPE type,
                               std::vector<ISceneNode*, core::SAllocator<ISceneNode*, memory::EMH_DEFAULT> >& nodes);
    ISceneNode* getSceneNodeFromUID(const char* uid);
};

class CDummyTransformationSceneNode : public ISceneNode {
public:
    CDummyTransformationSceneNode(int id);

    unsigned char unknown4[388];
};

class CLightSceneNode : public ISceneNode {
public:
    CLightSceneNode(bool directional);

    unsigned char unknown4[332];
};

class CBatchMesh : public IReferenceCounted {
public:
    CBatchMesh(unsigned int segmentCount);
    void quantizeComponents(bool positions, bool normals, video::IVideoDriver* driver);

    unsigned char unknown8[116];
};

class ISegmentCompileCallback {
public:
    virtual ~ISegmentCompileCallback() {}
    virtual void keyFunction();
};

class CSceneManager {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void compile(ISceneNode* root, ISceneNode* target, int flags,
                         ISegmentCompileCallback* callback, int reserved, void* extra); // +88

    ISceneNode* rootNode; // +4
    unsigned char unknown8[584];
    bool compiling; // +592
};
} // namespace scene

namespace collada {
class CColladaFactory {
};

class CResFileManager {
public:
    static CResFileManager* Inst;

    unsigned char unknown0[36];
    CColladaFactory* factory; // +36
};

class CColladaDatabase {
public:
    static scene::ISceneNode* constructScene(video::IVideoDriver* driver, const char* file,
                                             CColladaFactory* factory);
    static scene::ISceneNode* constructScene(video::IVideoDriver* driver, const char* file, bool shared,
                                             CColladaFactory* factory);
};
} // namespace collada
} // namespace glitch

class CCustomResFactory : public glitch::collada::CColladaFactory {
public:
    CCustomResFactory() {}
    virtual void keyFunction();
};

class CGameFactory : public glitch::collada::CColladaFactory {
public:
    static CGameFactory* getInstance();
};

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    static CLightFactory* getInstance();
};

class CCustomBatchMeshExt : public glitch::scene::CBatchMesh {
public:
    CCustomBatchMeshExt(unsigned int segmentCount)
        : glitch::scene::CBatchMesh(segmentCount), unknown124(0), unknown128(0), unknown132(0)
    {
    }
    virtual void keyFunction();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void writeTo(glitch::io::IWriteFile* file, glitch::video::IVideoDriver* driver, int flags,
                         bool first, bool second); // +52

    int unknown124;
    int unknown128;
    int unknown132;
};

class CCustomBatchGridSceneNode : public glitch::scene::ISceneNode {
public:
    CCustomBatchGridSceneNode(const glitch::core::dimension2d<unsigned int>& cells, unsigned int levels, int id,
                              boost::intrusive_ptr<glitch::scene::CBatchMesh>& mesh);

    unsigned char unknown4[524];
};

struct SCustomBatchCompileCallback : public glitch::scene::ISegmentCompileCallback {
    SCustomBatchCompileCallback(glitch::scene::CSceneManager* manager);
    virtual void callbackKeyFunction();

    glitch::scene::CSceneManager* manager;
};

struct CompileExtra {
    int unknown0;
    int unknown4;
    int unknown8;
};

class IrrlichtDevice {
public:
    unsigned char unknown0[16];
    glitch::video::IVideoDriver* videoDriver; // +16
    unsigned char unknown20[8];
    glitch::scene::CSceneManager* sceneManager; // +28
    unsigned char unknown32[20];
    glitch::io::IFileSystem* fileSystem; // +52
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    IrrlichtDevice* device; // +0x179bc
};

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    void setup();
};

class CStreamTextureManager {
public:
    static CStreamTextureManager* Get();
    void Init();
};

void PostBatchCompilationStep(boost::intrusive_ptr<glitch::scene::CBatchMesh> mesh);

extern const char* g_loadBdaeFileName;
extern const char* g_batchFileName;
extern bool gUseDynamicLights;

void buildBatchMesh()
{
    IrrlichtDevice* device = Application::GetInstance()->device;
    glitch::video::IVideoDriver* driver = device->videoDriver;
    glitch::scene::CSceneManager* manager = device->sceneManager;
    SceneNodeManager::getInstance()->setup();
    driver->setTextureCreationFlag(256, true);
    driver->setTextureCreationFlag(16, true);
    driver->textureManager->flags &= ~1u;
    CCustomResFactory* factory = new (APPLICATION_FILE, 737, 1) CCustomResFactory;
    glitch::collada::CResFileManager::Inst->factory = factory;
    CStreamTextureManager::Get()->Init();

    glitch::scene::ISceneNode* scene = glitch::collada::CColladaDatabase::constructScene(
        driver, g_loadBdaeFileName, CGameFactory::getInstance());
    std::vector<glitch::scene::ISceneNode*,
                glitch::core::SAllocator<glitch::scene::ISceneNode*, glitch::memory::EMH_DEFAULT> > lights;
    scene->getSceneNodesFromType(glitch::scene::ESNT_LIGHT, lights);
    for (int i = 0; static_cast<unsigned int>(i) < static_cast<unsigned int>(lights._M_finish - lights._M_start); ++i)
        lights[i]->setVisible(false);

    glitch::scene::ISceneNode* sunAnchor =
        new (APPLICATION_FILE, 760, 1) glitch::scene::CDummyTransformationSceneNode(0);
    glitch::scene::ISceneNode* sunDummy;
    if (gUseDynamicLights) {
        glitch::scene::ISceneNode* sun = glitch::collada::CColladaDatabase::constructScene(
            driver, "sun.bdae", true, CLightFactory::getInstance());
        glitch::scene::ISceneNode* light = new (APPLICATION_FILE, 766, 1) glitch::scene::CLightSceneNode(true);
        manager->rootNode->addChild(sun);
        manager->rootNode->addChild(light);
        sunDummy = sun->getSceneNodeFromUID("sun_dummy-node");
    } else {
        sunDummy = scene->getSceneNodeFromUID("sun_dummy-node");
    }
    if (sunDummy)
        sunDummy->addChild(sunAnchor);

    boost::intrusive_ptr<glitch::scene::CBatchMesh> mesh(new (APPLICATION_FILE, 787, 1) CCustomBatchMeshExt(48));
    glitch::core::dimension2d<unsigned int> cells(48, 48);
    CCustomBatchGridSceneNode* grid = new (APPLICATION_FILE, 789, 1) CCustomBatchGridSceneNode(cells, 2, -1, mesh);
    manager->rootNode->addChild(grid);
    SCustomBatchCompileCallback callback(manager);
    manager->compiling = false;
    manager->rootNode->addChild(scene);
    scene->drop();
    CompileExtra extra = {0, 0, 0};
    manager->compile(manager->rootNode, grid, 0, &callback, 0, &extra);
    PostBatchCompilationStep(mesh);
    manager->compiling = true;
    scene->remove();
    mesh->quantizeComponents(false, false, driver);
    grid->drop();

    void* existing = fopen(g_batchFileName, "rb");
    if (existing) {
        fclose(existing);
        remove(g_batchFileName);
    }
    glitch::io::IWriteFile* file = device->fileSystem->createAndWriteFile(g_batchFileName, false);
    static_cast<CCustomBatchMeshExt*>(mesh.px)->writeTo(file, driver, 0, true, true);
    file->drop();
}
