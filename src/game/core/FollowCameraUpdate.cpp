// Research reconstruction of FollowCamera::update; WCH game-body reference under
// src/game/world/WCH-LICENSE.txt. Miami field, primary-table and global identities independently observed.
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
    static PhysicAttributes* s_physicAttr;
protected:
    Character* target;
    CameraVector position;
    CameraVector lookAt;
    bool state32;
    unsigned char unobserved33[11];
};
class FollowCamera : public Camera {
public:
    // Real undefined init owns this isolated view's vtable/RTTI; TU order unknown.
    virtual void init(LevelObject*, int);
    virtual void update(float);
    void _init(LevelObject*, int);
private:
    bool state44;
    unsigned char unobserved45[3];
    float previousHeight;
    float yawRate, pitchRate;
};
template<class T> static inline const T& observed(const void* p, unsigned offset)
{
    return *reinterpret_cast<const T*>(reinterpret_cast<const unsigned char*>(p) + offset);
}
static inline CameraVector cameraOffsetFromFacing(const CameraVector& facing)
{
    const CameraVector up(0.0f, 0.0f, 1.0f);
    return CameraVector(-facing.Y * up.Z + facing.Z * up.Y,
                        -facing.Z * up.X + facing.X * up.Z,
                        -facing.X * up.Y + facing.Y * up.X);
}
void FollowCamera::update(float)
{
    if (!state32) {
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
