// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/Vehicle.cpp:1237. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI views only. Dispatch slots are modelled as explicit method
// tables. Miami children are linked through a hook four bytes into the node,
// so converting the first child hook back to its node subtracts four.

namespace glitch {
namespace core {
template<class T> struct aabbox3d;
}

namespace scene {
class ISceneNode;

struct SceneNodeMethods {
    void (*unknown0[13])();
    const core::aabbox3d<float>& (*getTransformedBoundingBox)(const ISceneNode*); // +52
    void (*unknown56[33])();
    int (*getType)(const ISceneNode*);                                            // +188
};

struct SceneNodeDispatch {
    const SceneNodeMethods* methods;
};

struct SceneNodeChildHook {
    SceneNodeChildHook* next;
};

class ISceneNode : public SceneNodeDispatch, public SceneNodeChildHook {
public:
    int getType() const { return methods->getType(this); }
    const core::aabbox3d<float>& getTransformedBoundingBox() const
    {
        return methods->getTransformedBoundingBox(this);
    }
    const ISceneNode* firstChild() const
    {
        const ISceneNode* child = 0;
        if (children)
            child = static_cast<const ISceneNode*>(children);
        return child;
    }

private:
    unsigned char unobserved008[0xf4 - 8];
    SceneNodeChildHook* children; // +0xf4
};
}
}

class Vehicle {
public:
    const glitch::core::aabbox3d<float>& GetMeshBoundingBox(const glitch::scene::ISceneNode* node) const;
};

const glitch::core::aabbox3d<float>& Vehicle::GetMeshBoundingBox(
    const glitch::scene::ISceneNode* node) const
{
    const int colladaMeshNode = 0x6d656164;
    const int colladaSkinnedNode = 0x73656164;
    if (node->getType() == colladaMeshNode || node->getType() == colladaSkinnedNode)
        return node->getTransformedBoundingBox();

    return GetMeshBoundingBox(node->firstChild());
}
