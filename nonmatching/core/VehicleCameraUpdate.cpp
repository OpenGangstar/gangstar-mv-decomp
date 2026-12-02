// Nonmatching research: three tested candidates; best preserved original source follows.
// Game-body MIT notice: ../../src/game/world/WCH-LICENSE.txt; Irrlicht notice retained below.
// Research reconstruction of VehicleCamera::update; WCH game-body reference under
// src/game/world/WCH-LICENSE.txt. Miami layout, virtual getters and mixed-precision conditions verified separately.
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
    void rotateXYBy(double, const vector3d&);
    T dotProduct(const vector3d& other) const { return X*other.X + Y*other.Y + Z*other.Z; }
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
};
} }
namespace glitch { namespace core { class quaternion; } namespace scene { class ISceneNode; } namespace video { class IVideoDriver; } }
typedef glitch::core::vector3d<float> CameraVector;

// Primary virtual prefix through getSpeed, proven from the complete Vehicle table.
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
    virtual void SetPosition(const CameraVector&);
    virtual void SetRotation(const CameraVector&);
    virtual void SetRotation(const glitch::core::quaternion&);
    virtual void moveTo(LevelObject*);
    virtual const void* getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual float getSpeed() const;
    unsigned int unobserved4[3];
    glitch::scene::ISceneNode* sceneNode; // 16; getter bodies independently dereference it.
};

// Each signed camera parameter is an independently observed scalar address.
// These accessors avoid asserting a complete Vehicle layout or aggregate subobject.
static inline int cameraParameter(const LevelObject* object, unsigned int offset)
{
    return *reinterpret_cast<const int*>(reinterpret_cast<const unsigned char*>(object) + offset);
}

// Only the native member-call ABI is used; no Vehicle layout/inheritance is asserted.
class Vehicle { public: int getVelDirec(); };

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
class VehicleCamera : public Camera {
public:
    // Actual undefined init owns class metadata in this isolated TU; original TU
    // declaration order is not claimed and no complete hierarchy is recovered.
    virtual void init(LevelObject*, int);
    virtual void update(float);
    virtual CameraVector getFacing() const;
private:
    float distance;               // 44
    float previousSpeed;          // 48
    CameraVector lookOffset;      // 52
    CameraVector backOffset;      // 64
    float previousHeight;         // 76
    float yawRate, pitchRate;     // 80,84
    bool entered;                 // 88
};

void VehicleCamera::update(float elapsed)
{
    if (!target || !target->sceneNode)
        return;
    const float heightDelta = position.Z - previousHeight;
    position.Z = target->GetPosition().Z;
    const int velocityDirection = reinterpret_cast<Vehicle*>(target)->getVelDirec();
    const float speed = target->getSpeed();
    const float acceleration = speed - previousSpeed;
    const CameraVector facing = getFacing();
    const CameraVector right = target->GetRight();
    const float frontDot = facing.dotProduct(right);
    const CameraVector facingAgain = getFacing();
    const CameraVector frontAxis = target->GetFront();
    const float sideDot = facingAgain.dotProduct(frontAxis);
    CameraVector direction = (position - target->GetPosition()).normalize();
    if (frontDot < -0.9 && frontDot > -1.0f)
        distance += static_cast<float>(cameraParameter(target, 948))
            * (acceleration / 1000.0f) * elapsed;
    else if (frontDot > 0.9 && frontDot < 1.0f)
        distance += static_cast<float>(cameraParameter(target, 944))
            * (acceleration / -1000.0f) * elapsed;
    previousSpeed = speed;
    if (distance < static_cast<float>(cameraParameter(target, 944)))
        distance = static_cast<float>(cameraParameter(target, 944));
    if (static_cast<float>(cameraParameter(target, 948)) < distance)
        distance = static_cast<float>(cameraParameter(target, 948));
    if (frontDot < -0.5f && velocityDirection == 3) {
        const float angle = speed * 1.5f * elapsed * (sideDot > 0.0f ? 1.0f : -1.0f);
        direction.rotateXYBy(-angle, CameraVector(0.0f, 0.0f, 0.0f));
    } else if (frontDot > 0.5f && velocityDirection == 1) {
        direction.rotateXYBy(speed * 1.5f * elapsed * (sideDot > 0.0f ? 1.0f : -1.0f),
            CameraVector(0.0f, 0.0f, 0.0f));
    }
    const CameraVector front = target->GetFront();
    lookOffset = front * static_cast<float>(cameraParameter(target, 960));
    lookOffset.Z = static_cast<float>(cameraParameter(target, 956));
    setLookAt(target->GetPosition() + lookOffset);
    previousHeight = target->GetPosition().Z;
    backOffset = direction * distance;
    backOffset.Z = static_cast<float>(cameraParameter(target, 952));
    setPosition(target->GetPosition() + backOffset);
    position.Z = previousHeight + heightDelta;
}
