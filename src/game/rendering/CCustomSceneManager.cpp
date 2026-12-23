// Reconstructed from Miami retail assembly.
// CCustomSceneManager.cpp translation unit (retail
// sources/Game/GLitchExtensions/CCustomSceneManager.cpp), merged from the
// per-function research units. One class model serves the whole file:
// - glitch::scene::CSceneManager reaches io::IAttributeExchangingObject (a
//   nearly empty virtual primary base) and IReferenceCounted virtually. Its
//   virtual functions are declared in retail vtable order with their retail
//   signatures, because the weak CLowResCitySceneManager vtable is emitted
//   here and must equal retail slot for slot.
// - CCustomSceneManager adds the low-resolution city manager (+0x28c), the
//   ocean node (+0x294) and the ocean position (+0x298); IReferenceCounted
//   sits at +0x2a4. drawAll is its key function and is defined with the
//   open drawing code, so its vtable is not emitted here.
// - CLowResCitySceneManager (704 bytes) has only the header-inline virtual
//   destructor, so its vtable, VTT and construction vtables are weak and
//   emitted with its constructor.
// - IReferenceCounted::onDelete is declared out of line here; its weak copy
//   and the IReferenceCounted vtable belong to another translation unit.
// Driver, camera and scene node slot names other than the consumed ones are placeholders.

namespace glitch {
struct SEvent;

struct SReferenceCount {
    SReferenceCount() : referenceCount(1) {}
    int referenceCount;
};

class IReferenceCounted : public SReferenceCount {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();
    void grab() { ++referenceCount; }
    bool drop() const;
};

namespace memory { enum E_MEMORY_HINT { EMH_DEFAULT }; }

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;
class IFileSystem;
class IReadFile;
class IWriteFile;

class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(IAttributes* out, SAttributeReadWriteOptions* options = 0) const {}
    virtual void deserializeAttributes(IAttributes* in, SAttributeReadWriteOptions* options = 0) {}
    virtual ~IAttributeExchangingObject() {}
};
}

namespace video {
class IVideoDriver {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void setOption(unsigned int option, bool enabled);   // slot 32
    bool getOption(unsigned int option) const { return (options & option) != 0; }

    unsigned char unknown4[0x88 - 4];
    unsigned int options;                                        // +0x88
};
}
namespace gui { class ICursorControl; class IGUIEnvironment; }

namespace core {
template <class T>
inline const T& min_(const T& a, const T& b) { return a < b ? a : b; }
template <class T>
inline const T& max_(const T& a, const T& b) { return a < b ? b : a; }
template <class T>
inline const T clamp(const T& value, const T& low, const T& high) { return min_(max_(value, low), high); }

template <class T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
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

template <class T, memory::E_MEMORY_HINT Hint> class SAllocator;
template <class T> void heapsort(T* array, int size);
}
}

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

// Shared header statics of gameloft::ai: the vehicle state transition tables.
namespace gameloft {
namespace ai {

struct TransitionTable {
    TransitionTable(const int* transitions, int count) : transitions(transitions), count(count) {}

    const int* transitions;
    int count;
};

static const int civ_vehicle_trans[] = {
    0, 2, 3, 1, 0, 1, 1, 2, 3,
};

static const int cop_vehicle_trans[] = {
    1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
    5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1,
};

static const int scripted_vehicle_trans[] = {
    1, 0, 1, 1, 2, 1, 5, 0, 5, 5, 6, 3, 3, 7, 5, 3, 5, 7,
};

static const TransitionTable civ_vehicle(civ_vehicle_trans, 9);
static const TransitionTable cop_vehicle(cop_vehicle_trans, 33);
static const TransitionTable scripted_vehicle(scripted_vehicle_trans, 18);

}
}

namespace std {
template <class T, class Allocator>
class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector();
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }
private:
    T* start;
    T* finish;
    T* endOfStorage;
};
}

namespace boost {
template <class T>
class intrusive_ptr {
public:
    intrusive_ptr(T* p) : px(p)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    inline __attribute__((always_inline)) ~intrusive_ptr()
    {
        if (px != 0)
            intrusive_ptr_release(px);
    }
    T* operator->() const { return px; }
    T* get() const { return px; }
private:
    T* px;
};
}

