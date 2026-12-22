// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/GS3DStuff.cpp.
// See src/game/world/WCH-LICENSE.txt.
//
// GS3DStuff::CleanNode recursively visits the children of a scene node
// (Miami: intrusive child list at +240 whose hook lives at node+4) and
// removes "_PIVOT" nodes that end up without children.

extern "C" char* strstr(const char* haystack, const char* needle);

namespace glitch {
namespace scene {

struct SceneNodeHook {
    SceneNodeHook* next;
    SceneNodeHook* prev;
};

struct SceneNodeList {
    const SceneNodeHook* begin() const { return root.next; }
    const SceneNodeHook* end() const { return &root; }
    int unknown0;
    SceneNodeHook root;                 // +4
};

class ISceneNode : public SceneNodeHook {
public:
    virtual void method0();
    virtual void method4();
    virtual void method8();
    virtual void method12();
    virtual void method16();
    virtual void method20();
    virtual void method24();
    virtual void method28();
    virtual void method32();
    virtual const char* getName() const;   // +36
    virtual void method40();
    virtual void method44();
    virtual void method48();
    virtual void method52();
    virtual void method56();
    virtual void method60();
    virtual void method64();
    virtual void method68();
    virtual void method72();
    virtual void method76();
    virtual void method80();
    virtual void method84();
    virtual void method88();
    virtual void method92();
    virtual void method96();
    virtual void method100();
    virtual void remove();                  // +104

    const SceneNodeList& getChildren() const;

    unsigned char unknown12[228];
    SceneNodeList Children;                 // +240
};

}
}

static const char pivotNodeMarker[] = "_PIVOT";

class GS3DStuff {
public:
    static void CleanNode(glitch::scene::ISceneNode* node);
};

void GS3DStuff::CleanNode(glitch::scene::ISceneNode* node)
{
    using glitch::scene::ISceneNode;
    using glitch::scene::SceneNodeHook;
    if (!node)
        return;

    const SceneNodeHook* child = node->Children.begin();
    while (child != node->Children.end()) {
        ISceneNode* childNode = static_cast<ISceneNode*>(const_cast<SceneNodeHook*>(child));
        child = child->next;
        CleanNode(childNode);
    }

    if (strstr(node->getName(), pivotNodeMarker)) {
        if (node->getChildren().begin() == node->getChildren().end())
            node->remove();
    }
}
