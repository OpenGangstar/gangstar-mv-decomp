// The Transformation.cpp translation unit (file symbol 13304,
// Game/Gangstar/Transformation.cpp), reconstructed from Miami retail assembly.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/Transformation.{h,cpp}; MIT notice retained in
// src/game/world/WCH-LICENSE.txt.
//
// Merged from transformation and transformation-deleting-destructor. Miami Load
// passes a null factory and omits the WCH material-range check. grabSceneNode is
// the key function, so _ZTV14Transformation is emitted here; the LevelObject
// slots follow the retail vtable.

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
    quaternion(float x, float y, float z, float w) : X(x), Y(y), Z(z), W(w) {}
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

}  // namespace core

namespace collada { class CColladaFactory; }
namespace video { class IVideoDriver; }

namespace scene {
class ISceneNode;

// Miami ISceneNode dispatch slots used here.
struct SceneNodeDispatch {
    void* unknown0[39];
    void (*setRotation)(ISceneNode*, const core::quaternion&);       // +156
    void* unknown160;
    void (*setPosition)(ISceneNode*, const core::vector3d<float>&);  // +164
    void* unknown168[4];
    void (*updateAbsolutePosition)(ISceneNode*, bool);               // +184
};

class ISceneNode {
public:
    const SceneNodeDispatch* dispatch;
};
}  // namespace scene
}  // namespace glitch

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

namespace Structs {
struct GameObjectBasic {
    unsigned char unknown[0x40];
};

struct Marker : GameObjectBasic {
    int materialID;  // +64
    int triangleID;  // +68
};
}  // namespace Structs

typedef glitch::core::vector3d<float> vector3df;

class LevelObject {
public:
    LevelObject();
    virtual glitch::scene::ISceneNode* grabSceneNode(int id, void*** parameters);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual vector3df getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual vector3df GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual vector3df GetRight() const;
    virtual vector3df GetFront() const;
    virtual void SetPosition(const vector3df&);
    virtual void SetRotation(const vector3df&);
    virtual void SetRotation(const glitch::core::quaternion&);
    virtual void moveTo(LevelObject*);
    virtual void* getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual float getSpeed() const;
    virtual vector3df getLinearVelocity() const;
    virtual float getHeight() const;
    virtual void* getSkinMesh();
    virtual void* getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void enable();
    virtual void disable();
    virtual void init();
    virtual void clean();
    virtual void applyDamage(int, int, LevelObject*);
    virtual void setAnimation(int, int, bool, int, bool);
    virtual void setAnimation(int, float, bool, int, int);
    virtual void setNextAnimation(int, int, bool, int, bool);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual void playSFX(int);

    void Load(const Structs::GameObjectBasic& data, glitch::collada::CColladaFactory* factory);

protected:
    unsigned char unknown4[0x10 - 0x4];
    glitch::scene::ISceneNode* sceneNode;  // +16
    unsigned char unknown14[0x2c - 0x14];
};

class Transformation : public LevelObject {
public:
    Transformation();
    virtual glitch::scene::ISceneNode* grabSceneNode(int id, void*** parameters);
    virtual void dropSceneNode();
    virtual ~Transformation();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual vector3df GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual vector3df GetRight() const;
    virtual vector3df GetFront() const;
    virtual void SetPosition(const vector3df& value);
    virtual void SetRotation(const vector3df& value);
    virtual void SetRotation(const glitch::core::quaternion& value);

    void Load(const Structs::Marker& data, glitch::collada::CColladaFactory* factory);

private:
    vector3df position;                // +44
    glitch::core::quaternion rotation;  // +56
    unsigned short materialID;          // +72
    unsigned short triangleID;          // +74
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

void Transformation::SetPosition(const vector3df& value)
{
    position = value;
}

void Transformation::SetRotation(const glitch::core::quaternion& value)
{
    rotation = value;
}

vector3df Transformation::GetPosition() const
{
    return position;
}

const glitch::core::quaternion& Transformation::GetRotation() const
{
    return rotation;
}

vector3df Transformation::GetFront() const
{
    return rotation * vector3df(0.0f, -1.0f, 0.0f);
}

vector3df Transformation::GetRight() const
{
    return rotation * vector3df(-1.0f, 0.0f, 0.0f);
}

void Transformation::SetRotation(const vector3df& value)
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
    node->dispatch->setPosition(node, GetPosition());
    node->dispatch->setRotation(node, GetRotation());
    node->dispatch->updateAbsolutePosition(node, false);
    return node;
}

Transformation::~Transformation()
{
}

// A zero position and an identity rotation.
Transformation::Transformation() : position(0.0f, 0.0f, 0.0f), rotation(0.0f, 0.0f, 0.0f, 1.0f)
{
}
