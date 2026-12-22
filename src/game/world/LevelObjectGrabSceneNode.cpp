// Reconstructed from Miami retail assembly.
// Partial Miami ABI view. Grabs a pooled scene node for objects whose type
// has a node pool and no node yet, then resets its rotation and makes it
// visible. Uncalled scene-node virtuals are placeholders.

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    T X, Y, Z;
};
} // namespace core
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
    virtual void setVisible(bool visible); // +72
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
    virtual void setRotation(const core::vector3d<float>& rotation); // +164
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46(int value); // +184
};
} // namespace scene
} // namespace glitch

class LevelObject;

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    glitch::scene::ISceneNode* grab(int pool, LevelObject* owner, int variant, void*** userData);
};

class LevelObject {
public:
    glitch::scene::ISceneNode* grabSceneNode(int variant, void*** userData);

private:
    static unsigned char s_nodePoolID[256];

    void* vtable;
    unsigned char unknown4[12];
    glitch::scene::ISceneNode* sceneNode; // +16
    unsigned char unknown20[16];
    unsigned char objectType; // +36
};

glitch::scene::ISceneNode* LevelObject::grabSceneNode(int variant, void*** userData)
{
    if (s_nodePoolID[objectType] != 0xff && !sceneNode) {
        sceneNode = SceneNodeManager::getInstance()->grab(s_nodePoolID[objectType], this, variant,
                                                         userData);
        sceneNode->setRotation(glitch::core::vector3d<float>());
        sceneNode->slot46(0);
        sceneNode->setVisible(true);
    }
    return sceneNode;
}
