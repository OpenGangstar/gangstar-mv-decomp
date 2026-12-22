// Reconstructed from Miami retail assembly. A Node records its creation time
// from the device timer, hides the wrapped scene node and attaches it under
// the scene manager's root node.

namespace glitch {
namespace scene {
class ISceneNode {
public:
    virtual void unknownSceneNodeSlot0();
    virtual void unknownSceneNodeSlot1();
    virtual void unknownSceneNodeSlot2();
    virtual void unknownSceneNodeSlot3();
    virtual void unknownSceneNodeSlot4();
    virtual void unknownSceneNodeSlot5();
    virtual void unknownSceneNodeSlot6();
    virtual void unknownSceneNodeSlot7();
    virtual void unknownSceneNodeSlot8();
    virtual void unknownSceneNodeSlot9();
    virtual void unknownSceneNodeSlot10();
    virtual void unknownSceneNodeSlot11();
    virtual void unknownSceneNodeSlot12();
    virtual void unknownSceneNodeSlot13();
    virtual void unknownSceneNodeSlot14();
    virtual void unknownSceneNodeSlot15();
    virtual void unknownSceneNodeSlot16();
    virtual void unknownSceneNodeSlot17();
    virtual void setVisible(bool visible);  // slot 18 (+72)
    virtual void unknownSceneNodeSlot19();
    virtual void unknownSceneNodeSlot20();
    virtual void unknownSceneNodeSlot21();
    virtual void unknownSceneNodeSlot22();
    virtual void addChild(ISceneNode* child);  // slot 23 (+92)
};

struct ISceneManager {
    void* vtable;
    ISceneNode* root;  // +4
};
}  // namespace scene

class ITimer {
public:
    virtual void unknownTimerSlot0();
    virtual void unknownTimerSlot1();
    virtual void unknownTimerSlot2();
    virtual unsigned int getRealTime();  // slot 3 (+12)
};
}  // namespace glitch

struct Device {
    unsigned char unobserved0[28];
    glitch::scene::ISceneManager* sceneManager;  // +28
    glitch::ITimer* timer;                       // +32
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unobserved0[0x179bc];
    Device* device;  // +0x179bc
};

class Node {
public:
    typedef void (*RemoveCallback)(void* context, glitch::scene::ISceneNode* node, int flags, char* name);

    Node(glitch::scene::ISceneNode* node);

private:
    bool active;                           // +0
    glitch::scene::ISceneNode* sceneNode;  // +4
    char* name;                            // +8
    unsigned int creationTime;             // +12
    RemoveCallback onRemove;               // +16
};

Node::Node(glitch::scene::ISceneNode* node)
    : active(true), sceneNode(node), name(0),
      creationTime(Application::GetInstance()->device->timer->getRealTime()), onRemove(0)
{
    node->setVisible(false);
    Application::GetInstance()->device->sceneManager->root->addChild(node);
}
