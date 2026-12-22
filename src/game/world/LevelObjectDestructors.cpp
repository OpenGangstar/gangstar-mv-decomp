// Reconstructed from Miami retail assembly.
// Partial Miami ABI view of LevelObject. Releases the highlight node to its
// pool, drops (or for pool-less objects, detaches and releases as an
// all-in-one) the scene node, then frees the name buffer and the physics
// attributes. LevelObject::slot0 is an undefined key function so the vtable
// stays external.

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
} // namespace scene
} // namespace glitch

class Application {
public:
    static Application* GetInstance();
};

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    bool drop(int pool, glitch::scene::ISceneNode* node);
};

class PhysicAttributes {
public:
    ~PhysicAttributes();
};

void dropAllInOne(glitch::scene::ISceneNode* node);

class LevelObject {
public:
    virtual void slot0();
    virtual ~LevelObject();
    void dropSceneNode();

private:
    static unsigned char s_nodePoolID[256];

    unsigned char unknown4[12];
    glitch::scene::ISceneNode* sceneNode;     // +16
    glitch::scene::ISceneNode* highlightNode; // +20
    PhysicAttributes* physicAttributes;       // +24
    char* name;                               // +28
    int unknown32;
    unsigned char objectType;      // +36
    unsigned char highlightPoolID; // +37
};

LevelObject::~LevelObject()
{
    Application::GetInstance();
    if (highlightPoolID != 0xff && highlightNode)
        SceneNodeManager::getInstance()->drop(highlightPoolID, highlightNode);
    if (sceneNode) {
        if (s_nodePoolID[objectType] != 0xff) {
            dropSceneNode();
        } else {
            sceneNode->remove();
            dropAllInOne(sceneNode);
        }
    }
    delete[] name;
    name = 0;
    if (physicAttributes) {
        delete physicAttributes;
        physicAttributes = 0;
    }
}
