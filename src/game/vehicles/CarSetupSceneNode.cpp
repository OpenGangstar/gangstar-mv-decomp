// Car::setupSceneNode(int, ISceneNode*, int, void**), Miami reconstruction from retail assembly.
// After the generic vehicle setup, caches the wheel, interior, root, body-morpher and collision
// nodes in the per-instance node table, puts them on render layer 151, hides the collision mesh
// and creates the emergency-light pool for police models plus the smoke pool.
// Partial ABI views only: virtual slots without a known name are placeholders named by slot index.

namespace glitch {
namespace collada { class CColladaFactory; }
namespace scene {
class ISceneNode {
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
    virtual void setVisible(bool visible);    // slot 18 (+72)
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
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void setRenderLayer(int layer);   // slot 53 (+212)

    ISceneNode* getSceneNodeFromUID(const char* uid);
};
}
}

class Application {
public:
    static Application* GetInstance();
};

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    void* findOrCreatePool(const char* file, int count, glitch::collada::CColladaFactory* factory);
};

extern int gNumPooledSmoke;
extern int gNumPooledFire;

void setupRenderLayer(glitch::scene::ISceneNode* node, int layer);

class Vehicle {
public:
    glitch::scene::ISceneNode* setupSceneNode(int index, glitch::scene::ISceneNode* node, int flags, void** nodes);

    unsigned char unobserved0[36];
    unsigned char modelId;                     // +36
};

class Car : public Vehicle {
public:
    glitch::scene::ISceneNode* setupSceneNode(int index, glitch::scene::ISceneNode* node, int flags, void** nodes);
};

static const char kWheelFrontLeftNode[] = "wheel_front_left-node";
static const char kWheelFrontRightNode[] = "wheel_front_right-node";
static const char kWheelBackLeftNode[] = "wheel_back_left-node";
static const char kWheelBackRightNode[] = "wheel_back_right-node";
static const char kInteriorNode[] = "interior-node";
static const char kRootNode[] = "root-node";
static const char kBodyMorpherNode[] = "car_body-mesh-morpher-skin";
static const char kCollisionMeshNode[] = "collision-mesh";
static const char kLightSuvCopFile[] = "./light_car_suv_cop.bdae";
static const char kLightPoliceRichFile[] = "./light_car_police_rich.bdae";
static const char kLightSuvFbiFile[] = "./light_car_suv_fbi.bdae";
static const char kLightBearcatFile[] = "./light_car_bearcat.bdae";
static const char kSmokeFile[] = "./p_smoke_01.bdae";

glitch::scene::ISceneNode* Car::setupSceneNode(int index, glitch::scene::ISceneNode* node, int flags, void** nodes)
{
    glitch::scene::ISceneNode* result = Vehicle::setupSceneNode(index, node, flags, nodes);
    Application::GetInstance();

    nodes[17] = node->getSceneNodeFromUID(kWheelFrontLeftNode);
    setupRenderLayer(node->getSceneNodeFromUID(kWheelFrontLeftNode), 151);
    nodes[18] = node->getSceneNodeFromUID(kWheelFrontRightNode);
    setupRenderLayer(node->getSceneNodeFromUID(kWheelFrontRightNode), 151);
    nodes[19] = node->getSceneNodeFromUID(kWheelBackLeftNode);
    setupRenderLayer(node->getSceneNodeFromUID(kWheelBackLeftNode), 151);
    nodes[20] = node->getSceneNodeFromUID(kWheelBackRightNode);
    setupRenderLayer(node->getSceneNodeFromUID(kWheelBackRightNode), 151);
    nodes[21] = node->getSceneNodeFromUID(kInteriorNode);
    setupRenderLayer(node->getSceneNodeFromUID(kInteriorNode), 151);

    nodes[11] = node->getSceneNodeFromUID(kRootNode);
    nodes[22] = node->getSceneNodeFromUID(kBodyMorpherNode);
    if (node->getSceneNodeFromUID(kBodyMorpherNode))
        node->getSceneNodeFromUID(kBodyMorpherNode)->setRenderLayer(151);
    nodes[24] = node->getSceneNodeFromUID(kCollisionMeshNode);
    glitch::scene::ISceneNode* collision = node->getSceneNodeFromUID(kCollisionMeshNode);
    if (collision)
        collision->setVisible(false);

    const unsigned char model = modelId;
    if (model == 61)
        nodes[25] = SceneNodeManager::getInstance()->findOrCreatePool(kLightSuvCopFile, gNumPooledFire, 0);
    else if (model == 60)
        nodes[25] = SceneNodeManager::getInstance()->findOrCreatePool(kLightPoliceRichFile, gNumPooledFire, 0);
    else if (model == 92)
        nodes[25] = SceneNodeManager::getInstance()->findOrCreatePool(kLightSuvFbiFile, gNumPooledFire, 0);
    else if (model == 191 || model == 192)
        nodes[25] = SceneNodeManager::getInstance()->findOrCreatePool(kLightBearcatFile, gNumPooledFire, 0);
    else
        nodes[25] = (void*)-1;
    nodes[23] = SceneNodeManager::getInstance()->findOrCreatePool(kSmokeFile, gNumPooledSmoke, 0);
    return result;
}
