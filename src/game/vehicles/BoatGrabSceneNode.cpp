// Reconstructed from Miami retail assembly (Boat::grabSceneNode and
// Boat::loadExtraNodeElements).
// Partial Miami ABI view; offsets follow the retail loads and stores.

namespace glitch {
class IReferenceCounted {
public:
    bool drop() const;
};
namespace core {
template<class T>
class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T X;
    T Y;
    T Z;
};
}
namespace scene {
class IMesh : public IReferenceCounted {
};

class ISceneNodeAnimator {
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
    virtual void slot16(int); // +0x40
    virtual ISceneNodeAnimator* slot17(); // +0x44
    virtual void slot18(int); // +0x48
};

struct AnimatorListNode {
    AnimatorListNode* next;
    AnimatorListNode* prev;
    ISceneNodeAnimator* element;
};

struct AnimatorList {
    AnimatorListNode* first;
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
    virtual void addChild(ISceneNode* child); // +0x5c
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
    virtual void setPosition(const core::vector3d<float>& position); // +0xa4
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46(int); // +0xb8
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void setRenderingLayer(int layer); // +0xd4
    const AnimatorList& getAnimators() const;
    ISceneNode* getSceneNodeFromUID(const char* uid);
    core::vector3d<float> getAbsolutePosition() const;
};
}

namespace collada {
class CMeshSceneNode;
class CColladaFactory;
}
}

namespace boost {
template<class T>
class intrusive_ptr {
public:
    ~intrusive_ptr()
    {
        if (px != 0)
            px->drop();
    }
    T* px;
};
}

class LevelObject;

enum E_CUSTOM_MATERIAL_TYPE { E_CUSTOM_MATERIAL_TYPE_FORCE_INT = 0x7fffffff };

class GS3DStuff {
public:
    static unsigned int CreateMaterialRenderer(const char* name, E_CUSTOM_MATERIAL_TYPE type);
    static void ChangeMaterialType(glitch::collada::CMeshSceneNode* node, int material, unsigned int type);
};

class GameObjectManager {
public:
    static bool isCop(LevelObject* object);
};

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    glitch::scene::ISceneNode* grab(int pool, LevelObject* owner, int, void*** data);
    int findOrCreatePool(const char* asset, int count, glitch::collada::CColladaFactory* factory);
};

class CollisionMeshSource {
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
    virtual void slot53();
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void slot61();
    virtual boost::intrusive_ptr<glitch::scene::IMesh> getCollisionMesh(); // +0xf8
};

class CollisionMesh {
public:
    void setMesh(boost::intrusive_ptr<glitch::scene::IMesh> mesh);
    void* mesh;
};

struct VehicleWheel {
    glitch::scene::ISceneNode* parent; // +0x0
    glitch::scene::ISceneNode* node;   // +0x4
    unsigned char unknown8[0x48 - 0x8];
};

class Application {
public:
    static Application* GetInstance();
};

class Vehicle {
public:
    virtual void slot0();
    int grabSceneNode(int type, void*** data);
    void enableSkinning(bool enabled);
    void enableBackfaceCulling(bool enabled);
    void toggleInterior(bool visible);
    void CreateBody();

    unsigned short objectFlags;      // +0x4, bit 0 = has physics body
    unsigned char unknown6[0x10 - 0x6];
    glitch::scene::ISceneNode* sceneNode;    // +0x10
    unsigned char unknown14[0x84 - 0x14];
    int wheelCount;                  // +0x84
    VehicleWheel* wheels;            // +0x88
    unsigned char unknown8c[0xfc - 0x8c];
    unsigned int wheelSpacing;       // +0xfc
    unsigned char unknown100[0x160 - 0x100];
    glitch::scene::ISceneNode* lodNode;      // +0x160
    glitch::scene::ISceneNode* unknown164;   // +0x164
    unsigned char unknown168[0x278 - 0x168];
    glitch::scene::ISceneNode* skinNode;     // +0x278
    glitch::scene::ISceneNode* bodyNode;     // +0x27c
    unsigned char unknown280[0x344 - 0x280];
    CollisionMeshSource* collisionSource;    // +0x344
    CollisionMesh collisionMesh;             // +0x348
    unsigned char unknown34c[0x41c - 0x34c];
    glitch::scene::ISceneNode* hullNode;     // +0x41c
    glitch::scene::ISceneNode* waterNode;    // +0x420
};

class Boat : public Vehicle {
public:
    // Declared first so this file does not own Boat's vtable.
    virtual ~Boat();
    int grabSceneNode(int type, void*** data);
    void loadExtraNodeElements();

    glitch::scene::ISceneNode* propellerNode;      // +0x424
    glitch::scene::ISceneNode* wakeParents[2];     // +0x428
    glitch::scene::ISceneNode* wakeNodes[2];       // +0x430
    int wakePool;                                  // +0x438
    unsigned char unknown43c[0x454 - 0x43c];
    int copPool;                                   // +0x454
};

