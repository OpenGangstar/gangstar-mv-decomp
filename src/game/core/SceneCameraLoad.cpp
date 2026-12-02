// Research reconstruction from pinned WCH SceneCamera::Load; MIT notice
// retained in src/game/world/WCH-LICENSE.txt. Miami MI/record offsets verified separately.
// Standalone partial interfaces; no complete object size or original TU claim.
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
    vector3d operator*(T scalar) const { return vector3d(X*scalar, Y*scalar, Z*scalar); }
    vector3d operator+(const vector3d& other) const { return vector3d(X+other.X, Y+other.Y, Z+other.Z); }
    vector3d operator-(const vector3d& other) const { return vector3d(X-other.X, Y-other.Y, Z-other.Z); }
    vector3d& normalize();
    void rotateXYBy(double, const vector3d&);
    T dotProduct(const vector3d& other) const { return X*other.X + Y*other.Y + Z*other.Z; }
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
};
} }
namespace glitch { namespace core { class quaternion; } namespace scene { class ISceneNode; } namespace video { class IVideoDriver; } }
typedef glitch::core::vector3d<float> CameraVector;

namespace Structs { struct GameObjectBasic; struct SceneCamera; }
namespace glitch { namespace collada { class CColladaFactory; } }
// Primary virtual prefix through playSFX, proven from the complete Vehicle table.
// Uncalled return declarations remain provisional; consumed getters return a 12-byte value.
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
    virtual CameraVector GetPosition() const;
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
    // Constructor-confirmed fields through40; natural alignment ends this prefix at44.
    unsigned short unknown4;
    unsigned int unknown8, unknown12;
    glitch::scene::ISceneNode* sceneNode;
    unsigned int unknown20, unknown24, unknown28, unknown32;
    unsigned char unknown36, unknown37, unknown38;
    unsigned short unknown40;
};


namespace glitch { namespace core {
// Altered quaternion storage excerpt; full Irrlicht notice above applies.
class quaternion { public: float X,Y,Z,W; };
} }
class Transformation : public LevelObject {
public:
    virtual CameraVector GetPosition() const;
protected:
    CameraVector localPosition; //44
    glitch::core::quaternion localRotation; //56
    unsigned short materialID, triangleID; //72,74
};
class Camera {
public:
    virtual bool isOnWater() const;
    virtual void init(LevelObject*,int) = 0;
    virtual void update(float) = 0;
    virtual void enter();
    virtual void exit();
    virtual CameraVector getFacing() const;
    virtual void updateAngles(int,int);
    virtual void updatePosition(float,const CameraVector&,float,CameraVector&,CameraVector&,float,float);
    virtual void debug(glitch::video::IVideoDriver*) = 0;
    virtual void zoom(float);
    virtual void goToSide(bool);
protected:
    LevelObject* target;
    CameraVector position;
    CameraVector lookAt;
    unsigned char state32,state33;
    unsigned int unknown36,unknown40;
};
namespace Structs {
struct SVector3 { int X,Y,Z; };
struct GameObjectHeader { int type; char* name; };
struct GameObjectBasic : GameObjectHeader {
    int flags,list,unknown16,highlight;
    char* sceneName;
    char* nodeName;
    int poolSize;
    SVector3 position,rotation;
    int unknown60;
};
struct SceneCamera : GameObjectBasic {
    bool unknown64;
    float unknown68,unknown72,unknown76;
    SVector3 unknown80;
};
}
// Actual Camera primary0 and Transformation/LevelObject secondary44 relationship.
// Only selected consumed fields are retained; complete SceneCamera size is not claimed.
class SceneCamera : public Camera, public Transformation {
public:
    virtual void init(LevelObject*,int);
    virtual void update(float);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual ~SceneCamera();
    void Load(const Structs::SceneCamera&);
private:
    CameraVector loadedLookAt; //120; additional constructor-confirmed vectors follow.
};
void SceneCamera::Load(const Structs::SceneCamera& data)
{
    LevelObject::Load(data,0);
    Camera::position = GetPosition();
    const float x = static_cast<float>(data.unknown80.X);
    const float y = static_cast<float>(data.unknown80.Y);
    Camera::lookAt = loadedLookAt = CameraVector(x,y,static_cast<float>(data.unknown80.Z));
}
