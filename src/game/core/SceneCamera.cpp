// SceneCamera.cpp: one source for the retail translation unit SceneCamera.cpp
// (STT_FILE #14671), verified in miami_tu_v1. It merges the bodies of the former
// per-function units (SceneCameraLoad.cpp, SceneCameraUpdate.cpp,
// SceneCameraInit.cpp and isOnWater from CoreTrivialFamily.cpp) and pool work (the
// constructors, destructors, debug hook and their thunks, from
// SceneCameraLifecycle.cpp) on one class view. Functions appear in retail address
// order. SceneCamera derives from Camera (+0x00) and Transformation (+0x2c); the
// destructor and debug hook also override LevelObject virtuals, so GCC emits
// non-virtual thunks (this - 0x2c) for them. isOnWater is the key function, so the
// SceneCamera vtable is emitted here, as in retail. The virtual lists of Camera and
// LevelObject follow the retail _ZTV11SceneCamera, entry by entry.
//
// Research reconstruction from pinned gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984 SceneCamera; MIT notice retained in
// src/game/world/WCH-LICENSE.txt. Miami differences are reconstructed from Miami
// retail assembly: the camera follows its target with fixed position and look-at
// offsets (+0x84, +0x90), which init derives from the camera's own transform rotated
// by the target scene node's orientation; a character inside a vehicle is tracked
// through its vehicle.
//
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpt of Irrlicht 1.4.2 vector3d.h: partial three-component value interface only.
// This software is provided 'as-is', without any express or implied
// warranty. In no event will the authors be held liable for any damages
// arising from the use of this software.
// Permission is granted to anyone to use this software for any purpose,
// including commercial applications, and to alter it and redistribute it
// freely, subject to the following restrictions:
// 1. The origin of this software must not be misrepresented; you must not
// claim that you wrote the original software. If you use this software
// in a product, an acknowledgement in the product documentation would be
// appreciated but is not required.
// 2. Altered source versions must be clearly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.

// Altered partial vector interface: Miami namespace; only consumed operations retained.
namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other) { X=other.X; Y=other.Y; Z=other.Z; return *this; }
    vector3d operator+(const vector3d& other) const { return vector3d(X+other.X, Y+other.Y, Z+other.Z); }
};

// Altered quaternion storage excerpt; full Irrlicht notice above applies.
class quaternion {
public:
    vector3d<float> operator*(const vector3d<float>& v) const;
    float X, Y, Z, W;
};
} }

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

// Shared header statics of gameloft::ai: the vehicle state transition tables.
namespace gameloft {
namespace ai {

struct TransitionTable {
    TransitionTable(const int* transitions, int count) : transitions(transitions), count(count) {}

    const int* transitions;
    int count;
};

static const int civ_vehicle_trans[] = {
    0, 2, 3, 1, 0, 1, 1, 2, 3,
};

static const int cop_vehicle_trans[] = {
    1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
    5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1,
};

static const int scripted_vehicle_trans[] = {
    1, 0, 1, 1, 2, 1, 5, 0, 5, 5, 6, 3, 3, 7, 5, 3, 5, 7,
};

static const TransitionTable civ_vehicle(civ_vehicle_trans, 9);
static const TransitionTable cop_vehicle(cop_vehicle_trans, 33);
static const TransitionTable scripted_vehicle(scripted_vehicle_trans, 18);

}
}

namespace glitch {
namespace scene { class ISceneNode; }
namespace video { class IVideoDriver; }
namespace collada { class CColladaFactory; }
}
typedef glitch::core::vector3d<float> CameraVector;

namespace Structs {
struct SVector3 { int X, Y, Z; };
struct GameObjectHeader { int type; char* name; };
struct GameObjectBasic : GameObjectHeader {
    int flags, list, unknown16, highlight;
    char* sceneName;
    char* nodeName;
    int poolSize;
    SVector3 position, rotation;
    int unknown60;
};
struct SceneCamera : GameObjectBasic {
    bool unknown64;
    float unknown68, unknown72, unknown76;
    SVector3 unknown80;
};
}

// Partial scene-node interface: getAbsoluteRotation is slot +0x98.
class SceneNode {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17(); virtual void v18(); virtual void v19();
    virtual void v20(); virtual void v21(); virtual void v22(); virtual void v23();
    virtual void v24(); virtual void v25(); virtual void v26(); virtual void v27();
    virtual void v28(); virtual void v29(); virtual void v30(); virtual void v31();
    virtual void v32(); virtual void v33(); virtual void v34(); virtual void v35();
    virtual void v36(); virtual void v37();
    virtual const glitch::core::quaternion& getAbsoluteRotation();  // +0x98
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
    virtual int getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual CameraVector GetPosition() const;  // +0x5c
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual CameraVector GetRight() const;
    virtual CameraVector GetFront() const;
    virtual void SetPosition(const CameraVector&);
    virtual void SetRotation(const CameraVector&);
    virtual void SetRotation(const glitch::core::quaternion&);
    virtual void moveTo(LevelObject*);
    virtual const void* getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual float getSpeed() const;
    virtual CameraVector getLinearVelocity() const;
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
    void Load(const Structs::GameObjectBasic&, glitch::collada::CColladaFactory*);

