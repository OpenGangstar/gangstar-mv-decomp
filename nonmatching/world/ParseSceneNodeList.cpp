// Reconstructed from Miami retail assembly (DayTime.cpp).
// Walks a scene graph and shows or hides every "neon_" node according to
// the current neon state; other nodes are searched recursively.

extern "C" char* strstr(const char* haystack, const char* needle);

bool IsNeonVisible(int& state);

namespace glitch {
namespace scene {
struct SceneNodeListHook {
    SceneNodeListHook* next;
    SceneNodeListHook* prev;
};

class ISceneNodeBase {
public:
    virtual void v000();
    virtual void v004();
    virtual void v008();
    virtual void v00c();
    virtual void v010();
    virtual void v014();
    virtual void v018();
    virtual void v01c();
    virtual void v020();
    virtual const char* getName() const;          // +0x24
    virtual void v028();
    virtual void v02c();
    virtual void v030();
    virtual void v034();
    virtual void v038();
    virtual void v03c();
    virtual void v040();
    virtual void v044();
    virtual void setVisible(bool visible);        // +0x48
};

class ISceneNode;

class SceneNodeIterator {
public:
    explicit SceneNodeIterator(SceneNodeListHook* hook) : node(hook) {}
    ISceneNode& operator*() const;
    SceneNodeIterator& operator++()
    {
        node = node->next;
        return *this;
    }
    bool operator!=(const SceneNodeIterator& other) const { return node != other.node; }

    SceneNodeListHook* node;
};

class SceneNodeList {
public:
    SceneNodeIterator begin() { return SceneNodeIterator(root.next); }
    SceneNodeIterator end() { return SceneNodeIterator(&root); }

    SceneNodeListHook root;
};

class ISceneNode : public ISceneNodeBase, public SceneNodeListHook {
public:
    unsigned char unknownc[0xe8];
    SceneNodeList children;         // +0xf4
};

inline ISceneNode& SceneNodeIterator::operator*() const
{
    return *static_cast<ISceneNode*>(node);
}
}
}

void ParseSceneNodeList(glitch::scene::ISceneNode& node, int& neonState)
{
    for (glitch::scene::SceneNodeIterator it = node.children.begin(); it != node.children.end();
         ++it) {
        glitch::scene::ISceneNode* child = &*it;
        if (__builtin_expect(strstr(child->getName(), "neon_") != 0, 1))
            child->setVisible(IsNeonVisible(neonState));
        else
            ParseSceneNodeList(*child, neonState);
    }
}
