// FPSCamera.cpp: Miami translation unit (retail file symbol index 14636).
// Reconstructed from the Miami retail assembly. Names and semantic leads follow
// gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/core/FPSCamera.cpp (FPSCamera::exit and incVerticalAngle are
// adapted from it); game MIT notice retained in src/game/world/WCH-LICENSE.txt.
// The class views are partial: only the fields and virtual slots that the
// matched functions use. Every virtual FPSCamera overrides is defined here,
// so this file also emits its vtable. Camera's destructor is not virtual.
//
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpt of Irrlicht 1.4.2 vector3d.h and quaternion.h: partial
// interfaces only.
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

extern "C" float sqrtf(float value);
extern "C" float acosf(float value);
extern "C" double sin(double value);
extern "C" double cos(double value);

void* CustomAlloc(unsigned size);
void CustomFree(void* pointer, int hint);
inline void* operator new(unsigned, void* address) { return address; }

// Altered partial vector and quaternion interfaces: Miami namespace; only
// consumed operations retained.
namespace glitch {
namespace core {
const float DEGTORAD = 3.1415926535897932384626433832795f / 180.0f;
const float RADTODEG = 180.0f / 3.1415926535897932384626433832795f;

template <class T> inline const T& min_(const T& a, const T& b)
{
    return a < b ? a : b;
}

template <class T> inline const T& max_(const T& a, const T& b)
{
    return a < b ? b : a;
}

template <class T> inline const T clamp(const T& value, const T& low, const T& high)
{
    return min_(max_(value, low), high);
}

template <class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator*(T scalar) const { return vector3d(X * scalar, Y * scalar, Z * scalar); }
    vector3d operator+(const vector3d& other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator-(const vector3d& other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d& normalize();
    T dotProduct(const vector3d& other) const { return X * other.X + Y * other.Y + Z * other.Z; }
};

class quaternion {
public:
    quaternion() : X(0), Y(0), Z(0), W(1) {}
    quaternion(float x, float y, float z) { set(x, y, z); }
    quaternion operator*(const quaternion& other) const;
    vector3d<float> operator*(const vector3d<float>& v) const;
    quaternion& fromAngleAxis(float angle, const vector3d<float>& axis);
    quaternion& normalize();
    quaternion& set(float x, float y, float z)
    {
        double angle;
        angle = x * 0.5;
        const double sr = sin(angle);
        const double cr = cos(angle);
        angle = y * 0.5;
        const double sp = sin(angle);
        const double cp = cos(angle);
        angle = z * 0.5;
        const double sy = sin(angle);
        const double cy = cos(angle);
        const double cpcy = cp * cy;
        const double spcy = sp * cy;
        const double cpsy = cp * sy;
        const double spsy = sp * sy;
        X = static_cast<float>(sr * cpcy - cr * spsy);
        Y = static_cast<float>(cr * spcy + sr * cpsy);
        Z = static_cast<float>(cr * cpsy - sr * spcy);
        W = static_cast<float>(cr * cpcy + sr * spsy);
        return normalize();
    }

    float X, Y, Z, W;
};

template <class T> class CMatrix4;
template <class T> class rect;
} // namespace core

namespace io {
class IAttributes;
class SAttributeReadWriteOptions;
} // namespace io

namespace video {
class IVideoDriver;
} // namespace video

namespace scene {
class ISceneNode {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode();
    virtual void onAnimate(unsigned);
    virtual void onUpdateTime(unsigned);
    virtual void render(void*);
    virtual unsigned getRenderVertexCount(void*) const;
    virtual const char* getName() const;
    virtual void setName(const char*);
    virtual void setName(const void*);
    virtual const void* getBoundingBox() const;
    virtual const void* getTransformedBoundingBox() const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;
};
} // namespace scene
} // namespace glitch

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

typedef glitch::core::vector3d<float> CameraVector;

/*
 *
 * Copyright (c) 1994
 * Hewlett-Packard Company
 *
 * Copyright (c) 1996,1997
 * Silicon Graphics Computer Systems, Inc.
 *
 * Copyright (c) 1997
 * Moscow Center for SPARC Technology
 *
 * Copyright (c) 1999
 * Boris Fomitchev
 *
 * This material is provided "as is", with absolutely no warranty expressed
 * or implied. Any use is at your own risk.
 *
 * Permission to use or copy this software for any purpose is hereby granted
 * without fee, provided the above notices are retained on all copies.
 * Permission to modify the code and to distribute modified code is granted,
 * provided the above notices are retained, and a notice that the code was
 * modified is included with the above copyright notice.
 *
 */

// Modified STLport list shapes: one shared, non-template node base,
// _List_base::clear's temporary-node loop and a while-loop size().
template <class T> class GameAllocator {
public:
    template <class U> struct rebind {
        typedef GameAllocator<U> other;
    };
    T* allocate(unsigned count) { return static_cast<T*>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T* value, unsigned) { CustomFree(value, 0); }
};

namespace std {
struct ListNodeBase {
    ListNodeBase* next;
    ListNodeBase* previous;
};

template <class T, class Allocator> class list {
    typedef ListNodeBase NodeBase;
    struct Node : NodeBase {
        T value;
    };
    NodeBase sentinel;
    void empty_initialize()
    {
        sentinel.next = &sentinel;
        sentinel.previous = &sentinel;
    }
    typedef typename Allocator::template rebind<Node>::other NodeAllocator;

public:
    class const_iterator {
        NodeBase* node;

    public:
        explicit const_iterator(NodeBase* n) : node(n) {}
        const T& operator*() const { return static_cast<Node*>(node)->value; }
        const_iterator& operator++()
        {
            node = node->next;
            return *this;
        }
        const_iterator& operator--()
        {
            node = node->previous;
            return *this;
        }
        bool operator!=(const_iterator other) const { return node != other.node; }
    };

    list() { empty_initialize(); }
    list(const list& other)
    {
        empty_initialize();
        for (const_iterator i = other.begin(); i != other.end(); ++i)
            push_back(*i);
    }
    ~list() { clear(); }
    void clear()
    {
        Node* current = static_cast<Node*>(sentinel.next);
        while (current != &sentinel) {
            Node* temporary = current;
            current = static_cast<Node*>(current->next);
            temporary->value.~T();
            NodeAllocator().deallocate(temporary, 1);
        }
        empty_initialize();
    }
    const_iterator begin() const { return const_iterator(sentinel.next); }
    const_iterator end() const { return const_iterator(const_cast<NodeBase*>(&sentinel)); }
    unsigned size() const
    {
        unsigned count = 0;
        NodeBase* node = sentinel.next;
        while (node != &sentinel) {
            node = node->next;
            ++count;
        }
        return count;
    }
    T& front() { return static_cast<Node*>(sentinel.next)->value; }
    const T& front() const { return static_cast<Node*>(sentinel.next)->value; }
    T& back() { return static_cast<Node*>(sentinel.previous)->value; }
    void push_back(const T& value)
    {
        Node* node = NodeAllocator().allocate(1);
        new (&node->value) T(value);
        node->next = &sentinel;
        NodeBase* previous = sentinel.previous;
        node->previous = previous;
        previous->next = node;
        sentinel.previous = node;
    }

private:
    list& operator=(const list&);
};
} // namespace std

template <class T> class Point2D {
public:
    virtual ~Point2D();
    T x, y; // +4, +6
};

template <class T> struct Rct;
typedef std::list<long, GameAllocator<long> > TouchIDList;
typedef std::list<Point2D<short>*, GameAllocator<Point2D<short>*> > FPSPointList;

class TouchScreenBase {
public:
    virtual ~TouchScreenBase();
    virtual void update(double);
    virtual short getLeftBound() const;
    virtual short getRightBound() const;
    virtual short getTopBound() const;
    virtual short getBottomBound() const;
    virtual Rct<short> getDimension() const;
    virtual void getDimension(Rct<short>&) const;
    virtual void touchBegan(const Point2D<short>&, long);
    virtual void touchMoved(const Point2D<short>&, long);
    virtual void touchEnded(const Point2D<short>&, long);
    virtual void touchCancelled(const Point2D<short>&, long);
    virtual bool isRegionPressed(const glitch::core::rect<float>&) const;
    virtual long getTouchIDInitiatedInRegion(const glitch::core::rect<float>&) const;
    virtual long getTouchIDInRegion(const glitch::core::rect<float>&) const;
    virtual Point2D<short>* getTouchPoint(long);
    virtual Point2D<short>* getFirstTouchPoint(long);
    virtual int getNumPoints(long) const;
    virtual Point2D<short> getTouchDisplacement(long) const;
    virtual int getSwipeDirection(long) const;
    virtual TouchIDList getTouchIDList() const;

