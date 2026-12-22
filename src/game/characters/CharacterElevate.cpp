// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; slot and field names are provisional.

namespace glitch {
namespace core {
template<class T> class CMatrix4 {
public:
    T& operator[](unsigned int index)
    {
        definitelyIdentityMatrix = false;
        return M[index];
    }

    T M[16];
    bool definitelyIdentityMatrix;
};
}
}

typedef glitch::core::CMatrix4<float> matrix4;

// The retail copy constructor is a GCC .clone.2 specialization that drops
// the eConstructor argument.
void copyMatrix(matrix4* self, const matrix4& other)
    __asm__("_ZN6glitch4core8CMatrix4IfEC1ERKS2_NS2_12eConstructorE.clone.2");

class SceneNode;
struct SceneNodeDispatch {
    void* unknown0[14];
    const matrix4& (*getRelativeTransformation)(SceneNode*); // +56
    void (*setRelativeTransformation)(SceneNode*, const matrix4&); // +60
    void* unknown64[30];
    void (*updateAbsolutePosition)(SceneNode*, bool); // +184
};
class SceneNode {
public:
    const SceneNodeDispatch* dispatch;
};

class Character {
public:
    void elevate(float height);

private:
    const void* vtable;
    unsigned char unknown4[0x10 - 0x4];
    SceneNode* sceneNode; // +16
};

void Character::elevate(float height)
{
    matrix4 transform;
    copyMatrix(&transform, sceneNode->dispatch->getRelativeTransformation(sceneNode));
    transform[14] += height;
    sceneNode->dispatch->setRelativeTransformation(sceneNode, transform);
    sceneNode->dispatch->updateAbsolutePosition(sceneNode, false);
}
