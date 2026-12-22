// Reconstructed from Miami retail assembly (Helicopter::setupSceneNode).
// Partial Miami ABI view; offsets follow the retail loads and stores.
// Each UID string is a separate named array so that each one gets its own
// read-only section; retail places these strings in three separate places.

namespace glitch {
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

class Helicopter : public Vehicle {
public:
    // Declared first so this file does not own Helicopter's vtable.
    virtual ~Helicopter();
    int setupSceneNode(int type, glitch::scene::ISceneNode* node, int pool, void** data);
};

static const char k_Helis_00_mesh[] = "Helis_00-mesh";
static const char k_Helis_01_mesh[] = "Helis_01-mesh";
static const char k_Helis_00_alpha_mesh[] = "Helis_00_alpha-mesh";
static const char k_Helis_01_alpha_mesh[] = "Helis_01_alpha-mesh";
static const char k_wheel_front_left_node[] = "wheel_front_left-node";
static const char k_wheel_front_right_node[] = "wheel_front_right-node";
static const char k_wheel_back_left_node[] = "wheel_back_left-node";
static const char k_wheel_back_right_node[] = "wheel_back_right-node";
static const char k_interior_node[] = "interior-node";
static const char k_car_body_node[] = "car_body-node";
static const char k_car_body_mesh_morpher_skin[] = "car_body-mesh-morpher-skin";
static const char k_collision_mesh[] = "collision-mesh";

static inline void setupRenderLayer(glitch::scene::ISceneNode* root, const char* uid)
{
    if (root->getSceneNodeFromUID(uid))
        root->getSceneNodeFromUID(uid)->setRenderingLayer(151);
}

int Helicopter::setupSceneNode(int type, glitch::scene::ISceneNode* node, int pool, void** data)
{
    const int result = Vehicle::setupSceneNode(type, node, pool, data);
    Application::GetInstance();
    data[17] = node->getSceneNodeFromUID(k_Helis_00_mesh);
    data[19] = node->getSceneNodeFromUID(k_Helis_01_mesh);
    data[18] = node->getSceneNodeFromUID(k_Helis_00_alpha_mesh);
    data[20] = node->getSceneNodeFromUID(k_Helis_01_alpha_mesh);
    data[22] = node->getSceneNodeFromUID(k_wheel_front_left_node);
    data[23] = node->getSceneNodeFromUID(k_wheel_front_right_node);
    data[24] = node->getSceneNodeFromUID(k_wheel_back_left_node);
    data[25] = node->getSceneNodeFromUID(k_wheel_back_right_node);
    data[21] = node->getSceneNodeFromUID(k_interior_node);
    data[11] = node->getSceneNodeFromUID(k_car_body_node);
    data[26] = node->getSceneNodeFromUID(k_car_body_mesh_morpher_skin);
    setupRenderLayer(node, k_car_body_mesh_morpher_skin);
    setupRenderLayer(node, k_Helis_00_mesh);
    setupRenderLayer(node, k_Helis_01_mesh);
    data[27] = node->getSceneNodeFromUID(k_collision_mesh);
    if (glitch::scene::ISceneNode* collision = node->getSceneNodeFromUID(k_collision_mesh))
        collision->setVisible(false);
    return result;
}
