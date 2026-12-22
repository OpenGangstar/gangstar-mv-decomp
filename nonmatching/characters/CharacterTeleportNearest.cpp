// Reconstructed from Miami retail assembly.
// Nonmatching candidate; see the .md file next to this source.
// Partial Miami ABI views only; slot and field names are provisional.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};

class quaternion {
public:
    quaternion(float x, float y, float z, float w)
    {
        X = x;
        Y = y;
        Z = z;
        W = w;
    }
    quaternion& rotationFromTo(const vector3d<float>& from, const vector3d<float>& to);
    quaternion operator*(const quaternion& other) const;

    float X, Y, Z, W;
};
}
}

typedef glitch::core::vector3d<float> vector3df;
typedef glitch::core::quaternion quaternion;

class PhysicAttributes {
public:
    static vector3df GetRandomDestination(unsigned short triangle, unsigned short& newTriangle,
        const vector3df& position, float minRadius, float maxRadius);
    void Init(unsigned short triangle, unsigned short newTriangle, const vector3df& position);
    float GetHeight(const vector3df& position, float range, int flags, bool exact);
};

class SceneNode;
struct SceneNodeDispatch {
    void* unknown0[14];
    const float* (*getAbsoluteTransformation)(SceneNode*); // +56
};
class SceneNode {
public:
    const SceneNodeDispatch* dispatch;
};

struct BoundingBox {
    unsigned char unknown0[0x8];
    float minZ;   // +8
    unsigned char unknown12[0x14 - 0xc];
    float maxZ;   // +20
};

class Character;
struct CharacterDispatch {
    void* unknown0[23];
    vector3df (*getPosition)(Character*);                       // +92
    const quaternion& (*getRotation)(Character*);               // +96
    void* unknown100[2];
    void (*setPosition)(Character*, const vector3df&);          // +108
    void* unknown112;
    void (*setRotation)(Character*, const quaternion&);         // +116
    void* unknown120[9];
    const BoundingBox* (*getBoundingBox)(Character*);           // +156
    void* unknown160[43];
    void (*leaveVehicle)(Character*, bool);                     // +332
};

class Character {
public:
    unsigned short teleportToNearestTriangle(unsigned short triangle);
    bool isInAVehicle() const;
    void goToIdle();

private:
    float getHeight() { const BoundingBox* box = dispatch->getBoundingBox(this); return box->maxZ - box->minZ; }

    const CharacterDispatch* dispatch;
    unsigned char unknown4[0x10 - 0x4];
    SceneNode* sceneNode;           // +16
    unsigned char unknown20[0x18 - 0x14];
    PhysicAttributes* physics;      // +24
};

unsigned short Character::teleportToNearestTriangle(unsigned short triangle)
{
    if (isInAVehicle())
        dispatch->leaveVehicle(this, false);
    unsigned short newTriangle;
    vector3df destination = PhysicAttributes::GetRandomDestination(triangle, newTriangle,
        dispatch->getPosition(this), 0.0f, 0.0f);
    dispatch->setPosition(this, destination);
    quaternion rotation(0.0f, 0.0f, 0.0f, 1.0f);
    vector3df up(0.0f, 0.0f, 1.0f);
    const float* transform = sceneNode->dispatch->getAbsoluteTransformation(sceneNode);
    rotation.rotationFromTo(up, vector3df(transform[8], transform[9], transform[10]));
    dispatch->setRotation(this, rotation * dispatch->getRotation(this));
    physics->Init(triangle, newTriangle, dispatch->getPosition(this));
    destination.Z = physics->GetHeight(destination, getHeight(), 0, false);
    dispatch->setPosition(this, destination);
    goToIdle();
    return newTriangle;
}
