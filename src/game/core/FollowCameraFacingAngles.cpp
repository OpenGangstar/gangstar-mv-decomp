// Research reconstruction of FollowCamera::getFacing and updateAngles; WCH game-body reference under
// src/game/world/WCH-LICENSE.txt. Miami layout, hidden return and signed cross-product operations verified separately.
// Standalone partial interfaces: do not combine with other recovered class views.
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
    // Modified-fork/native-expression reconstruction retained from pinned WCH.
    vector3d crossProduct(const vector3d& other) const
    {
        return vector3d(-other.Y * Z + other.Z * Y,
                        -other.Z * X + Z * other.X,
                        Y * -other.X + other.Y * X);
    }
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
};
} }
namespace glitch { namespace core { class quaternion; } namespace scene { class ISceneNode; } namespace video { class IVideoDriver; } }
typedef glitch::core::vector3d<float> CameraVector;

// Primary virtual prefix through GetFront, proven from the complete Vehicle table.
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
    virtual CameraVector getTargetingOffset() const;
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
    unsigned int unobserved4[3];
    glitch::scene::ISceneNode* sceneNode; // 16; getter bodies independently dereference it.
};

// Each signed camera parameter is an independently observed scalar address.
// These accessors avoid asserting a complete Vehicle layout or aggregate subobject.
static inline int cameraParameter(const LevelObject* object, unsigned int offset)
{
    return *reinterpret_cast<const int*>(reinterpret_cast<const unsigned char*>(object) + offset);
}

class Camera {
public:
    virtual bool isOnWater() const;
    virtual void init(LevelObject*, int) = 0;
    virtual void update(float) = 0;
    virtual void enter();
    virtual void exit();
    virtual CameraVector getFacing() const;
    virtual void updateAngles(int, int);
    virtual void updatePosition(float, const CameraVector&, float, CameraVector&, CameraVector&, float, float);
    virtual void debug(glitch::video::IVideoDriver*) = 0;
    virtual void zoom(float);
    virtual void goToSide(bool);
    void setPosition(const CameraVector&);
    void setLookAt(const CameraVector&);
protected:
    LevelObject* target;          // 4, stored by native Camera::init.
    CameraVector position;        // 8
    CameraVector lookAt;          // 20
    unsigned char unobserved32[4];
    unsigned int unobserved36, unobserved40;
};
class FollowCamera : public Camera {
public:
    // Actual undefined update precedes the selected definition only to isolate ownership
    // of vtable/RTTI in this research TU; original translation-unit order is not claimed.
    virtual void update(float);
    virtual void init(LevelObject*, int);
    virtual CameraVector getFacing() const;
    virtual void updateAngles(int, int);
private:
    unsigned int unobserved44, unobserved48;
    float yawRate, pitchRate;     // 52,56, confirmed by constructors and both native methods.

};

CameraVector FollowCamera::getFacing() const
{
    CameraVector facing;
    if (target) {
        facing = target->GetPosition() - position;
        const CameraVector up(0.0f, 0.0f, 1.0f);
        facing = up.crossProduct(facing);
        facing = facing.normalize();
    }
    return facing;
}

class Application { public: static Application* GetInstance(); };

// Observed current render-target stack access. The enclosing engine/device types
// are intentionally opaque; no complete Application or driver layout is claimed.
static inline const unsigned char* currentRenderTarget(const Application* app)
{
    const unsigned char* engine = *reinterpret_cast<const unsigned char* const*>(
        reinterpret_cast<const unsigned char*>(app) + 0x179bc);
    const unsigned char* driver = *reinterpret_cast<const unsigned char* const*>(engine + 16);
    const unsigned char* const* end = *reinterpret_cast<const unsigned char* const* const*>(driver + 204);
    return end[-1];
}
static inline int renderTargetWidth(const unsigned char* target)
{
    return *reinterpret_cast<const int*>(target + 12);
}
static inline int renderTargetHeight(const unsigned char* target)
{
    return *reinterpret_cast<const int*>(target + 16);
}

void FollowCamera::updateAngles(int firstInput, int secondInput)
{
    const unsigned char* renderTarget = currentRenderTarget(Application::GetInstance());
    const float secondRate = (static_cast<float>(secondInput)
        / static_cast<float>(renderTargetWidth(renderTarget))) * 100.0f;
    yawRate = (static_cast<float>(firstInput)
        / static_cast<float>(renderTargetHeight(renderTarget))) * 100.0f * 1000.0f / 1000.0f;
    pitchRate = secondRate * -600.0f / 1000.0f;
}
