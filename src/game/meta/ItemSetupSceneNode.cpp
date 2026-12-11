// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/meta/Item.cpp:109-135. MIT notice at src/game/world/WCH-LICENSE.txt.

namespace glitch {
namespace scene {
class ISceneNode {
public:
    ISceneNode* getSceneNodeFromUID(const char* uid);
};
}
namespace collada {
class CColladaFactory;
}
}

typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode*, int, void**);

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    int findOrCreatePool(const char* asset, int minimumSize,
                         glitch::collada::CColladaFactory* factory);
};

class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~LevelObject();

protected:
    unsigned char getObjectType() const { return objectType; }
    static unsigned char s_nodePoolMinimumSize[256];

private:
    // Partial primary layout through the unsigned object-type byte.
    unsigned char beforeSceneNode[0xc];
    glitch::scene::ISceneNode* sceneNode;
    unsigned char beforeObjectType[0x10];
    unsigned char objectType;
};

class Transformation : public LevelObject {};

class Item : public Transformation {
public:
    virtual ~Item();
    virtual SceneNodeCleanup setupSceneNode(int id, glitch::scene::ISceneNode* node,
                                            int count, void** parameters);
};

struct ItemSceneParameters {
    glitch::scene::ISceneNode* node;
    int pool;
};

namespace {
const char collectibleGlow[] __attribute__((aligned(4), section(".rodata.item_collectible_glow")))
    = "collectible_glow_dummy-node";
const char badgeGlow[] __attribute__((aligned(4), section(".rodata.item_badge_glow")))
    = "badge_glow_dummy-node";
const char badgeScene[] __attribute__((aligned(4), section(".rodata.item_badge_scene")))
    = "./sfx_glow_badge.bdae";
const char collectibleScene[] __attribute__((aligned(4), section(".rodata.item_collectible_scene")))
    = "./sfx_glow_collectible.bdae";
}

// The original Item startup owns and initializes this local factory.
// Hidden linkage lets this isolated setup unit address the existing storage.
extern glitch::collada::CColladaFactory billboardFactory
    __asm__("_ZL18s_billboardFactory") __attribute__((visibility("hidden")));

SceneNodeCleanup Item::setupSceneNode(int id, glitch::scene::ISceneNode* node,
                                      int count, void** parameters)
{
    SceneNodeCleanup cleanup = LevelObject::setupSceneNode(id, node, count, parameters);
    ItemSceneParameters& values = *reinterpret_cast<ItemSceneParameters*>(parameters);
    values.node = node->getSceneNodeFromUID(collectibleGlow);
    if (values.node) {
        values.pool = SceneNodeManager::getInstance()->findOrCreatePool(
            collectibleScene, s_nodePoolMinimumSize[getObjectType()] * 2, &billboardFactory);
    } else {
        values.node = node->getSceneNodeFromUID(badgeGlow);
        values.pool = SceneNodeManager::getInstance()->findOrCreatePool(
            badgeScene, s_nodePoolMinimumSize[getObjectType()], &billboardFactory);
    }
    return cleanup;
}