namespace glitch {
namespace video {
struct SRenderPass {
    int unknown0;
    unsigned int flags;          // +4
    unsigned char unknown8[40];
    bool dirty;                  // +48
};

struct STechnique {
    int unknown0;
    int unknown4;
    SRenderPass* passes;         // +8
};

struct CMaterialRenderer {
    unsigned char unknown0[24];
    STechnique* techniques;      // +24
};

class CMaterial {
public:
    ~CMaterial();
    unsigned char getTechnique() const;

    int referenceCount;          // +0
    CMaterialRenderer* renderer; // +4
};

// always_inline: setOcean inlines this release in retail, while the TU-wide
// inline limit keeps CLowResCitySceneManager D0 from inlining D1.
inline __attribute__((always_inline)) void intrusive_ptr_release(CMaterial* material)
{
    if (__builtin_expect(--material->referenceCount == 0, 0))
        delete material;
}
}

namespace scene {
class IMeshCache;
class CBatchSceneNode;
class ISegmentCompileCallback;
class ISplitSegmentChoiceCallback;
class ISceneUserDataSerializer;
class IMeshWriter;
enum E_SCENE_NODE_TYPE { ESNT_UNKNOWN };
enum E_SCENE_NODE_RENDER_PASS { ESNRP_NONE };
enum EMESH_WRITER_TYPE { EMWT_NONE };

class ISceneNode : public virtual io::IAttributeExchangingObject {
public:
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7(int value);
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual void addChild(ISceneNode* child);   // slot 23
    virtual void slot24();
    virtual void removeAll();                   // slot 25
    virtual void refresh();                     // slot 26
    virtual void slot27(); virtual void slot28(); virtual void slot29(); virtual void slot30();
    virtual void slot31(); virtual void slot32();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index);   // slot 33
    virtual void slot34(); virtual void slot35(); virtual void slot36(); virtual void slot37();
    virtual void slot38(); virtual void slot39(); virtual void slot40(); virtual void slot41();
    virtual void slot42(); virtual void slot43(); virtual void slot44(); virtual void slot45();
    virtual void slot46(); virtual void slot47(); virtual void slot48(); virtual void slot49();
    virtual void slot50(); virtual void slot51(); virtual void slot52();
    virtual void setSlot53(int value);          // slot 53

    ISceneNode* getSceneNodeFromUID(const char* uid);
};

class CBatchSceneNode : public ISceneNode {
};

class ICameraSceneNode : public ISceneNode {
public:
    virtual void slot54(); virtual void slot55(); virtual void slot56(); virtual void slot57();
    virtual void slot58(); virtual void slot59(); virtual void slot60(); virtual void slot61();
    virtual void slot62(); virtual void slot63(); virtual void slot64(); virtual void slot65();
    virtual void slot66(); virtual void slot67(); virtual void slot68(); virtual void slot69();
    virtual void slot70();
    virtual float getNearValue() const;         // slot 71
    virtual float getFarValue() const;          // slot 72
    virtual void slot73(); virtual void slot74(); virtual void slot75();
    virtual void setNearValue(float value);     // slot 76
    virtual void setFarValue(float value);      // slot 77
};

inline void intrusive_ptr_add_ref(ICameraSceneNode* node) { ++node->referenceCount; }
inline void intrusive_ptr_release(ICameraSceneNode* node) { node->drop(); }

class CBatchMesh : public IReferenceCounted {
public:
    CBatchMesh();
    virtual ~CBatchMesh();
    unsigned char unknown8[124 - 8];
};

typedef char CBatchMeshSize[sizeof(CBatchMesh) == 124 ? 1 : -1];

inline void intrusive_ptr_add_ref(CBatchMesh* mesh) { ++mesh->referenceCount; }
inline void intrusive_ptr_release(CBatchMesh* mesh) { mesh->drop(); }

class CSceneManager : public virtual io::IAttributeExchangingObject {
public:
    struct STransparentNodeEntry;
    struct SDefaultNodeEntry { int values[4]; };
    typedef std::vector<SDefaultNodeEntry, core::SAllocator<SDefaultNodeEntry, memory::EMH_DEFAULT> >
        DefaultNodeArray;
    typedef std::vector<ISceneNode*, core::SAllocator<ISceneNode*, memory::EMH_DEFAULT> > SceneNodeArray;

