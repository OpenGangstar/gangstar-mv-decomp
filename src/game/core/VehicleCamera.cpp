// VehicleCamera.cpp: one source for the retail translation unit VehicleCamera.cpp
// (STT_FILE #14706), verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the
// former per-function units VehicleCamera{Enter,GetFacing,GoToSide,Init,UpdateAngles,
// UpdatePosition}.cpp and unintegrated exact work from the Claude pool worker misc-2
// (VehicleCamera::debug, D1/D2 and C1/C2), on one class view. Functions appear in
// retail address order.
//
// Research reconstruction; WCH game-body reference
// (gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/VehicleCamera.cpp) under src/game/world/WCH-LICENSE.txt.
//
// Camera's 11-slot vtable has no destructor (Camera's destructor is not virtual, so
// there is no D0). VehicleCamera declares its overrides in slot order; init, the first,
// is the key function, so _ZTV13VehicleCamera is emitted here (an uncredited extra).
//
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpts of Irrlicht 1.4.2 vector3d.h and quaternion.h: partial interfaces only.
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
    // Modified-fork/native-expression reconstruction retained from pinned WCH.
    vector3d crossProduct(const vector3d& other) const
    {
        return vector3d(-other.Y * Z + other.Z * Y,
                        -other.Z * X + Z * other.X,
                        Y * -other.X + other.Y * X);
    }
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
};

// Altered partial quaternion interface: Miami namespace and consumed methods only.
class quaternion {
public:
    float X, Y, Z, W;
    quaternion() : X(0), Y(0), Z(0), W(1) {}
    quaternion& fromAngleAxis(float, const vector3d<float>&);
    quaternion& normalize();
    vector3d<float> operator*(const vector3d<float>&) const;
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
namespace glitch { namespace scene { class ISceneNode; } namespace video { class IVideoDriver; } }
typedef glitch::core::vector3d<float> CameraVector;

extern "C" float acosf(float);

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

class Vehicle : public LevelObject {
public:
    void onCameraEnter();
    int getVelDirec();
};

// Each signed camera parameter is an independently observed scalar address.
// These accessors avoid asserting a complete Vehicle layout or aggregate subobject.
static inline int cameraParameter(const LevelObject* object, unsigned int offset)
{
    return *reinterpret_cast<const int*>(reinterpret_cast<const unsigned char*>(object) + offset);
}

class Camera {
public:
    Camera();
    ~Camera();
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
    VehicleCamera(LevelObject* target);
    ~VehicleCamera();
    virtual void init(LevelObject*, int);
    virtual void update(float);
    virtual void enter();
    virtual CameraVector getFacing() const;
    virtual void updateAngles(int, int);
    virtual void updatePosition(float, const CameraVector&, float, CameraVector&, CameraVector&, float, float);
    // Defined in the class: retail emits it as a WEAK COMDAT referenced by the vtable.
    virtual void debug(glitch::video::IVideoDriver*) {}
    virtual void goToSide(bool);
private:
    float distance;               // 44
    float previousSpeed;          // 48
    CameraVector lookOffset;      // 52
    CameraVector backOffset;      // 64
    float previousHeight;         // 76
    float yawRate, pitchRate;     // 80,84
    bool entered;                 // 88
};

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

void VehicleCamera::enter()
{
    if (!entered) {
        static_cast<Vehicle*>(target)->onCameraEnter();
        entered = true;
    }
}

void VehicleCamera::updatePosition(float elapsed, const CameraVector& pivot,
    float distance, CameraVector& yawAxis, CameraVector& pitchAxis,
    float maximumPitch, float minimumPitch)
{
    const float degreesPerRadian = 57.2957763671875f;
    CameraVector direction = position - pivot;
    direction.normalize();
    const float previousPitch = acosf(direction.dotProduct(yawAxis));
    const float pitchStep = elapsed * pitchRate;
    const float pitch = pitchStep * degreesPerRadian + previousPitch * degreesPerRadian;
    if (pitch >= minimumPitch && pitch <= maximumPitch) {
        glitch::core::quaternion rotation;
        rotation.fromAngleAxis(pitchStep, pitchAxis);
        rotation.normalize();
        pitchRate = 0.0f;
        position = (rotation * direction) * distance + pivot;
    }
    glitch::core::quaternion rotation;
    rotation.fromAngleAxis(elapsed * yawRate, yawAxis);
    rotation.normalize();
    yawRate = 0.0f;
    direction = position - pivot;
    direction.normalize();
    position = (rotation * direction) * distance + pivot;
}

CameraVector VehicleCamera::getFacing() const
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

void VehicleCamera::updateAngles(int firstInput, int secondInput)
{
    const unsigned char* renderTarget = currentRenderTarget(Application::GetInstance());
    const float secondRate = (static_cast<float>(secondInput)
        / static_cast<float>(renderTargetWidth(renderTarget))) * 100.0f;
    yawRate = (static_cast<float>(firstInput)
        / static_cast<float>(renderTargetHeight(renderTarget))) * 100.0f * 1000.0f / 1000.0f;
    pitchRate = secondRate * -600.0f / 1000.0f;
}

void VehicleCamera::goToSide(bool left)
{
    if (!target)
        return;
    const CameraVector front = target->GetFront();
    lookOffset = front * static_cast<float>(cameraParameter(target, 960));
    lookOffset.Z = static_cast<float>(cameraParameter(target, 956));
    setLookAt(target->GetPosition() + lookOffset);
    backOffset = (left ? target->GetRight() : -target->GetRight())
        * static_cast<float>(cameraParameter(target, 948));
    backOffset.Z = static_cast<float>(-cameraParameter(target, 952));
    setPosition(target->GetPosition() - backOffset);
}

// Inferred helper: retail's block order and registers need the two null checks to
// reach the guard as one joined result. The name is not from retail.
static inline bool hasSceneNode(const LevelObject* object)
{
    return object && object->sceneNode;
}

// Follows the vehicle: the distance changes with the acceleration, the view swings
// behind a reversing or advancing vehicle, and the height keeps its last change.
void VehicleCamera::update(float elapsed)
{
    if (!hasSceneNode(target))
        return;
    const float heightDelta = position.Z - previousHeight;
    position.Z = target->GetPosition().Z;
    const int velocityDirection = static_cast<Vehicle*>(target)->getVelDirec();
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

void VehicleCamera::init(LevelObject* owner, int)
{
    Camera::init(owner, 0);
    entered = false;
    if (target && target->sceneNode) {
        distance = static_cast<float>(cameraParameter(target, 948));
        previousHeight = target->GetPosition().Z;
        const CameraVector front = target->GetFront();
        lookOffset = front * static_cast<float>(cameraParameter(target, 960));
        lookOffset.Z = static_cast<float>(cameraParameter(target, 956));
        setLookAt(target->GetPosition() + lookOffset);
        const CameraVector back = -target->GetFront();
        backOffset = back * static_cast<float>(cameraParameter(target, 948));
        backOffset.Z = static_cast<float>(cameraParameter(target, 952));
        setPosition(target->GetPosition() + backOffset);
    }
    previousSpeed = 0.0f;
}

VehicleCamera::~VehicleCamera()
{
}

// lookOffset and backOffset are zeroed by their default constructors.
VehicleCamera::VehicleCamera(LevelObject* target)
{
    yawRate = 0.0f;
    pitchRate = 0.0f;
    entered = false;
    init(target, 0);
}
