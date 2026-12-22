// Nonmatching candidate for NpcUnsetupSceneNode (0x32524c).
// Reconstructed from Miami retail assembly.

namespace glitch { namespace scene { class ISceneNode; } }

class Deletable {
public:
    virtual ~Deletable();
};

struct NpcNodeDispatch {
    void* unknown0[50];
    bool (*isShared)(glitch::scene::ISceneNode*); // +200
};
struct NpcNode {
    const NpcNodeDispatch* dispatch;
};

void NpcUnsetupSceneNode(int, glitch::scene::ISceneNode* node, int, void** data)
{
    Deletable* first = static_cast<Deletable*>(data[5]);
    Deletable* second = static_cast<Deletable*>(data[6]);
    NpcNode* view = reinterpret_cast<NpcNode*>(node);
    if (!view->dispatch->isShared(node)) {
        delete second;
        delete first;
    }
}
