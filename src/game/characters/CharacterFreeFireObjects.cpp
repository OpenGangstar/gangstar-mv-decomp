// Character::freeFireObjects. Reconstructed from Miami retail assembly.
// The fire scene node is dropped from SceneNodeManager, then the node's
// vtable slot 18 (byte offset 0x48) is called with 0 before the pointer is
// cleared. The slot's name is not yet recovered.

namespace glitch {
namespace scene {
class ISceneNode {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual void slot15(); virtual void slot16(); virtual void slot17();
    virtual void slot18(int);
};
}
}

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    void drop(int id, glitch::scene::ISceneNode* node);
};

class Character {
public:
    void freeFireObjects();
    static bool b_isFireOn;

private:
    unsigned char unknown0[0x4c4];
    glitch::scene::ISceneNode* fireNode;   // +0x4c4
    unsigned char unknown4c8[0x66c - 0x4c8];
    int fireNodeId;                         // +0x66c
};

void Character::freeFireObjects()
{
    if (b_isFireOn) {
        SceneNodeManager::getInstance()->drop(fireNodeId, fireNode);
        fireNodeId = -1;
        fireNode->slot18(0);
        fireNode = 0;
    }
}
