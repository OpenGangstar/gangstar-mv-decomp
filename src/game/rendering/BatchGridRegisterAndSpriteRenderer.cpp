// Reconstructed from Miami retail assembly.

namespace glitch {
namespace scene {
class CBatchSceneNode;
class CBatchMesh;
template <class Node, class Mesh> class CBatchGridSceneNodeTmpl {
public:
    void onRegisterSceneNode();
};
}
}

extern bool g_createCollisions;

class CCustomBatchGridSceneNode
    : public glitch::scene::CBatchGridSceneNodeTmpl<glitch::scene::CBatchSceneNode, glitch::scene::CBatchMesh> {
public:
    void onRegisterSceneNode();
    void updateBillboards();
};

void CCustomBatchGridSceneNode::onRegisterSceneNode()
{
    if (g_createCollisions)
        updateBillboards();
    glitch::scene::CBatchGridSceneNodeTmpl<glitch::scene::CBatchSceneNode,
                                           glitch::scene::CBatchMesh>::onRegisterSceneNode();
}

namespace ASprite {
class Renderer {
public:
    virtual ~Renderer();
};

extern Renderer* s_renderer;

void DestroyRenderer()
{
    if (s_renderer)
        delete s_renderer;
    s_renderer = 0;
}
}
