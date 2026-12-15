// Reconstructed from Miami retail assembly.
// The debug-data flag update itself is compiled out; only the child walk remains.

namespace glitch {
namespace scene {

struct SceneNodeListHook {
    SceneNodeListHook* next;
    SceneNodeListHook* previous;
};

class ISceneNodeBase {
public:
    virtual void slot0();
};

// Children are linked through a hook at +4; the child list head is at +0xf4.
class ISceneNode : public ISceneNodeBase, public SceneNodeListHook {
public:
    unsigned char unknown0c[0xf4 - 0x0c];
    SceneNodeListHook children; // +0xf4
};

}
}

class GS3DStuff {
public:
    static void SetDebugDataVisible(glitch::scene::ISceneNode* node, int visible);
};

void GS3DStuff::SetDebugDataVisible(glitch::scene::ISceneNode* node, int visible)
{
    for (glitch::scene::SceneNodeListHook* it = node->children.next; it != &node->children; it = it->next)
        SetDebugDataVisible(static_cast<glitch::scene::ISceneNode*>(it), visible);
}
