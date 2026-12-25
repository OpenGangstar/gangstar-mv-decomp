// FollowCamera.cpp translation unit (retail sources/Game/Camera/FollowCamera.cpp).
// Merged from the per-function research units; algorithm reference: MIT-licensed WCH
// FollowCamera.cpp at 69988911f45f44aa0abe5305ed57be7161e1d984, see
// src/game/world/WCH-LICENSE.txt. Miami fields, virtual slots and hidden-result ABI were
// observed independently. Partial declarations only; no complete object size is claimed.
// FollowCamera::debug folded in from misc-2 (DebugStubs.cpp), the constructors and
// destructors from misc-2 (FollowCameraConstructor.cpp, CameraDerivedDestructors.cpp).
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
} }

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}
typedef glitch::core::vector3d<float> CameraVector;

// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpt of Irrlicht 1.4.2 quaternion.h: partial Euler-conversion interface only.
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
// Altered partial quaternion interface: Miami namespace and consumed methods only.
namespace glitch { namespace core {
class quaternion {
public:
    float X, Y, Z, W;
    quaternion() : X(0), Y(0), Z(0), W(1) {}
    quaternion& fromAngleAxis(float, const vector3d<float>&);
    quaternion& normalize();
    vector3d<float> operator*(const vector3d<float>&) const;
};
} }
namespace glitch { namespace scene { class ISceneNode; } namespace video { class IVideoDriver; } }
extern "C" float acosf(float);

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
    unsigned int unobserved4[3];
    glitch::scene::ISceneNode* sceneNode; // 16; getter bodies independently dereference it.
};


class Character : public LevelObject {
public:
    // Actual Character continuation at slot208; unconsumed prototypes provisional.
    virtual void Load(const void*, void*);
    virtual void aiSetIntention(int);
    virtual void finishedStopDriving();
    virtual bool hasMeleeToken() const;
    virtual void accelerate(float);
    virtual void brake(float);
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool, bool);
    virtual void setWeapon(int);
    virtual void updatePhysic(int);
    virtual void updateSceneNode(int);
    virtual void render();
    virtual void setVehicle(void*);
    virtual void* getVehicle() const;
    virtual bool isCovered() const;
    virtual void pollForCover();
    virtual void takeCover();
    virtual void leaveCover();
    virtual void setLockTarget(Character*);
    virtual Character* getLockTarget() const;
    virtual void setCameraOffset(const CameraVector&);
    virtual const CameraVector& getCameraOffset() const;

    unsigned char unobserved20[0x3d6 - 20];
    bool coverFacingLeft;         // +0x3d6
    unsigned char unobserved3d7[0x3f4 - 0x3d7];
    CameraVector coverNormal;     // +0x3f4
};
// Actual Miami constructor/table evidence and pinned WCH PlayerTest primary base.
// Partial interfaces establish only the Character subobject offset, not full sizes.
class IMapTrackable {
public:
    virtual int getMarkerType() = 0;
};
class Player : public IMapTrackable, public Character {
public:
    virtual int getMarkerType();
    virtual ~Player();
    virtual void Load(const void*, void*);
    virtual void enable();
    virtual bool isInSnipingHUD();
    virtual void leaveCombat();
    virtual void Update(int);
    virtual void Stop();
    virtual void setVehicle(void*);
    virtual void move(float, float);
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual void show(bool);
};
namespace glitch { namespace scene {
class ISceneNode { public: CameraVector getAbsolutePosition() const; };
} }
class PhysicAttributes;
class CameraManager { public: static CameraManager* getInstance(); };

// The Camera destructors are not virtual: retail has no deleting destructor and the
// vtables hold none.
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
    float getHeight(CameraVector position) const;
    static PhysicAttributes* s_physicAttr;
protected:
    Character* target;            // 4, stored by native Camera::init.
    CameraVector position;        // 8
    CameraVector lookAt;          // 20
    bool entered;                 // 32, set by enter and cleared by init.
    unsigned char unobserved33[3];
    unsigned int unobserved36, unobserved40;
};

class FollowCamera : public Camera {
public:
    FollowCamera(Character* target);
    ~FollowCamera();
    // update is declared first: the key function, so this unit emits the vtable.
    virtual void update(float);
    virtual void init(LevelObject*, int);
    virtual void enter();
    virtual CameraVector getFacing() const;
    virtual void updateAngles(int, int);
    virtual void updatePosition(float, const CameraVector&, float, CameraVector&, CameraVector&, float, float);
    virtual void debug(glitch::video::IVideoDriver*);
    void goBehind(LevelObject* object);
    void _init(LevelObject*, int);
private:
    bool state44;                 // 44, cleared by init.
    unsigned char unobserved45[3];
    float previousHeight;         // 48
    float yawRate, pitchRate;     // 52,56, confirmed by constructors and the native methods.
};

void FollowCamera::enter()
{
    // Follow target flag byte at +0x3d7 of the target object.
    if (target)
        reinterpret_cast<unsigned char*>(target)[0x3d7] = true;
    entered = true;
}

void FollowCamera::debug(glitch::video::IVideoDriver*) {}