    CSceneManager(video::IVideoDriver* driver, const boost::intrusive_ptr<io::IFileSystem>& fileSystem,
                  gui::ICursorControl* cursorControl, IMeshCache* meshCache, gui::IGUIEnvironment* gui);
    virtual void serializeAttributes(io::IAttributes* out, io::SAttributeReadWriteOptions* options = 0) const;
    virtual void deserializeAttributes(io::IAttributes* in, io::SAttributeReadWriteOptions* options = 0);
    virtual ~CSceneManager();
    virtual ISceneNode* getSceneNodeFromId(int id, ISceneNode* start = 0);
    virtual ISceneNode* getSceneNodeFromUID(const char* uid, ISceneNode* start = 0);
    virtual ISceneNode* getSceneNodeFromName(const char* name, ISceneNode* start = 0);
    virtual ISceneNode* getSceneNodeFromType(E_SCENE_NODE_TYPE type, ISceneNode* start = 0);
    virtual void getSceneNodesFromType(E_SCENE_NODE_TYPE type, SceneNodeArray& outNodes, ISceneNode* start = 0);
    virtual unsigned int registerNodeForRendering(ISceneNode* node,
                                                  const boost::intrusive_ptr<video::CMaterial>& material,
                                                  void* renderData, E_SCENE_NODE_RENDER_PASS pass,
                                                  const core::vector3d<float>* position, int layer);
    virtual void registerSceneNodes(ISceneNode* root);
    virtual void registerSceneNodes(const SceneNodeArray& nodes);
    virtual void registerSceneNodesCompile(ISceneNode* root);
    virtual void registerSceneNodesCompile(const SceneNodeArray& nodes);
    virtual void drawAll(const SceneNodeArray& nodes);
    virtual void drawAll(ISceneNode* root);
    virtual void drawInit(video::IVideoDriver* driver);
    virtual void setupCamera();
    virtual void renderLists(video::IVideoDriver* driver);
    virtual void drawShadowReceivers();
    virtual void compile(const SceneNodeArray& nodes, CBatchSceneNode* batch, bool keep,
                         ISegmentCompileCallback* segmentCallback, ISplitSegmentChoiceCallback* splitCallback,
                         core::vector3d<float> segmentSize);
    virtual void compile(const SceneNodeArray& nodes, CBatchSceneNode* batch, bool keep,
                         ISegmentCompileCallback* segmentCallback, ISplitSegmentChoiceCallback* splitCallback,
                         unsigned int segmentCount);
    virtual void compile(ISceneNode* root, CBatchSceneNode* batch, bool keep,
                         ISegmentCompileCallback* segmentCallback, ISplitSegmentChoiceCallback* splitCallback,
                         core::vector3d<float> segmentSize);
    virtual void compile(ISceneNode* root, CBatchSceneNode* batch, bool keep,
                         ISegmentCompileCallback* segmentCallback, ISplitSegmentChoiceCallback* splitCallback,
                         unsigned int segmentCount);
    virtual void update(float time, bool force);
    virtual bool postEventFromUser(const SEvent& event);
    virtual void clear();
    virtual ISceneNode* addSceneNode(const char* type, ISceneNode* parent = 0);
    virtual CSceneManager* createNewSceneManager(bool cloneContent = false);
    virtual bool saveScene(const char* filename, ISceneUserDataSerializer* userDataSerializer = 0);
    virtual bool saveScene(io::IWriteFile* file, ISceneUserDataSerializer* userDataSerializer = 0);
    virtual bool loadScene(const char* filename, ISceneUserDataSerializer* userDataSerializer = 0);
    virtual bool loadScene(io::IReadFile* file, ISceneUserDataSerializer* userDataSerializer = 0);
    virtual IMeshWriter* createMeshWriter(EMESH_WRITER_TYPE type);

    void setActiveCamera(ICameraSceneNode* camera);

