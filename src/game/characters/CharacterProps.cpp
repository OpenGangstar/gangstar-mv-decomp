// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; slot and field names are provisional.

extern "C" void* memset(void* destination, int value, unsigned int size);

namespace glitch {
namespace core {
struct Matrix4 {
    float M[16];
    bool definitelyIdentity;  // +64
};
}
namespace scene {
class ISceneNode;
struct ISceneNodeDispatch {
    void* unknown0[17];
    void (*setRotationMatrix)(ISceneNode*, const core::Matrix4&); // +68
    void* unknown72[5];
    void (*addChild)(ISceneNode*, ISceneNode*); // +92
    void* unknown96[22];
    void (*updateAbsolutePosition)(ISceneNode*, int); // +184
};
class ISceneNode {
public:
    ISceneNode* getSceneNodeFromUID(const char* uid);

    const ISceneNodeDispatch* dispatch;
};
}
}

using glitch::scene::ISceneNode;

struct Prop {
    ISceneNode* root;        // +0
    const char* parentUID;   // +4
    const char* childUID;    // +8
};

class Character {
public:
    void reparentNodeAndInheritOrientation(ISceneNode* parent, ISceneNode* child);
    void attachProp(const Prop* prop);

private:
    const void* dispatch;
    unsigned char unknown4[0x10 - 0x4];
    ISceneNode* sceneNode;     // +16
    unsigned char unknown20[0x5d0 - 0x14];
    const Prop* attachedProp;  // +0x5d0
};

void Character::reparentNodeAndInheritOrientation(ISceneNode* parent, ISceneNode* child)
{
    if (child && parent) {
        parent->dispatch->addChild(parent, child);
        glitch::core::Matrix4 matrix;
        memset(matrix.M, 0, sizeof(matrix.M));
        matrix.M[10] = 1.0f;
        matrix.M[15] = 1.0f;
        matrix.definitelyIdentity = false;
        matrix.M[0] = -1.0f;
        matrix.M[5] = -1.0f;
        child->dispatch->setRotationMatrix(child, matrix);
        child->dispatch->updateAbsolutePosition(child, 0);
    }
}

void Character::attachProp(const Prop* prop)
{
    ISceneNode* parent = sceneNode->getSceneNodeFromUID(prop->parentUID);
    ISceneNode* child = prop->root->getSceneNodeFromUID(prop->childUID);
    glitch::core::Matrix4 matrix;
    memset(matrix.M, 0, sizeof(matrix.M));
    matrix.M[0] = 1.0f;
    matrix.M[5] = 1.0f;
    matrix.M[10] = 1.0f;
    matrix.M[15] = 1.0f;
    matrix.definitelyIdentity = true;
    child->dispatch->setRotationMatrix(child, matrix);
    parent->dispatch->addChild(parent, child);
    attachedProp = prop;
}