void FollowCamera::updatePosition(float elapsed, const CameraVector& pivot,
    float distance, CameraVector& yawAxis, CameraVector& pitchAxis,
    float maximumPitch, float minimumPitch)
{
    const float degreesPerRadian = 57.2957763671875f;
    CameraVector direction = position - pivot;
    direction.normalize();
    const float previousPitch = acosf(direction.dotProduct(yawAxis));
    const float pitchStep = elapsed * pitchRate;
    const float pitch = pitchStep * degreesPerRadian + previousPitch * degreesPerRadian;
    if ((pitch >= minimumPitch || pitchStep > 0.0f) &&
        (pitch <= maximumPitch || pitchStep < 0.0f)) {
        glitch::core::quaternion rotation;
        rotation.fromAngleAxis(pitchStep, pitchAxis);
        rotation.normalize();
        pitchRate = 0.0f;
        position = (rotation * direction) * distance + pivot;
    }
    // Observed nonzero owner byte suppresses yaw. Its original Character field
    // name/state meaning is unproved; no complete owner layout is asserted.
    if (*reinterpret_cast<const unsigned char*>(
            reinterpret_cast<const unsigned char*>(target) + 1654))
        yawRate = 0.0f;
    glitch::core::quaternion rotation;
    rotation.fromAngleAxis(elapsed * yawRate, yawAxis);
    rotation.normalize();
    yawRate = 0.0f;
    direction = position - pivot;
    direction.normalize();
    position = (rotation * direction) * distance + pivot;
}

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

void FollowCamera::goBehind(LevelObject* object)
{
    if (!object)
        return;

    setLookAt(target->GetPosition());
    lookAt.Z = target->GetPosition().Z + 180.0f;

    CameraVector direction = object->GetPosition() - target->GetPosition();
    direction.normalize();
    setPosition(target->GetPosition() - direction * 450.0f);
    position.Z = target->GetPosition().Z + 250.0f;
}

static inline CameraVector cameraOffsetFromFacing(const CameraVector& facing)
{
    const CameraVector up(0.0f, 0.0f, 1.0f);
    return CameraVector(-facing.Y * up.Z + facing.Z * up.Y,
                        -facing.Z * up.X + facing.X * up.Z,
                        -facing.X * up.Y + facing.Y * up.X);
}

// Places the camera 450 units back from the target and 250 units above it. The mode picks the
// direction: along or against the target's front (0, 1), against or along its right side (2, 3),
// against the cover normal (4), or that turned towards the open side of the cover (5).
void FollowCamera::_init(LevelObject* object, int mode)
{
    Camera::init(object, 0);
    if (!target)
        return;
    setLookAt(target->GetPosition());
    previousHeight = Camera::getHeight(target->GetPosition());
    lookAt.Z = lookAt.Z + 180.0f;

    CameraVector direction;
    switch (mode) {
    case 0:
        direction = target->GetFront();
        break;
    case 1:
        direction = -target->GetFront();
        break;
    case 2:
        direction = -target->GetRight();
        break;
    case 3:
        direction = target->GetRight();
        break;
    case 4:
        direction = -target->coverNormal;
        break;
    case 5: {
        const CameraVector& normal = target->coverNormal;
        const CameraVector side(normal.Y, -normal.X, 0.0f);
        const float sign = target->coverFacingLeft ? -1.0f : 1.0f;
        const CameraVector offset = side * sign;
        direction = -normal + offset;
        direction.normalize();
        break;
    }
    }
    setPosition(target->GetPosition() - direction * 450.0f);
    position.Z = target->GetPosition().Z + 250.0f;
    target->setCameraOffset(cameraOffsetFromFacing(getFacing()));
    previousHeight = target->getHeight();
}

void FollowCamera::init(LevelObject* owner, int mode)
{
    _init(owner, mode);
    state44 = false;
    entered = false;
}

// FollowCamera::update, retired into this unit from the follow-camera-update
// profile (FollowCameraUpdate.cpp).
template<class T> static inline const T& observed(const void* p, unsigned offset)
{
    return *reinterpret_cast<const T*>(reinterpret_cast<const unsigned char*>(p) + offset);
}
void FollowCamera::update(float)
{
    if (!entered) {
        if (!target->sceneNode || !(observed<unsigned>(target->sceneNode, 284) & 1u)) {
            if (observed<float>(CameraManager::getInstance(), 76) >= 0.25f) {
                // The observed nonvirtual Character secondary base is at+4.
                // A language downcast preserves null without raw pointer arithmetic.
                static_cast<Player*>(target)->show(false);
            }
        }
    }
    if (!target)
        return;
    const void* roadInfo = observed<const void*>(s_physicAttr, 48);
    if (observed<unsigned short>(roadInfo, 2) == 24573) {
        _init(target, 0);
        state44 = true;
    }
    const float heightDelta = position.Z - previousHeight;
    const CameraVector offset = position - target->GetPosition();
    const int distanceSquared = static_cast<int>(offset.X*offset.X + offset.Y*offset.Y + offset.Z*offset.Z);
    if (distanceSquared > 202500) {
        if (state44) {
            target->setCameraOffset(cameraOffsetFromFacing(getFacing()));
            state44 = false;
        }
    } else {
        state44 = true;
    }
    if (observed<unsigned char>(target, 1654)) {
        if (observed<Character*>(target, 1612)) {
            target->setCameraOffset((target->GetPosition()
                - observed<Character*>(target, 1612)->GetPosition()).normalize());
        }
    }
    const CameraVector cameraOffset = target->getCameraOffset();
    previousHeight = target->getHeight();
    CameraVector targetPosition = target->GetPosition();
    if (observed<unsigned char>(target, 1110)) {
        const glitch::scene::ISceneNode* scene = observed<const glitch::scene::ISceneNode*>(target, 744);
        const CameraVector absolutePosition = scene->getAbsolutePosition();
        const float adjustment = absolutePosition.Z - targetPosition.Z - 91.487701416015625f;
        targetPosition.Z += adjustment;
        previousHeight += adjustment;
    }
    setPosition(cameraOffset * 450.0f + targetPosition);
    position.Z = heightDelta + previousHeight;
    setLookAt(targetPosition);
    lookAt.Z = previousHeight + 180.0f;
}

FollowCamera::~FollowCamera()
{
}

FollowCamera::FollowCamera(Character* target)
    : yawRate(0), pitchRate(0)
{
    init(target, 0);
}