    ISceneNode* root;                                    // +4
    unsigned char unknown8[0x14 - 8];
    video::IVideoDriver* driver;                         // +0x14
    unsigned char unknown18[0x20 - 0x18];
    boost::intrusive_ptr<io::IFileSystem> fileSystem;    // +0x20
    gui::IGUIEnvironment* gui;                           // +0x24
    gui::ICursorControl* cursorControl;                  // +0x28
    unsigned char unknown2c[0x78 - 0x2c];
    DefaultNodeArray defaultNodes;                       // +0x78
    unsigned char unknown84[0xe4 - 0x84];
    ICameraSceneNode* activeCamera;                      // +0xe4
    unsigned char unknowne8[0x170 - 0xe8];
    IMeshCache* meshCache;                               // +0x170
    unsigned char unknown174[0x250 - 0x174];
    bool registeringCity;                                // +0x250
    unsigned char unknown251[0x289 - 0x251];
    bool unknown289;                                     // +0x289
    unsigned char unknown28a[2];
};
}
}

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

inline void* operator new(unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

void* operator new(unsigned int size, int hint, int flags, const char* file, int line);

// This unit is built without per-object data sections, as in retail, so the default section name of
// a string that has its own .rodata row is spelled out.
static const char customSceneManagerSource[] __attribute__((section(".rodata._ZL24customSceneManagerSource"))) =
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\GLitchExtensions\\CCustomSceneManager.cpp";

class CCustomBatchGridSceneNode : public glitch::scene::CBatchSceneNode {
public:
    CCustomBatchGridSceneNode(const glitch::core::dimension2d<unsigned int>& cells, unsigned int levels,
                              int id, boost::intrusive_ptr<glitch::scene::CBatchMesh>& mesh);

    unsigned char storage[536 - 4 - 8];   // between the vtable pointer and IReferenceCounted
};

typedef char CCustomBatchGridSceneNodeSize[sizeof(CCustomBatchGridSceneNode) == 536 ? 1 : -1];

extern bool gUseBatching;
extern bool gDrawWaterFar;
extern bool gDisplayLowRes;

class CLowResCitySceneManager;

class CCustomSceneManager : public glitch::scene::CSceneManager {
public:
    CCustomSceneManager(glitch::video::IVideoDriver* driver,
                        const boost::intrusive_ptr<glitch::io::IFileSystem>& fileSystem,
                        glitch::gui::ICursorControl* cursorControl, glitch::scene::IMeshCache* meshCache,
                        glitch::gui::IGUIEnvironment* gui);
    virtual void drawAll(glitch::scene::ISceneNode* root);
    // Header-inline: retail keeps update as a WEAK copy.
    virtual void update(float time, bool force) { glitch::scene::CSceneManager::update(time, force); }
    virtual ~CCustomSceneManager();

    CLowResCitySceneManager* getLowResCitySceneManager();
    void setLowResCity(glitch::scene::ISceneNode* city);
    void setOcean(glitch::scene::ISceneNode* scene);

    CLowResCitySceneManager* lowResCity;              // +0x28c
    bool needsRegistration;                           // +0x290
    glitch::scene::ISceneNode* ocean;                 // +0x294
    glitch::core::vector3d<float> oceanPosition;      // +0x298
};

class CLowResCitySceneManager : public CCustomSceneManager {
public:
    CLowResCitySceneManager(glitch::video::IVideoDriver* driver,
                            const boost::intrusive_ptr<glitch::io::IFileSystem>& fileSystem,
                            glitch::gui::ICursorControl* cursorControl, glitch::scene::IMeshCache* meshCache,
                            glitch::gui::IGUIEnvironment* gui);
    virtual ~CLowResCitySceneManager() {}

    float getNearPlane();
    void setNearPlane(float nearPlane);
    void drawAllLowRes(glitch::scene::CSceneManager* source);

    int unknown2a4;                                   // +0x2a4
    std::vector<glitch::scene::CSceneManager::STransparentNodeEntry,
                glitch::core::SAllocator<glitch::scene::CSceneManager::STransparentNodeEntry,
                                         glitch::memory::EMH_DEFAULT> > lowResEntries;   // +0x2a8
    float nearPlane;                                  // +0x2b4
};

typedef char CLowResCitySceneManagerSize[sizeof(CLowResCitySceneManager) == 0x2c0 ? 1 : -1];

// GetLowResFarPlane returns the far plane for the low-resolution city. It
// starts from the phone performance setting (+16). Below 60000 it rises
// linearly with the camera target's height: +0 at 1000 units, with the
// full gap to 60000 covered per 4000 units. The result never drops below
// the setting and is capped at 60000. The height comes from the player's
// vehicle (vtable slot 17) when there is one, otherwise from the player's
// entity base (+4). The retail tail duplication depends on core::clamp.
class PlayerBase {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16();
    virtual class Entity* getVehicle();
};

class Entity {
public:
    virtual void slot0();  virtual void slot1();  virtual void slot2();  virtual void slot3();
    virtual void slot4();  virtual void slot5();  virtual void slot6();  virtual void slot7();
    virtual void slot8();  virtual void slot9();  virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual glitch::core::vector3d<float> getPosition();
};

class Player : public PlayerBase, public Entity {
public:
    static Player* s_player;
};

struct PhonePerformance {
    unsigned char unknown0[16];
    int lowResFarPlane;   // +16
};

extern PhonePerformance gPhonePerf;

float GetLowResFarPlane()
{
    float farPlane = gPhonePerf.lowResFarPlane;
    if (farPlane < 60000.0f) {
        float height = 0.0f;
        Player* player = Player::s_player;
        if (player) {
            Entity* vehicle = player->getVehicle();
            Entity* entity = vehicle ? vehicle : player;
            glitch::core::vector3d<float> position = entity->getPosition();
            height = position.Z;
        }
        float scaled = farPlane + ((height - 1000.0f) / 4000.0f) * (60000.0f - farPlane);
        farPlane = glitch::core::clamp(scaled, farPlane, 60000.0f);
    }
    return farPlane;
}

float CLowResCitySceneManager::getNearPlane()
{
    return nearPlane;
}

void CLowResCitySceneManager::setNearPlane(float value)
{
    nearPlane = value;
}

// The destructor releases the low-resolution city manager: it clears the
// manager's root, then drops it through its virtual IReferenceCounted base.
CCustomSceneManager::~CCustomSceneManager()
{
    if (lowResCity) {
        lowResCity->root->removeAll();
        lowResCity->drop();
        lowResCity = 0;
    }
}

CCustomSceneManager::CCustomSceneManager(glitch::video::IVideoDriver* driver,
                                         const boost::intrusive_ptr<glitch::io::IFileSystem>& fileSystem,
                                         glitch::gui::ICursorControl* cursorControl,
                                         glitch::scene::IMeshCache* meshCache, glitch::gui::IGUIEnvironment* gui)
    : glitch::scene::CSceneManager(driver, fileSystem, cursorControl, meshCache, gui)
{
    lowResCity = 0;
    ocean = 0;
}

CLowResCitySceneManager::CLowResCitySceneManager(glitch::video::IVideoDriver* driver,
                                                 const boost::intrusive_ptr<glitch::io::IFileSystem>& fileSystem,
                                                 glitch::gui::ICursorControl* cursorControl,
                                                 glitch::scene::IMeshCache* meshCache,
                                                 glitch::gui::IGUIEnvironment* gui)
    : CCustomSceneManager(driver, fileSystem, cursorControl, meshCache, gui), nearPlane(20000.0f)
{
}

// Lazily creates the 704-byte low-resolution city scene manager, sharing this
// manager's driver, file system, cursor control, mesh cache and GUI environment.
CLowResCitySceneManager* CCustomSceneManager::getLowResCitySceneManager()
{
    if (!lowResCity)
        lowResCity = new (customSceneManagerSource, 337, 1)
            CLowResCitySceneManager(driver, fileSystem, cursorControl, meshCache, gui);
    return lowResCity;
}

// setLowResCity creates the low-resolution city scene manager on first use and
// places the given city node in it. With gUseBatching set it builds a 48x48
// CCustomBatchGridSceneNode over a fresh CBatchMesh, adds the grid and the city
// node to the low-resolution root and compiles the city into the grid while
// registeringCity is cleared, then refreshes the city node.
void CCustomSceneManager::setLowResCity(glitch::scene::ISceneNode* city)
{
    if (lowResCity != 0)
        return;
    lowResCity = new (customSceneManagerSource, 306, 1)
        CLowResCitySceneManager(driver, fileSystem, cursorControl, meshCache, gui);
    if (gUseBatching) {
        boost::intrusive_ptr<glitch::scene::CBatchMesh> mesh(
            new (0, 0, customSceneManagerSource, 310) glitch::scene::CBatchMesh());
        CCustomBatchGridSceneNode* grid = new (0, 0, customSceneManagerSource, 314)
            CCustomBatchGridSceneNode(glitch::core::dimension2d<unsigned int>(48, 48), 2, -1, mesh);
        lowResCity->root->addChild(grid);
        grid->drop();
        registeringCity = false;
        lowResCity->root->addChild(city);
        city->drop();
        lowResCity->compile(city, grid, false, 0, 0, glitch::core::vector3d<float>(0, 0, 0));
        registeringCity = true;
        city->refresh();
    } else {
        lowResCity->root->addChild(city);
    }
}

// setOcean adds the scene to the low-resolution root, then looks up the
// "ocean_lo-mesh" node in it (looked up twice, as in retail). On that node it
// clears pass flag 0x01000000 in the current technique of material 0, marking
// the pass dirty when the flag was set, calls node slot 53 with 140 and clears
// gDrawWaterFar. The two __builtin_expect hints reproduce the retail block
// layout: the dirty store is inline, the last-reference delete out of line.
void CCustomSceneManager::setOcean(glitch::scene::ISceneNode* scene)
{
    if (lowResCity == 0)
        return;
    lowResCity->root->addChild(scene);
    if (scene->getSceneNodeFromUID("ocean_lo-mesh") == 0)
        return;
    glitch::scene::ISceneNode* oceanNode = scene->getSceneNodeFromUID("ocean_lo-mesh");
    boost::intrusive_ptr<glitch::video::CMaterial> material = oceanNode->getMaterial(0);
    unsigned char technique = material->getTechnique();
    glitch::video::SRenderPass* pass = material->renderer->techniques[technique].passes;
    unsigned int flags = pass->flags;
    pass->flags = flags & ~0x01000000u;
    if (__builtin_expect((flags & 0x01000000u) != 0, 1))
        pass->dirty = true;
    oceanNode->setSlot53(140);
    gDrawWaterFar = false;
}

// Uncredited stand-in for the LOCAL .clone.1 that GCC specialised from
// CSceneManager::renderListAutoBatching<SDefaultNodeEntry> in retail. The
// 762-byte body is not reconstructed; only the call to it is.
__attribute__((noinline)) void renderDefaultNodeBatch(glitch::scene::CSceneManager* manager,
                                                      glitch::scene::CSceneManager::DefaultNodeArray& nodes,
                                                      bool flag)
{
}

// drawAllLowRes draws the low-resolution city with the source manager's active
// camera. The camera is moved to this manager, its near plane becomes the old
// far plane and its far plane the low-resolution one; the default node list is
// sorted and drawn, then the camera's planes and owner are restored. Driver
// option 0x100 is switched off for the duration when it was on. The names of
// the camera slots, the option and the two flags are inferred from their use.
void CLowResCitySceneManager::drawAllLowRes(glitch::scene::CSceneManager* source)
{
    needsRegistration = true;
    ocean = 0;
    unknown289 = false;
    if (!gDisplayLowRes)
        return;
    setNearPlane(GetLowResFarPlane());
    bool option = driver->getOption(0x100);
    if (option)
        driver->setOption(0x100, false);
    glitch::scene::ICameraSceneNode* camera = source->activeCamera;
    if (camera) {
        camera->grab();
        source->setActiveCamera(0);
        float nearValue = camera->getNearValue();
        float farValue = camera->getFarValue();
        camera->setNearValue(farValue);
        camera->setFarValue(nearPlane);
        camera->slot4();
        camera->slot7(0);
        setActiveCamera(camera);
        if (needsRegistration)
            registerSceneNodes(static_cast<glitch::scene::ISceneNode*>(0));
        if (defaultNodes.size() > 1)
            glitch::core::heapsort(&defaultNodes[0], defaultNodes.size());
        renderDefaultNodeBatch(this, defaultNodes, true);
        camera->setNearValue(nearValue);
        camera->setFarValue(farValue);
        camera->slot4();
        camera->slot7(0);
        source->setActiveCamera(camera);
        camera->drop();
    }
    if (option)
        driver->setOption(0x100, true);
}