    static TouchScreenBase* s_touchScreenBase;
};

class MenuManager {
public:
    static MenuManager* getInstance();
    bool consumedCursors() const;
};

class CameraManager {
public:
    static CameraManager* getInstance();
    void setFOV(float degrees);
    float getFOV() const;
};

// The transition progress of the camera manager (+76).
static inline float observedTransition(const CameraManager* manager)
{
    return *reinterpret_cast<const float*>(reinterpret_cast<const unsigned char*>(manager) + 76);
}

struct RenderTarget {
    unsigned char unknown0[20];
    int left;   // +20
    int top;    // +24
    int right;  // +28
    int bottom; // +32
};

struct VideoDriverView {
    unsigned char unknown0[204];
    RenderTarget** renderTargetsEnd; // +204
};

struct DeviceView {
    unsigned char unknown0[16];
    VideoDriverView* driver; // +16
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unknown0[0x179bc];
    DeviceView* device; // +0x179bc
};

static inline RenderTarget* currentRenderTarget()
{
    return Application::GetInstance()->device->driver->renderTargetsEnd[-1];
}

static inline int renderTargetHeight()
{
    const RenderTarget* target = currentRenderTarget();
    return target->bottom - target->top;
}

static inline int renderTargetWidth()
{
    const RenderTarget* target = currentRenderTarget();
    return target->right - target->left;
}

// Primary virtual prefix through playSFX, proven from the complete Vehicle
// table. Uncalled return declarations remain provisional.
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