    // Constructor-confirmed fields through 40; natural alignment ends this prefix at 44.
    unsigned short unknown4;
    unsigned int unknown8, unknown12;
    SceneNode* sceneNode;  // +0x10
    unsigned int unknown20, unknown24, unknown28, unknown32;
    unsigned char unknown36, unknown37, unknown38;
    unsigned short unknown40;
};

class Transformation : public LevelObject {
public:
    Transformation();
    virtual ~Transformation();
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual CameraVector GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual CameraVector GetRight() const;
    virtual CameraVector GetFront() const;
    virtual void SetPosition(const CameraVector&);
    virtual void SetRotation(const CameraVector&);
    virtual void SetRotation(const glitch::core::quaternion&);

protected:
    CameraVector localPosition;               // +44
    glitch::core::quaternion localRotation;   // +56
    unsigned short materialID, triangleID;    // +72, +74
};

// Character's getVehicle is slot +0x10c, past the LevelObject list (the virtual
// destructor takes two slots).
class Character : public LevelObject {
public:
    virtual void c54(); virtual void c55(); virtual void c56(); virtual void c57();
    virtual void c58(); virtual void c59(); virtual void c60(); virtual void c61();
    virtual void c62(); virtual void c63(); virtual void c64(); virtual void c65();
    virtual void c66(); virtual void c67(); virtual void c68();
    virtual LevelObject* getVehicle();  // +0x10c

    bool isInAVehicle() const;
};

class GameObjectManager {
public:
    static bool isCharacter(const LevelObject* object);
};

class Camera {
public:
    Camera();
    ~Camera();
    virtual bool isOnWater() const;
    virtual void init(LevelObject*, int);
    virtual void update(float);
    virtual void enter();
    virtual void exit();
    virtual CameraVector getFacing() const;
    virtual void updateAngles(int, int);
    virtual void updatePosition(float, const CameraVector&, float, CameraVector&, CameraVector&, float, float);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual void zoom(float);
    virtual void goToSide(bool);
    void setPosition(const CameraVector& position);
    void setLookAt(const CameraVector& lookAt);

protected:
    LevelObject* target;     // +4
    CameraVector position;   // +8
    CameraVector lookAt;     // +20
    unsigned char state32, state33;
    unsigned int unknown36, unknown40;
};

class SceneCamera : public Camera, public Transformation {
public:
    SceneCamera();
    virtual bool isOnWater() const;
    virtual void init(LevelObject* object, int mode);
    virtual void update(float dt);
    virtual void debug(glitch::video::IVideoDriver* driver);
    virtual ~SceneCamera();
    void Load(const Structs::SceneCamera& data);

private:
    CameraVector lookAtLocal;      // +0x78, loaded look-at
    CameraVector positionOffset;   // +0x84
    CameraVector lookAtOffset;     // +0x90
};

bool SceneCamera::isOnWater() const
{
    return false;
}

void SceneCamera::debug(glitch::video::IVideoDriver*)
{
}

void SceneCamera::update(float)
{
    if (target) {
        setPosition(target->GetPosition() + positionOffset);
        setLookAt(target->GetPosition() + lookAtOffset);
    }
}

void SceneCamera::Load(const Structs::SceneCamera& data)
{
    LevelObject::Load(data, 0);
    Camera::position = GetPosition();
    const float x = static_cast<float>(data.unknown80.X);
    const float y = static_cast<float>(data.unknown80.Y);
    Camera::lookAt = lookAtLocal = CameraVector(x, y, static_cast<float>(data.unknown80.Z));
}

void SceneCamera::init(LevelObject* object, int)
{
    if (object && GameObjectManager::isCharacter(object)
        && static_cast<Character*>(object)->isInAVehicle())
        object = static_cast<Character*>(object)->getVehicle();
    Camera::init(object, 0);
    if (target) {
        positionOffset = target->sceneNode->getAbsoluteRotation() * GetPosition();
        lookAtOffset = target->sceneNode->getAbsoluteRotation() * lookAtLocal;
        update(0);
    }
}

SceneCamera::~SceneCamera()
{
}

SceneCamera::SceneCamera()
{
    init(0, 0);
}
