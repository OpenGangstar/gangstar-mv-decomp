// Character fire/water scene-node pools, hearGunshot and shutDown.
// Reconstructed from Miami retail assembly. Pool ids are ints returned by
// SceneNodeManager::findOrCreatePool; -1 marks a released pool.

namespace glitch {
namespace scene { class ISceneNode; }
namespace collada { class CColladaFactory; }
}

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    void drop(int id, glitch::scene::ISceneNode* node);
    int findOrCreatePool(const char* file, int count, glitch::collada::CColladaFactory* factory);
};

class LevelObject {
public:
    static signed char s_type[];

    unsigned char unknown0[0xc];
    LevelObject* next;          // +0xc
    unsigned char unknown10[0x24 - 0x10];
    unsigned char type;         // +0x24
};

class GameObjectManager {
public:
    LevelObject* GetFirst(int list);
    static GameObjectManager* s_gom;
};

class Behavior;

class BehaviorManager {
public:
    static BehaviorManager* getInstance();
    const Behavior* getBehavior(int id) const;
    static const Behavior* SHUTDOWN;
};

class AIController {
public:
    void setBehavior(const Behavior* behavior);
};

enum { LEVEL_OBJECT_TYPE_CHARACTER = 8 };

class Character : public LevelObject {
public:
    void loadFireObjects(const char* file);
    static void freeWaterObjects();
    static void loadWaterObjects(const char* bigSplash, const char* smallSplash);
    static void hearGunshot();
    void shutDown(bool shutDown);
    void setHeardGunshot(bool heard);

    static bool b_isFireOn;
    static int s_bigWaterSplash;
    static int s_smallWaterSplash;

private:
    unsigned char unknown28[0x4a0 - 0x28];
    bool isShutDown;            // +0x4a0
    unsigned char unknown4a1[0x4e8 - 0x4a1];
    AIController* aiController; // +0x4e8
    int behaviorId;             // +0x4ec
    unsigned char unknown4f0[0x66c - 0x4f0];
    int fireNodeId;             // +0x66c
};

void Character::loadFireObjects(const char* file)
{
    if (b_isFireOn)
        fireNodeId = SceneNodeManager::getInstance()->findOrCreatePool(file, 8, 0);
}

void Character::freeWaterObjects()
{
    SceneNodeManager::getInstance()->drop(s_bigWaterSplash, 0);
    SceneNodeManager::getInstance()->drop(s_smallWaterSplash, 0);
    s_bigWaterSplash = -1;
    s_smallWaterSplash = -1;
}

void Character::loadWaterObjects(const char* bigSplash, const char* smallSplash)
{
    s_bigWaterSplash = SceneNodeManager::getInstance()->findOrCreatePool(bigSplash, 8, 0);
    s_smallWaterSplash = SceneNodeManager::getInstance()->findOrCreatePool(smallSplash, 8, 0);
}

void Character::hearGunshot()
{
    for (LevelObject* object = GameObjectManager::s_gom->GetFirst(0); object; object = object->next) {
        if (s_type[object->type] == LEVEL_OBJECT_TYPE_CHARACTER)
            static_cast<Character*>(object)->setHeardGunshot(true);
    }
}

void Character::shutDown(bool shutDown)
{
    if (shutDown)
        aiController->setBehavior(BehaviorManager::SHUTDOWN);
    else
        aiController->setBehavior(BehaviorManager::getInstance()->getBehavior(behaviorId));
    isShutDown = shutDown;
}
