// Reconstructed from Miami retail assembly. A Node wraps a scene node with an
// optional removal callback (+16) that receives the node and the node's name
// buffer (+8); the destructor notifies, removes and drops the scene node, then
// frees the buffer.

namespace glitch {
namespace scene {
class ISceneNode {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void unknownSlot9();
    virtual void unknownSlot10();
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual void unknownSlot14();
    virtual void unknownSlot15();
    virtual void unknownSlot16();
    virtual void unknownSlot17();
    virtual void unknownSlot18();
    virtual void unknownSlot19();
    virtual void unknownSlot20();
    virtual void unknownSlot21();
    virtual void unknownSlot22();
    virtual void unknownSlot23();
    virtual void unknownSlot24();
    virtual void unknownSlot25();
    virtual void remove();  // slot 26 (+104)
};
}  // namespace scene
}  // namespace glitch

void dropAllInOne(glitch::scene::ISceneNode* node);

class Node {
public:
    typedef void (*RemoveCallback)(void* context, glitch::scene::ISceneNode* node, int flags, char* name);

    ~Node();

private:
    bool active;                          // +0
    glitch::scene::ISceneNode* sceneNode;  // +4
    char* name;                           // +8
    int unknown12;
    RemoveCallback onRemove;              // +16
};

Node::~Node()
{
    if (sceneNode) {
        if (onRemove)
            onRemove(0, sceneNode, 0, name);
        sceneNode->remove();
        dropAllInOne(sceneNode);
        sceneNode = 0;
    }
    if (name) {
        delete[] name;
        name = 0;
    }
}