int Boat::grabSceneNode(int type, void***)
{
    void** info;
    const int result = Vehicle::grabSceneNode(type ? type : 26, &info);
    wheels[0].parent = (glitch::scene::ISceneNode*)info[17];
    wheels[2].parent = (glitch::scene::ISceneNode*)info[18];
    hullNode = (glitch::scene::ISceneNode*)info[19];
    propellerNode = (glitch::scene::ISceneNode*)info[21];
    wakeParents[0] = (glitch::scene::ISceneNode*)info[22];
    wakeParents[1] = (glitch::scene::ISceneNode*)info[23];
    SceneNodeManager* manager = SceneNodeManager::getInstance();
    if (GameObjectManager::isCop((LevelObject*)this)) {
        copPool = (int)info[25];
        bodyNode = manager->grab(copPool, 0, 0, 0);
        bodyNode->setVisible(false);
        hullNode->addChild(bodyNode);
    }
    if (wakeParents[0] || wakeParents[1]) {
        wakePool = (int)info[24];
        if (wakeParents[0]) {
            wakeNodes[0] = manager->grab(wakePool, 0, 0, 0);
            wakeNodes[0]->setVisible(false);
            glitch::scene::ISceneNodeAnimator* animator = wakeNodes[0]->getAnimators().first->element->slot17();
            if (animator)
                animator->slot18(0);
            wakeParents[0]->addChild(wakeNodes[0]);
        }
        if (wakeParents[1]) {
            wakeNodes[1] = manager->grab(wakePool, 0, 0, 0);
            wakeNodes[1]->setVisible(false);
            glitch::scene::ISceneNodeAnimator* animator = wakeNodes[1]->getAnimators().first->element->slot17();
            if (animator)
                animator->slot18(0);
            wakeParents[1]->addChild(wakeNodes[1]);
        }
    }
    waterNode = (glitch::scene::ISceneNode*)info[20];
    const unsigned int material =
        GS3DStuff::CreateMaterialRenderer("UNLIT_NON_TEXTURED_NO_COLORMASK", (E_CUSTOM_MATERIAL_TYPE)22);
    GS3DStuff::ChangeMaterialType((glitch::collada::CMeshSceneNode*)waterNode, 0, material);
    waterNode->setRenderingLayer(145);
    skinNode->setRenderingLayer(200);
    enableBackfaceCulling(true);
    if (objectFlags & 1)
        CreateBody();
    return result;
}

void Boat::loadExtraNodeElements()
{
    Application::GetInstance();
    wheels[0].parent = sceneNode->getSceneNodeFromUID("wheel_front-node");
    wheels[2].parent = sceneNode->getSceneNodeFromUID("wheel_back-node");
    skinNode = sceneNode->getSceneNodeFromUID("car_body-mesh-morpher");
    hullNode = sceneNode->getSceneNodeFromUID("car_body-node");
    propellerNode = sceneNode->getSceneNodeFromUID("propellor-mesh");
    waterNode = sceneNode->getSceneNodeFromUID("water_clipping-mesh");
    wakeParents[0] = sceneNode->getSceneNodeFromUID("dummy_p_water_boat_00-node");
    wakeParents[1] = sceneNode->getSceneNodeFromUID("dummy_p_water_boat_01-node");
    SceneNodeManager* manager = SceneNodeManager::getInstance();
    if (wakeParents[0] || wakeParents[1]) {
        wakePool = SceneNodeManager::getInstance()->findOrCreatePool("./p_water_boat_00.bdae", 8, 0);
        if (wakeParents[0]) {
            wakeNodes[0] = manager->grab(wakePool, 0, 0, 0);
            wakeNodes[0]->setVisible(false);
            glitch::scene::ISceneNodeAnimator* animator = wakeNodes[0]->getAnimators().first->element->slot17();
            if (animator)
                animator->slot16(0);
            wakeParents[0]->addChild(wakeNodes[0]);
        }
        if (wakeParents[1]) {
            wakeNodes[1] = manager->grab(wakePool, 0, 0, 0);
            wakeNodes[1]->setVisible(false);
            glitch::scene::ISceneNodeAnimator* animator = wakeNodes[1]->getAnimators().first->element->slot17();
            if (animator)
                animator->slot16(0);
            wakeParents[1]->addChild(wakeNodes[1]);
        }
    }
    const unsigned int material =
        GS3DStuff::CreateMaterialRenderer("UNLIT_NON_TEXTURED_NO_COLORMASK", (E_CUSTOM_MATERIAL_TYPE)22);
    GS3DStuff::ChangeMaterialType((glitch::collada::CMeshSceneNode*)waterNode, 0, material);
    waterNode->setRenderingLayer(145);
    skinNode->setRenderingLayer(200);
}