    unsigned int unobserved4[3];
    glitch::scene::ISceneNode* sceneNode; // +16
    unsigned char unobserved20[1592];
    LevelObject* attachment;              // +1612, the object a character aims at
};

class Weapon;

// Character repeats the LevelObject prefix instead of deriving from it:
// scroll's register allocation needs the vptr to be Character's own field.
class Character {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~Character();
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

    unsigned int unobserved4[3];
    glitch::scene::ISceneNode* sceneNode; // +16
    unsigned char unobserved20[1592];
    LevelObject* attachment;              // +1612, the object a character aims at

public:
    // Character continuation; unconsumed prototypes provisional.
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
    virtual void leaveCombat();
    virtual void fall();
    virtual void land();
    virtual Weapon* getWeapon() const;

    void turnToward(const CameraVector& position, bool immediate);
};

class Weapon : public LevelObject {
public:
    int getWeaponType() const;
};

// LevelObject::attachment read through a const byte offset; init's code
// depends on this access form.
static inline LevelObject* observedAimObject(const Character* owner)
{
    return *reinterpret_cast<LevelObject* const*>(reinterpret_cast<const unsigned char*>(owner) + 1612);
}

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
    virtual void hide();

    // The Character base (+4), reached without a null check.
    Character* character() { return this; }

    static Player* s_player;
};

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
    const CameraVector& getLookAt() const;

