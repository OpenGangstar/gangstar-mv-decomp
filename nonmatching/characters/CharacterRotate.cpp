// Reconstructed from Miami retail assembly.
// Nonmatching candidate; see the .md file next to this source.
// Partial Miami ABI views only; slot and field names are provisional.

namespace glitch {
namespace core {
template<class T> class CMatrix4 {
public:
    T M[16];
    bool definitelyIdentityMatrix;
};

class quaternion {
public:
    quaternion() {}
    quaternion& operator=(const quaternion& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }
    quaternion& operator=(const CMatrix4<float>& matrix);
    quaternion operator*(const quaternion& other) const;

    float X, Y, Z, W;
};
}
}

typedef glitch::core::CMatrix4<float> matrix4;
typedef glitch::core::quaternion quaternion;

// The retail copy constructor is a GCC .clone.2 specialization that drops
// the eConstructor argument.
void copyMatrix(matrix4* self, const matrix4& other)
    __asm__("_ZN6glitch4core8CMatrix4IfEC1ERKS2_NS2_12eConstructorE.clone.2");
// quaternion::set(0, 0, z) as a GCC .clone.1 specialization: the hidden result
// is in r0 and z in r1.
quaternion zRotation(float z) __asm__("_ZN6glitch4core10quaternion3setEfff.clone.1");

class SceneNode;
struct SceneNodeDispatch {
    void* unknown0[14];
    const matrix4& (*getAbsoluteTransformation)(SceneNode*); // +56
    void* unknown60;
    const matrix4& (*getRelativeTransformation)(SceneNode*); // +64
    void* unknown68[22];
    void (*setRotation)(SceneNode*, const quaternion&);      // +156
};
class SceneNode {
public:
    const SceneNodeDispatch* dispatch;
};

class Character {
public:
    void rotate(float angle, float unused);

private:
    const void* vtable;
    unsigned char unknown4[0x10 - 0x4];
    SceneNode* sceneNode;           // +16
    unsigned char unknown20[0x2e8 - 0x14];
    SceneNode* modelNode;           // +0x2e8
};

void Character::rotate(float angle, float)
{
    quaternion rotation;
    matrix4 transform;
    copyMatrix(&transform, sceneNode->dispatch->getAbsoluteTransformation(sceneNode));
    rotation = transform;
    float radians = angle * 0.017453292f;
    rotation = zRotation(radians) * rotation;
    sceneNode->dispatch->setRotation(sceneNode, rotation);
    copyMatrix(&transform, modelNode->dispatch->getRelativeTransformation(modelNode));
    rotation = transform;
    rotation = zRotation(radians) * rotation;
    modelNode->dispatch->setRotation(modelNode, rotation);
}
