// Adapted from the MIT-licensed WCH Character.cpp at
// 69988911f45f44aa0abe5305ed57be7161e1d984, lines 435-464.
// The reference notice is retained in src/game/rendering/WCH-LICENSE.txt.

namespace glitch {
namespace collada {
class CColladaFactory;
}
namespace scene {

struct ISceneNode;

// Partial view from the Miami primary scene-node address point.
struct SceneNodeVirtuals {
    void (*beforeSetVisible[0x48 / 4])();
    void (*setVisible)(ISceneNode* node, bool visible);
    void (*beforeRemoveChild[(0x60 - 0x4c) / 4])();
    bool (*removeChild)(ISceneNode* node, ISceneNode* child);
};

struct ISceneNode {
    const SceneNodeVirtuals* virtuals;
};

}
}

class CLightFactory {
public:
    // The caller passes the returned pointer as the pool's factory argument.
    static glitch::collada::CColladaFactory* getInstance();
};

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    int findOrCreatePool(const char* path, int count, glitch::collada::CColladaFactory* factory);
};

class Character {
public:
    void removeBloodPuddle();
    static void loadBloodObjects(const char* puddle, const char* splash);

private:
    unsigned char beforeSceneNode[0x10];
    glitch::scene::ISceneNode* sceneNode;
    unsigned char beforeBloodPuddle[0x668 - 0x14];
    glitch::scene::ISceneNode* bloodPuddle;

    static bool b_isBloodOn;
    static int s_bloodpuddle;
    static int s_bloodsplash;
};

void Character::removeBloodPuddle()
{
    if (b_isBloodOn && bloodPuddle) {
        bloodPuddle->virtuals->setVisible(bloodPuddle, false);
        if (sceneNode)
            sceneNode->virtuals->removeChild(sceneNode, bloodPuddle);
        bloodPuddle = 0;
    }
}

void Character::loadBloodObjects(const char* puddle, const char* splash)
{
    if (b_isBloodOn) {
        SceneNodeManager* manager = SceneNodeManager::getInstance();
        s_bloodpuddle = manager->findOrCreatePool(puddle, 8, CLightFactory::getInstance());
        manager = SceneNodeManager::getInstance();
        s_bloodsplash = manager->findOrCreatePool(splash, 8, CLightFactory::getInstance());
    }
}