protected:
    Character* target;     // +4
    CameraVector position; // +8
    CameraVector lookAt;   // +20
    bool state32;          // +32
    unsigned char unobserved33[3];
    unsigned int unobserved36, unobserved40;
};

class FPSCamera : public Camera {
public:
    FPSCamera();
    ~FPSCamera();
    virtual void debug(glitch::video::IVideoDriver*);
    virtual void init(LevelObject*, int);
    virtual void update(float);
    virtual void enter();
    virtual void exit();
    virtual void zoom(float fov);

    void incVerticalAngle(float delta);
    void zoom(const FPSPointList& points);
    void scroll(const FPSPointList& points);
    void updateTouchInputs();

private:
    float verticalAngle; // +44
    int pointCount;      // +48
    int pointDistance;   // +52
    int previousX;       // +56
    int previousY;       // +60
    float fov;           // +64
    float zoomStep;      // +68
};

void FPSCamera::incVerticalAngle(float delta)
{
    if ((delta > 0.0f && verticalAngle < 30.0f) || (delta < 0.0f && verticalAngle > -55.0f))
        verticalAngle = delta + verticalAngle;
}

// Empty in the retail build.
void FPSCamera::debug(glitch::video::IVideoDriver*) {}

// Pinch zoom: the distance between the first and last touch point changes
// the field of view by the step, clamped to [6, 50] degrees, and the camera
// is told through its virtual zoom when it changed.
void FPSCamera::zoom(const FPSPointList& points)
{
    Point2D<short>* first = *points.begin();
    FPSPointList::const_iterator tail = points.end();
    --tail;
    Point2D<short>* last = *tail;
    float y = first->y - last->y;
    float x = first->x - last->x;
    int distance = static_cast<int>(sqrtf(x * x + y * y));
    int delta = distance - pointDistance;
    if (delta < 0)
        delta = -delta;
    float old = fov;
    if (distance > pointDistance) {
        fov -= delta * zoomStep;
        if (fov < 6.0f)
            fov = 6.0f;
    } else if (distance < pointDistance) {
        fov += delta * zoomStep;
        if (fov > 50.0f)
            fov = 50.0f;
    }
    pointDistance = distance;
    if (fov != old)
        zoom(fov);
}

void FPSCamera::zoom(float fov)
{
    if (fov >= 6.0f && fov <= 50.0f)
        CameraManager::getInstance()->setFOV(fov);
}

// Miami resets the sniping zoom state in place instead of calling the
// control manager, then restores the 50 degree field of view.
void FPSCamera::exit()
{
    const int zero = 0;
    pointDistance = zero;
    fov = 50.0f;
    zoomStep = 0.1f;
    previousX = zero;
    previousY = zero;
    pointCount = zero;
    CameraManager::getInstance()->setFOV(50.0f);
    state32 = zero;
}

// Same angle setup as DebugCamera::enter; the first-person camera then turns
// the character towards the object it aims at.
void FPSCamera::enter()
{
    Character* character = target;
    verticalAngle = 0.0f;
    if (character->attachment) {
        CameraVector origin = character->GetPosition();
        origin.Z = character->getWeapon()->GetPosition().Z;
        CameraVector up = character->GetRight();
        CameraVector direction = character->GetFront();
        glitch::core::quaternion rotation;
        rotation.fromAngleAxis(verticalAngle * glitch::core::DEGTORAD, up);
        rotation.normalize();
        CameraVector forward = rotation * direction * 300.0f;
        forward.normalize();
        CameraVector toLookAt = getLookAt() - origin;
        toLookAt.normalize();
        verticalAngle = acosf(glitch::core::clamp(forward.dotProduct(toLookAt), -1.0f, 1.0f))
                        * glitch::core::RADTODEG;
        verticalAngle = (toLookAt.Z < 0.0f ? 1.0f : -1.0f) * verticalAngle;
        character->turnToward(character->attachment->GetPosition(), false);
    }
    state32 = true;
}

