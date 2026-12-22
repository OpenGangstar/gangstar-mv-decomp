// Reconstructed from Miami retail assembly (Moto::setupSceneNode).
// NONMATCHING: see MotoSetupSceneNode.md.
// Partial Miami ABI view; offsets follow the retail loads and stores.
// Each UID string is a separate named array so that each one gets its own
// read-only section; retail places these strings in three separate places.

namespace glitch {
namespace collada {
class CColladaFactory;
}
namespace scene {
struct SceneNodeListHook {
    SceneNodeListHook* next;
    SceneNodeListHook* prev;
};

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
    virtual void setVisible(bool visible); // +0x48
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
    virtual void setRenderingLayer(int layer); // +0xd4
    ISceneNode* getSceneNodeFromUID(const char* uid);

    SceneNodeListHook siblingHook;                  // +0x4
    unsigned char unknownC[0xf4 - 0xc];
    SceneNodeListHook children;                     // +0xf4
};
}
}

class Application {
public:
    static Application* GetInstance();
};

class Vehicle {
public:
    virtual void slot0();
    int setupSceneNode(int type, glitch::scene::ISceneNode* node, int pool, void** data);
};

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    int findOrCreatePool(const char* asset, int count, glitch::collada::CColladaFactory* factory);
};

extern int gNumPooledSmoke;

class Moto : public Vehicle {
public:
    // Declared first so this file does not own Moto's vtable.
    virtual ~Moto();
    int setupSceneNode(int type, glitch::scene::ISceneNode* node, int pool, void** data);
};

static const char k_wheel_front_node[] = "wheel_front-node";
static const char k_wheel_back_node[] = "wheel_back-node";
static const char k_car_body_mesh_morpher[] = "car_body-mesh-morpher";
static const char k_car_body_mesh_morpher_skin[] = "car_body-mesh-morpher-skin";
static const char k_car_body_node[] = "car_body-node";
static const char k_p_smoke_01[] = "./p_smoke_01.bdae";

static void setupRenderLayer(glitch::scene::ISceneNode* node, int layer)
{
    node->setRenderingLayer(layer);
    for (glitch::scene::SceneNodeListHook* it = node->children.next; it != &node->children; it = it->next)
        setupRenderLayer(it ? reinterpret_cast<glitch::scene::ISceneNode*>(reinterpret_cast<char*>(it) - 4) : 0, layer);
}

static inline void setupOptionalRenderLayer(glitch::scene::ISceneNode* root, const char* uid)
{
    if (root->getSceneNodeFromUID(uid))
        root->getSceneNodeFromUID(uid)->setRenderingLayer(151);
}

int Moto::setupSceneNode(int type, glitch::scene::ISceneNode* node, int pool, void** data)
{
    const int result = Vehicle::setupSceneNode(type, node, pool, data);
    Application::GetInstance();
    data[17] = node->getSceneNodeFromUID(k_wheel_front_node);
    data[18] = node->getSceneNodeFromUID(k_wheel_back_node);
    data[11] = node->getSceneNodeFromUID(k_car_body_mesh_morpher);
    setupRenderLayer(node->getSceneNodeFromUID(k_wheel_front_node), 151);
    setupRenderLayer(node->getSceneNodeFromUID(k_wheel_back_node), 151);
    setupOptionalRenderLayer(node, k_car_body_mesh_morpher_skin);
    data[19] = node->getSceneNodeFromUID(k_car_body_node);
    setupRenderLayer(node->getSceneNodeFromUID(k_car_body_node), 151);
    data[20] = (void*)SceneNodeManager::getInstance()->findOrCreatePool(k_p_smoke_01, gNumPooledSmoke, 0);
    return result;
}

