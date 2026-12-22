// Boat::setupSceneNode(), Miami reconstruction from retail assembly (no WCH counterpart).
// After the generic vehicle setup, the boat resolves its named sub-nodes into the per-model scene
// node cache and creates the water-wake pool (and, for police boats, the light pool). Each name is
// a separate named array so that each string gets its own read-only section: retail places a
// string of Boat::loadExtraNodeElements between them. Field names describe observed use only.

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

class Application {
public:
    static Application* GetInstance();
};

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    int findOrCreatePool(const char* file, int count, glitch::collada::CColladaFactory* factory);
};

class LevelObject;

class GameObjectManager {
public:
    static bool isCop(LevelObject* object);
};

struct BoatSceneNodeCache {
    unsigned char unobserved0[44];
    glitch::scene::ISceneNode* bodyMorpher;    // 44
    unsigned char unobserved48[20];
    glitch::scene::ISceneNode* wheelFront;     // 68
    glitch::scene::ISceneNode* wheelBack;      // 72
    glitch::scene::ISceneNode* body;           // 76
    glitch::scene::ISceneNode* waterClipping;  // 80
    glitch::scene::ISceneNode* propeller;      // 84
    glitch::scene::ISceneNode* wakeDummyA;     // 88
    glitch::scene::ISceneNode* wakeDummyB;     // 92
    int wakePool;                              // 96
    int policeLightPool;                       // 100
};

class Vehicle {
public:
    int setupSceneNode(int model, glitch::scene::ISceneNode* root, int flags, void** cache);
};

class Boat : public Vehicle {
public:
    int setupSceneNode(int model, glitch::scene::ISceneNode* root, int flags, void** cache);
};

static const char kWheelFrontNode[] = "wheel_front-node";
static const char kWheelBackNode[] = "wheel_back-node";
static const char kBodyMorpher[] = "car_body-mesh-morpher";
static const char kBodyNode[] = "car_body-node";
static const char kPropellerMesh[] = "propellor-mesh";
static const char kWaterClippingMesh[] = "water_clipping-mesh";
static const char kWakeDummyA[] = "dummy_p_water_boat_00-node";
static const char kWakeDummyB[] = "dummy_p_water_boat_01-node";
static const char kWakeFile[] = "./p_water_boat_00.bdae";
static const char kPoliceLightFile[] = "./light_boat_speedboat_police.bdae";

int Boat::setupSceneNode(int model, glitch::scene::ISceneNode* root, int flags, void** cache)
{
    int result = Vehicle::setupSceneNode(model, root, flags, cache);
    BoatSceneNodeCache* nodes = reinterpret_cast<BoatSceneNodeCache*>(cache);
    Application::GetInstance();
    nodes->wheelFront = root->getSceneNodeFromUID(kWheelFrontNode);
    nodes->wheelBack = root->getSceneNodeFromUID(kWheelBackNode);
    nodes->bodyMorpher = root->getSceneNodeFromUID(kBodyMorpher);
    nodes->body = root->getSceneNodeFromUID(kBodyNode);
    nodes->propeller = root->getSceneNodeFromUID(kPropellerMesh);
    nodes->waterClipping = root->getSceneNodeFromUID(kWaterClippingMesh);
    nodes->wakeDummyA = root->getSceneNodeFromUID(kWakeDummyA);
    nodes->wakeDummyB = root->getSceneNodeFromUID(kWakeDummyB);
    if (nodes->wakeDummyA || nodes->wakeDummyB)
        nodes->wakePool = SceneNodeManager::getInstance()->findOrCreatePool(kWakeFile, 32, 0);
    if (GameObjectManager::isCop(reinterpret_cast<LevelObject*>(this)))
        nodes->policeLightPool = SceneNodeManager::getInstance()->findOrCreatePool(kPoliceLightFile, 8, 0);
    return result;
}