void FPSCamera::init(LevelObject* object, int)
{
    Camera::init(object, 0);
    if (target) {
        CameraVector origin = target->GetPosition();
        origin.Z = target->getWeapon()->GetPosition().Z;
        CameraVector aim;
        if (observedAimObject(target)) {
            aim = observedAimObject(target)->GetPosition();
            aim.Z += observedAimObject(target)->getTargetingOffset();
        } else {
            aim = target->GetFront() * 300.0f + origin;
        }
        setPosition(origin);
        setLookAt(aim);
    }
    state32 = false;
}

FPSCamera::~FPSCamera()
{
}

FPSCamera::FPSCamera()
{
    pointCount = 0;
    pointDistance = 0;
    previousX = 0;
    previousY = 0;
    fov = 50.0f;
    zoomStep = 0.1f;
    init(0, 0);
    verticalAngle = 0.0f;
    state32 = false;
}

// A one-finger drag: the horizontal drag (field of view over the render
// target width, in radians) yaws the player through a Z-axis quaternion and
// the vertical drag (field of view over the height) tilts the camera. It then
// remembers the touch point for the next frame.
void FPSCamera::scroll(const FPSPointList& points)
{
    const Point2D<short>* point = points.front();
    int x = point->x;
    int y = point->y;
    int deltaX = previousX - x;
    int deltaY = previousY - y;
    int height = renderTargetHeight();
    int width = renderTargetWidth();
    float horizontalFov = CameraManager::getInstance()->getFOV();
    float verticalFov = CameraManager::getInstance()->getFOV();
    float vertical = verticalFov / height * deltaY;
    Character* character = Player::s_player->character();
    float yaw = horizontalFov / width * deltaX * -0.017453292f;
    character->SetRotation(character->GetRotation() * glitch::core::quaternion(0.0f, 0.0f, yaw));
    incVerticalAngle(-vertical);
    previousX = x;
    previousY = y;
}

void FPSCamera::updateTouchInputs()
{
    if (MenuManager::getInstance()->consumedCursors())
        return;
    TouchScreenBase* touch = TouchScreenBase::s_touchScreenBase;
    const TouchIDList ids = touch->getTouchIDList();
    FPSPointList points;
    for (TouchIDList::const_iterator i = ids.begin(); i != ids.end(); ++i) {
        touch->getFirstTouchPoint(*i);
        points.push_back(touch->getTouchPoint(*i));
    }
    if (static_cast<int>(points.size()) != pointCount) {
        pointCount = points.size();
        if (pointCount == 1) {
            Point2D<short>* point = points.front();
            int x = point->x;
            int y = point->y;
            previousX = x;
            previousY = y;
        } else if (pointCount == 2) {
            Point2D<short>* first = points.front();
            Point2D<short>* last = points.back();
            float y = first->y - last->y;
            float x = first->x - last->x;
            pointDistance = static_cast<int>(sqrtf(x * x + y * y));
        }
    } else {
        if (pointCount == 1)
            scroll(points);
        else if (pointCount == 2)
            zoom(points);
    }
}

void FPSCamera::update(float)
{
    if (state32) {
        updateTouchInputs();
        if (target && (target->getWeapon()->getWeaponType() == 14 || target->getWeapon()->getWeaponType() == 15)) {
            CameraVector origin = target->GetPosition();
            origin.Z = target->getWeapon()->GetPosition().Z;
            target->sceneNode->getAbsoluteTransformation();
            const CameraVector right = target->GetRight();
            const CameraVector front = target->GetFront();
            glitch::core::quaternion rotation;
            rotation.fromAngleAxis(verticalAngle * 0.017453292f, right);
            rotation.normalize();
            setLookAt((rotation * front) * 300.0f + origin);
        }
    } else {
        if (observedTransition(CameraManager::getInstance()) >= 0.75f)
            static_cast<Player*>(target)->hide();
    }
}
