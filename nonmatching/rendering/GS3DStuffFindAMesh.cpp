// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/GS3DStuff.cpp.
// See src/game/world/WCH-LICENSE.txt.
//
// GS3DStuff::FindAMesh returns the first collada mesh or skinned node that
// is not a plane/jump helper and has no "shadow-mesh" child, searching the
// intrusive child list (Miami: list root at node+244, hook at node+4).

extern "C" char* strstr(const char* haystack, const char* needle);

namespace glitch {
namespace scene {

struct SceneNodeHook {
    SceneNodeHook* next;
    SceneNodeHook* prev;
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
    virtual void method36();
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
    virtual const char* getUID() const;     // +84
    virtual void method88();
    virtual void method92();
    virtual void method96();
    virtual void method100();
    virtual void method104();
    virtual void method108();
    virtual void method112();
    virtual void method116();
    virtual void method120();
    virtual void method124();
    virtual void method128();
    virtual void method132();
    virtual void method136();
    virtual void method140();
    virtual void method144();
    virtual void method148();
    virtual void method152();
    virtual void method156();
    virtual void method160();
    virtual void method164();
    virtual void method168();
    virtual void method172();
    virtual void method176();
    virtual void method180();
    virtual void updateAbsolutePosition(bool recursive); // +184
    virtual unsigned int getType() const;   // +188

    ISceneNode* getSceneNodeFromUID(const char* uid);

    unsigned char unknown12[232];
    SceneNodeHook childRoot;                 // +244
};

}
}

static const char planeNodeMarker[] = "Plane";
static const char jumpNodeMarker[] = "Jump";
static const char lowerPlaneNodeMarker[] = "plane";
static const char lowerJumpNodeMarker[] = "jump";
static const char shadowMeshUID[] = "shadow-mesh";

static const unsigned int colladaMeshNode = 0x6d656164;     // 'daem'
static const unsigned int colladaSkinnedNode = 0x73656164;  // 'daes'

class GS3DStuff {
public:
    static glitch::scene::ISceneNode* FindAMesh(glitch::scene::ISceneNode* node);
};

glitch::scene::ISceneNode* GS3DStuff::FindAMesh(glitch::scene::ISceneNode* node)
{
    using glitch::scene::ISceneNode;
    using glitch::scene::SceneNodeHook;
    node->updateAbsolutePosition(false);
    if ((node->getType() == colladaMeshNode || node->getType() == colladaSkinnedNode) &&
        !strstr(node->getUID(), planeNodeMarker) && !strstr(node->getUID(), jumpNodeMarker) &&
        !strstr(node->getUID(), lowerPlaneNodeMarker) && !strstr(node->getUID(), lowerJumpNodeMarker) &&
        !node->getSceneNodeFromUID(shadowMeshUID)) {
        return node;
    }

    SceneNodeHook* const end = &node->childRoot;
    for (SceneNodeHook* child = end->next; child != end; child = child->next) {
        ISceneNode* mesh = FindAMesh(static_cast<ISceneNode*>(child));
        if (mesh && mesh != node->getSceneNodeFromUID(shadowMeshUID))
            return mesh;
    }
    return 0;
}
