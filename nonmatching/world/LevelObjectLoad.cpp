// Reconstructed from Miami retail assembly; near miss, see LevelObjectLoad.md. The operation order
// follows gangstar-wch-decomp src/game/world/LevelObject.cpp (MIT, src/game/world/WCH-LICENSE.txt).
// Fragment: it was compiled inside src/game/world/LevelObject.cpp, with these declarations added
// to that file's class view.

extern "C" char* strstr(const char* text, const char* pattern);

namespace glitch {
namespace collada {
class CColladaFactory {
public:
    virtual ~CColladaFactory();
};

class CColladaDatabase {
public:
    static scene::ISceneNode* constructScene(video::IVideoDriver* driver, const char* file,
                                             CColladaFactory* factory);
    static scene::ISceneNode* constructNode(video::IVideoDriver* driver, const char* file,
                                            const char* node, CColladaFactory* factory);
};
}
} // namespace glitch

struct SceneManagerView {
    int unknown0;
    glitch::scene::ISceneNode* rootNode;            // +0x04
};

struct DeviceView {
    unsigned char unknown0[0x10];
    glitch::video::IVideoDriver* videoDriver;       // +0x10
    unsigned char unknown14[0x1c - 0x14];
    SceneManagerView* sceneManager;                 // +0x1c
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    DeviceView* device;                             // +0x179bc
};

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    static CLightFactory* getInstance();

    bool unknown4;                                  // +0x04
    bool dynamicObject;                             // +0x05, set while a movable object loads
};

glitch::collada::CColladaFactory* GetFactoryFromName(const char* name);
int GetMetatype(int type);
glitch::scene::ISceneNode* grabAllInOne(const char* name);

namespace Structs {
struct GameObjectBasic {
    int type;                                       // +0x00
    char* name;                                     // +0x04
    int flags;                                      // +0x08
    int frameActions;                               // +0x0c
    int unknown10;                                  // +0x10
    int mapIcon;                                    // +0x14
    char* sceneName;                                // +0x18
    char* nodeName;                                 // +0x1c
    int poolSize;                                   // +0x20
    int positionX, positionY, positionZ;            // +0x24
    int rotationX, rotationY, rotationZ;            // +0x30
};
}

// Also needed: LevelObject::Load and `void* GameObjectManager::getObjectList(int)` declared in their
// classes.

// Reads one object record: name, flags, highlight icon and node source. A named node comes
// from the scene database, a pooled scene only registers its pool, and any other scene is
// grabbed or constructed here. The light factory is told when the scene is a movable object.
void LevelObject::Load(const Structs::GameObjectBasic& data, glitch::collada::CColladaFactory* factory)
{
    name = data.name;
    setFrameActions(data.frameActions);
    setMapIcon(data.mapIcon);
    flags = data.flags;
    objectType = GetMetatype();
    factory = GetFactoryFromName(data.sceneName);
    if (factory == CLightFactory::getInstance()) {
        CLightFactory::getInstance()->dynamicObject = false;
        const char* prefixes[] = {"car_", "boat_", "bike_", "heli_", "char_main_"};
        for (unsigned int i = 0; i < sizeof(prefixes) / sizeof(prefixes[0]); ++i) {
            const char* sceneName = data.sceneName;
            const char* match = strstr(sceneName, prefixes[i]);
            if (match && (sceneName == match || match[-1] == '/'))
                CLightFactory::getInstance()->dynamicObject = true;
        }
    }
    if (s_type[objectType] == -1) {
        s_type[objectType] = data.type;
        if (::GetMetatype(objectType) == objectType)
            s_nodePoolMinimumSize[objectType] = data.poolSize;
        else
            s_nodePoolMinimumSize[objectType] = 0;
    }
    if (data.sceneName[0]) {
        if (data.nodeName[0]) {
            sceneNode = glitch::collada::CColladaDatabase::constructNode(
                Application::GetInstance()->device->videoDriver, data.sceneName, data.nodeName, factory);
        } else if (flags & 0x400) {
            s_nodePoolID[objectType] = SceneNodeManager::getInstance()->findOrCreatePool(
                data.sceneName, s_nodePoolMinimumSize[objectType], factory);
        } else {
            sceneNode = grabAllInOne(data.sceneName);
            if (!sceneNode)
                sceneNode = glitch::collada::CColladaDatabase::constructScene(
                    Application::GetInstance()->device->videoDriver, data.sceneName, factory);
        }
    }
    delete[] data.nodeName;
    SetPosition(Vector3(data.positionX, data.positionY, data.positionZ));
    SetRotation(Vector3(data.rotationX, data.rotationY, data.rotationZ));
    if (sceneNode) {
        sceneNode->setScale(Vector3(1, 1, 1));
        sceneNode->setVisible((flags & 3) == 3);
        sceneNode->updateAbsolutePosition(false);
        Application::GetInstance()->device->sceneManager->rootNode->addChild(sceneNode);
    }
    objectList = GameObjectManager::s_gom->getObjectList(getFrameActions());
    setSpawnType(s_type[objectType]);
    delete[] data.sceneName;
    if (factory == CLightFactory::getInstance())
        CLightFactory::getInstance()->dynamicObject = false;
}
