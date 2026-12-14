// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/Transformation.cpp:76. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI views only. Miami Load passes a null factory and omits
// the WCH material-range check; virtual dispatch offsets come from the
// Miami listings at 0x32fc08.

namespace glitch {
namespace core {

template<class T> class vector3d {
public:
    T X, Y, Z;

    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d& operator=(const vector3d& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    vector3d operator*(T scale) const
    {
        return vector3d(X * scale, Y * scale, Z * scale);
    }
};

class quaternion {
public:
    float X, Y, Z, W;

    quaternion() {}
    quaternion(const vector3d<float>& euler) { set(euler.X, euler.Y, euler.Z); }

    quaternion& operator=(const quaternion& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }

    quaternion& set(float x, float y, float z);
    vector3d<float> operator*(const vector3d<float>& value) const;
};

} // namespace core

namespace collada { class CColladaFactory; }

namespace scene {
class ISceneNode;

// Miami ISceneNode dispatch slots used here.
struct SceneNodeDispatch {
    void* unknown0[39];
    void (*setRotation)(ISceneNode*, const core::quaternion&); // +156
    void* unknown160;
    void (*setPosition)(ISceneNode*, const core::vector3d<float>&); // +164
    void* unknown168[4];
    void (*updateAbsolutePosition)(ISceneNode*, bool); // +184
};

class ISceneNode {
public:
    const SceneNodeDispatch* dispatch;
};
} // namespace scene
} // namespace glitch

namespace Structs {
struct GameObjectBasic {
    unsigned char unknown[0x40];
};

struct Marker : GameObjectBasic {
    int materialID; // +64
    int triangleID; // +68
};
}

class Transformation;

// Miami Transformation vtable slots used by grabSceneNode.
struct TransformationDispatch {
    void* unknown0[23];
    glitch::core::vector3d<float> (*GetPosition)(const Transformation*); // +92
    const glitch::core::quaternion& (*GetRotation)(const Transformation*); // +96
};

class LevelObject {
public:
    glitch::scene::ISceneNode* grabSceneNode(int id, void*** parameters);
    void dropSceneNode();
    void Load(const Structs::GameObjectBasic& data, glitch::collada::CColladaFactory* factory);

    const TransformationDispatch* dispatch;
    unsigned char unknown4[0x10 - 0x4];
    glitch::scene::ISceneNode* sceneNode; // +16
    unsigned char unknown14[0x2c - 0x14];
};

class Transformation : public LevelObject {
public:
    glitch::scene::ISceneNode* grabSceneNode(int id, void*** parameters);
    void dropSceneNode();
    unsigned short GetMatID() const;
    unsigned short GetTriID() const;
    glitch::core::vector3d<float> GetPosition() const;
    const glitch::core::quaternion& GetRotation() const;
    glitch::core::vector3d<float> GetRight() const;
    glitch::core::vector3d<float> GetFront() const;
    void SetPosition(const glitch::core::vector3d<float>& value);
    void SetRotation(const glitch::core::vector3d<float>& value);
    void SetRotation(const glitch::core::quaternion& value);
    void Load(const Structs::Marker& data, glitch::collada::CColladaFactory* factory);

private:
    glitch::core::vector3d<float> position; // +44
    glitch::core::quaternion rotation;      // +56
    unsigned short materialID;              // +72
    unsigned short triangleID;              // +74
};

typedef char TransformationExtent[sizeof(Transformation) == 76 ? 1 : -1];

unsigned short Transformation::GetMatID() const
{
    return materialID;
}

unsigned short Transformation::GetTriID() const
{
    return triangleID;
}

void Transformation::SetPosition(const glitch::core::vector3d<float>& value)
{
    position = value;
}

void Transformation::SetRotation(const glitch::core::quaternion& value)
{
    rotation = value;
}

glitch::core::vector3d<float> Transformation::GetPosition() const
{
    return position;
}

const glitch::core::quaternion& Transformation::GetRotation() const
{
    return rotation;
}

glitch::core::vector3d<float> Transformation::GetFront() const
{
    return rotation * glitch::core::vector3d<float>(0.0f, -1.0f, 0.0f);
}

glitch::core::vector3d<float> Transformation::GetRight() const
{
    return rotation * glitch::core::vector3d<float>(-1.0f, 0.0f, 0.0f);
}

void Transformation::SetRotation(const glitch::core::vector3d<float>& value)
{
    rotation = glitch::core::quaternion(value * 0.017453292f);
}

void Transformation::Load(const Structs::Marker& data, glitch::collada::CColladaFactory*)
{
    LevelObject::Load(data, 0);
    materialID = data.materialID;
    triangleID = data.triangleID;
}

void Transformation::dropSceneNode()
{
    LevelObject::dropSceneNode();
}

glitch::scene::ISceneNode* Transformation::grabSceneNode(int id, void*** parameters)
{
    LevelObject::grabSceneNode(id, parameters);
    glitch::scene::ISceneNode* node = sceneNode;
    node->dispatch->setPosition(node, dispatch->GetPosition(this));
    node->dispatch->setRotation(node, dispatch->GetRotation(this));
    node->dispatch->updateAbsolutePosition(node, false);
    return node;
}
