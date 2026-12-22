// Reconstructed from Miami retail assembly (WCH GS3DStuff::tearDown is the
// counterpart, but Miami tears down a different set of managers).
// Uncalled virtuals are placeholders.

namespace glitch {
class IReferenceCounted {
public:
    bool drop() const;
};

namespace scene {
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
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void remove(); // +104
};
class CBillboardSceneNode;
class IMesh : public IReferenceCounted {
};
} // namespace scene
} // namespace glitch

template<class T> void DropZ(T*& pointer);

class SceneNodeList {
public:
    unsigned int size() const
    {
        return end - begin;
    }
    glitch::scene::ISceneNode*& operator[](unsigned int index)
    {
        return begin[index];
    }
    void clear()
    {
        if (begin != end)
            end = begin;
    }

    glitch::scene::ISceneNode** begin;
    glitch::scene::ISceneNode** end;
    glitch::scene::ISceneNode** capacityEnd;
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    void Clear();
};

class Player {
public:
    static void DeletePlayer();
};

class SpawnPoint {
public:
    static void ClearAllSpawnInstances();
};

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    void tearDown();
};

void DeinitAllInOnes();
void ClearMapTexMat();

class BehaviorManager {
public:
    static void tearDown();
};

class CharacterSFXManager {
public:
    static void deleteInstance();
};

class DayTime {
public:
    static void deinit();
};

class WantedLevelManager {
public:
    static void CleanInstance();
};

class Application {
public:
    static Application* GetInstance();
};

class SSegmentExt {
public:
    ~SSegmentExt();
    static int sOffset;
    static char sBuffer[];

    char unknown0[24];
};

class CollisionBodyDef {
public:
    static int sOffset;
};

class Box2DUserInfo {
public:
    static int sOffset;
};

class CStreamTextureManager {
public:
    static CStreamTextureManager* Get();
    void Uninit();
};

class CameraManager {
public:
    static void clean();
};

class PhysicAttributes {
public:
    static void Clean();
    static void CleanWorld();
};

class Lock {
public:
    static void clean();
};

class SideMissionManager {
public:
    static void clean();
};

class MetroManager {
public:
    ~MetroManager();
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void disable();
};

class TrailMgr {
public:
    virtual ~TrailMgr();
};

class CustomResFactory {
public:
    virtual ~CustomResFactory();
};

class EnvZoneMgr {
public:
    ~EnvZoneMgr();
};

class LevelObject {
public:
    static void freeHighlights();
};

class Map {
public:
    static void FreeInstance();
};

class CarSounds {
public:
    static void Clean();
};

class AnimationManager {
public:
    static void deleteInstance();
};

extern glitch::scene::ISceneNode* gWaterScene;
extern glitch::scene::ISceneNode* gOceanScene;
extern glitch::scene::ISceneNode* gOceanScene2;

class GS3DStuff {
public:
    static void tearDown();

    static SceneNodeList lightsNodes;
    static glitch::scene::ISceneNode* sunNode;
    static glitch::scene::ISceneNode* moonNode;
    static glitch::scene::CBillboardSceneNode* sunGlow;
    static glitch::scene::CBillboardSceneNode* moonGlow;
    static glitch::scene::ISceneNode* skyBox;
    static glitch::scene::IMesh* s_batchMesh;
    static glitch::scene::ISceneNode* usedLightNode;
    static glitch::scene::ISceneNode* lightNode;
    static MetroManager* m_metroMgr;
    static TrailMgr* s_TrailMgr;
    static CustomResFactory* s_customResFactory;
    static EnvZoneMgr* m_envZoneMgr;
};

static inline void RemoveAndDrop(glitch::scene::ISceneNode*& node)
{
    if (node) {
        node->remove();
        node->drop();
        node = 0;
    }
}

void GS3DStuff::tearDown()
{
    GameObjectManager::s_gom->Clear();
    Player::DeletePlayer();
    SpawnPoint::ClearAllSpawnInstances();
    SceneNodeManager::getInstance()->tearDown();
    DeinitAllInOnes();
    BehaviorManager::tearDown();
    CharacterSFXManager::deleteInstance();
    DayTime::deinit();
    WantedLevelManager::CleanInstance();

    for (int index = 0; static_cast<unsigned int>(index) < static_cast<unsigned int>(lightsNodes.end - lightsNodes.begin); ++index)
        lightsNodes[index]->remove();
    lightsNodes.clear();

    Application::GetInstance();
    DropZ(sunNode);
    DropZ(moonNode);
    DropZ(sunGlow);
    DropZ(moonGlow);
    RemoveAndDrop(skyBox);
    DropZ(gWaterScene);
    glitch::scene::IMesh* batchMesh = s_batchMesh;
    s_batchMesh = 0;
    if (batchMesh)
        batchMesh->drop();
    RemoveAndDrop(usedLightNode);
    DropZ(lightNode);
    DropZ(gOceanScene2);
    DropZ(gOceanScene);

    for (char* segment = SSegmentExt::sBuffer; segment < SSegmentExt::sBuffer + SSegmentExt::sOffset;
         segment += sizeof(SSegmentExt))
        reinterpret_cast<SSegmentExt*>(segment)->~SSegmentExt();
    SSegmentExt::sOffset = 0;
    CollisionBodyDef::sOffset = 0;
    Box2DUserInfo::sOffset = 0;

    CStreamTextureManager::Get()->Uninit();
    CameraManager::clean();
    PhysicAttributes::Clean();
    Lock::clean();
    SideMissionManager::clean();
    delete m_metroMgr;
    m_metroMgr = 0;
    PhysicAttributes::CleanWorld();
    ScriptManager::getInstance()->disable();
    delete s_TrailMgr;
    s_TrailMgr = 0;
    LevelObject::freeHighlights();
    Map::FreeInstance();
    CarSounds::Clean();
    delete s_customResFactory;
    delete m_envZoneMgr;
    m_envZoneMgr = 0;
    AnimationManager::deleteInstance();
    ClearMapTexMat();
}
