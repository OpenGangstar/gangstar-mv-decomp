// Camera.cpp: one source for the retail translation unit Camera.cpp (STT_FILE #14454, retail path
// Game/Camera/Camera.cpp), verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges
// CameraStubs.cpp, CameraAccessors.cpp, Camera::getFacing from CameraFacing.cpp, misc-2's
// CameraHeightQueries.cpp, CameraDestructor.cpp, CameraConstructor.cpp and CameraClean.cpp, and
// Camera::init from the former bespoke camera-init unit (CameraInit.cpp).
//
// Reconstructed from Miami retail assembly; names follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984 (see src/game/world/WCH-LICENSE.txt).
// - The base hooks (enter, exit, updateAngles, updatePosition, zoom, goToSide) and getFacing are
//   inline virtuals: retail keeps them WEAK, emitted through this file's vtable. init, update and
//   debug are pure (init has a qualified-call body). isOnWater is the key function.
// - The destructor is not virtual. It releases the physics joint (+0x28) and body (+0x24) from the
//   shared Box2D world.
// - The constructor clears the position, look-at, a state flag and the physics handles, and creates
//   the physics attributes shared by all cameras on first use; clean releases them.
// - Ground-height queries go through the shared physics attributes.

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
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
    vector3d operator-(const vector3d& other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }

    T X, Y, Z;
};
}
namespace video { class IVideoDriver; }
namespace scene { class ISceneNode; }
}

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}
typedef glitch::core::vector3d<float> vector3df;

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

inline void* operator new(unsigned int size, const char* file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

class b2Body;
class b2Joint;

class b2World {
public:
    void DestroyBody(b2Body* body);
    void DestroyJoint(b2Joint* joint);
};

struct MaterialInfo {
    unsigned short type;
};

class PhysicAttributes {
public:
    PhysicAttributes(int type, b2Body* body, bool dynamic);
    void SetIsOnGround(int, bool);
    void SetPhysicInfo(const PhysicAttributes&, int, int);
    ~PhysicAttributes();
    float GetHeight(const vector3df& pos, float range, int flags, bool dynamic);

    unsigned char unknown0[48];
    MaterialInfo* lastMaterial;     // +0x30
    unsigned char unknown34[36];

    static int MATERIAL_TYPE_WATER;
    static b2World* s_world;
};

class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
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
    // Observed prefix only; original member names and complete layout are unproved.
    unsigned int unobserved4[3];
    glitch::scene::ISceneNode* sceneNode16;
    unsigned int unobserved20;
    PhysicAttributes* physicsContext24;
};

class Camera {
public:
    Camera();
    ~Camera();

    virtual bool isOnWater() const;
    virtual void init(LevelObject* owner, int) = 0;
    virtual void update(float elapsed) = 0;
    virtual void enter() {}
    virtual void exit() {}
    virtual vector3df getFacing() const { return getPosition() - getLookAt(); }
    virtual void updateAngles(int, int) {}
    virtual void updatePosition(float, const vector3df&, float, vector3df&, vector3df&, float, float) {}
    virtual void debug(glitch::video::IVideoDriver* driver) = 0;
    virtual void zoom(float) {}
    virtual void goToSide(bool) {}

    void setPosition(const vector3df& value);
    void setLookAt(const vector3df& value);
    const vector3df& getPosition() const;
    const vector3df& getLookAt() const;
    float getHeight(vector3df pos) const;
    static void clean();

protected:
    LevelObject* target;    // +0x04
    vector3df position;     // +0x08
    vector3df lookAt;       // +0x14
    bool unknown20;         // +0x20
    bool unknown21;         // +0x21
    b2Body* body;           // +0x24
    b2Joint* joint;         // +0x28

    static PhysicAttributes* s_physicAttr;
};

void Camera::setPosition(const vector3df& value)
{
    position = value;
}

void Camera::setLookAt(const vector3df& value)
{
    lookAt = value;
}

const vector3df& Camera::getPosition() const
{
    return position;
}

const vector3df& Camera::getLookAt() const
{
    return lookAt;
}

bool Camera::isOnWater() const
{
    s_physicAttr->GetHeight(position, 10.0f, 0, false);
    return s_physicAttr->lastMaterial->type == PhysicAttributes::MATERIAL_TYPE_WATER;
}

float Camera::getHeight(vector3df pos) const
{
    return s_physicAttr->GetHeight(pos, 10.0f, 0, false);
}

// A pure virtual method may have a qualified-call body; its vtable slot remains pure.
void Camera::init(LevelObject* owner, int)
{
    target = owner;
    if (s_physicAttr) {
        s_physicAttr->SetIsOnGround(0, false);
        if (target) {
            s_physicAttr->SetPhysicInfo(*owner->physicsContext24, 0, 0);
            s_physicAttr->GetHeight(owner->GetPosition(), 10.0f, 0, false);
        }
    }
}

Camera::~Camera()
{
    if (joint)
        PhysicAttributes::s_world->DestroyJoint(joint);
    if (body)
        PhysicAttributes::s_world->DestroyBody(body);
}

Camera::Camera()
{
    position.X = 0.0f;
    position.Y = 0.0f;
    position.Z = 0.0f;
    lookAt.X = 0.0f;
    lookAt.Y = 0.0f;
    lookAt.Z = 0.0f;
    unknown21 = false;
    body = 0;
    joint = 0;
    if (!s_physicAttr)
        s_physicAttr = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Camera\\Camera.cpp", 22)
            PhysicAttributes(1, 0, false);
}

void Camera::clean()
{
    delete s_physicAttr;
    s_physicAttr = 0;
}

// Ground queries shared by all cameras.
PhysicAttributes* Camera::s_physicAttr;
