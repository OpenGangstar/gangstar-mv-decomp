// DebugCamera.cpp: one source for the retail translation unit DebugCamera.cpp
// (STT_FILE #14539, Game/Camera), verified in per-TU mode (miami_tu_v1). It merges the
// DebugCamera bodies of the former units CameraZoom.cpp, PinchCameraZoom.cpp,
// DebugCameraEnter.cpp, DebugCameraScroll.cpp, DebugCameraUpdateTouchInputs.cpp and
// DebugCameraUpdate.cpp, and the unintegrated misc-2 units (constructors, destructors,
// exit, init, debug) on one class view. Functions appear in retail address order.
//
// Names follow gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984 where an
// operation matches (FPSCamera shares several bodies); the WCH MIT notice is retained at
// src/game/world/WCH-LICENSE.txt. Other bodies are reconstructed from the Miami retail
// assembly alone.
//
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpt of Irrlicht 1.4.2 vector3d.h: partial three-component value interface
// only, in the Miami glitch namespace.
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
//
// Copyright (c) 1994
// Hewlett-Packard Company
//
// Copyright (c) 1996,1997
// Silicon Graphics Computer Systems, Inc.
//
// Copyright (c) 1997
// Moscow Center for SPARC Technology
//
// Copyright (c) 1999
// Boris Fomitchev
//
// This material is provided "as is", with absolutely no warranty expressed
// or implied. Any use is at your own risk.
//
// Permission to use or copy this software for any purpose is hereby granted
// without fee, provided the above notices are retained on all copies.
// Permission to modify the code and to distribute modified code is granted,
// provided the above notices are retained, and a notice that the code was
// modified is included with the above copyright notice.
// Modified restricted STLport ABI/RAII list view below: only the observed stateless
// allocator, sentinel/node and consumed operations are represented.
//
// Class view: DebugCamera derives from Camera (44-byte prefix) and overrides init, update,
// enter, exit, debug and zoom(float) in the retail 11-slot vtable. DebugCamera::init is
// the key function, so this file emits _ZTV11DebugCamera (an uncredited data extra).
// Camera's destructor is not virtual. Uncalled virtual signatures are provisional.

extern "C" float sqrtf(float value);
extern "C" float acosf(float value);
extern "C" double sin(double value);
extern "C" double cos(double value);

namespace glitch {
namespace core {
const float DEGTORAD = 3.1415926535897932384626433832795f / 180.0f;
const float RADTODEG = 180.0f / 3.1415926535897932384626433832795f;

template<class T> inline const T& min_(const T& a, const T& b) { return a < b ? a : b; }
template<class T> inline const T& max_(const T& a, const T& b) { return a < b ? b : a; }
template<class T> inline const T clamp(const T& value, const T& low, const T& high)
{
    return min_(max_(value, low), high);
}

template<class T> class vector3d {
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
    vector3d operator+(const vector3d& other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator-(const vector3d& other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator*(T scale) const { return vector3d(X * scale, Y * scale, Z * scale); }
    T dotProduct(const vector3d& other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    vector3d& normalize();

    T X, Y, Z;
};

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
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
} // namespace core

namespace scene {
class ISceneNode {
public:
    core::vector3d<float> getAbsolutePosition() const;
};
} // namespace scene
namespace video { class IVideoDriver; }
} // namespace glitch

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

typedef glitch::core::vector3d<float> vector3df;

// ---------------------------------------------------------------------------
// STLport list view.

void* CustomAlloc(unsigned);
void CustomFree(void*, int);
inline void* operator new(unsigned, void* address) { return address; }

template<class T> class GameAllocator {
public:
    template<class U> struct rebind { typedef GameAllocator<U> other; };
    T* allocate(unsigned count) { return static_cast<T*>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T* value, unsigned) { CustomFree(value, 0); }
};

namespace std {
struct ListNodeBase {
    ListNodeBase* next;
    ListNodeBase* previous;
};

template<class T, class Allocator> class list {
    typedef ListNodeBase NodeBase;
    struct Node : NodeBase { T value; };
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

template<class T> class Point2D {
public:
    virtual ~Point2D();

    T x;    // +4
    T y;    // +6
};

typedef std::list<Point2D<short>*, GameAllocator<Point2D<short>*> > PointList;

// ---------------------------------------------------------------------------
// Collaborators.

namespace glitch { namespace core { template<class T> class rect; } }
template<class T> struct Rct;
typedef std::list<long, GameAllocator<long> > TouchIDList;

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
    float getFOV() const;
    void setFOV(float degrees);
};

class CHudManager {
public:
    void show();
    void hide();

    static CHudManager* s_hudManager;
};

struct RenderTarget {
    unsigned char unknown0[20];
    int left;       // +20
    int top;        // +24
    int right;      // +28
    int bottom;     // +32
};

struct VideoDriverView {
    unsigned char unknown0[204];
    RenderTarget** renderTargetsEnd;    // +204
};

struct DeviceView {
    unsigned char unknown0[16];
    VideoDriverView* driver;            // +16
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    DeviceView* device;                 // +0x179bc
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

// An object at LevelObject +16 whose slot 14 (+56) the update refreshes.
class Updatable {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13();
    virtual void refresh();                                         // +0x38
};

// Partial Miami LevelObject/Character view: retail names for slots 23-29; slot 79 is a
// Character virtual. Unnamed slots are placeholders.
class LevelObject {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual vector3df GetPosition() const;                                  // 23 (+0x5c)
    virtual const glitch::core::quaternion& GetRotation() const;            // 24 (+0x60)
    virtual vector3df GetRight() const;                                     // 25 (+0x64)
    virtual vector3df GetFront() const;                                     // 26 (+0x68)
    virtual void SetPosition(const vector3df& position);                    // 27
    virtual void SetRotation(const vector3df& rotation);                    // 28
    virtual void SetRotation(const glitch::core::quaternion& rotation);     // 29 (+0x74)
    virtual void slot30(); virtual void slot31();
    virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38(); virtual void slot39();
    virtual void slot40(); virtual void slot41(); virtual void slot42(); virtual void slot43();
    virtual void slot44(); virtual void slot45(); virtual void slot46(); virtual void slot47();
    virtual void slot48(); virtual void slot49(); virtual void slot50(); virtual void slot51();
    virtual void slot52(); virtual void slot53(); virtual void slot54(); virtual void slot55();
    virtual void slot56(); virtual void slot57(); virtual void slot58(); virtual void slot59();
    virtual void slot60(); virtual void slot61(); virtual void slot62(); virtual void slot63();
    virtual void slot64(); virtual void slot65(); virtual void slot66(); virtual void slot67();
    virtual void slot68(); virtual void slot69(); virtual void slot70(); virtual void slot71();
    virtual void slot72(); virtual void slot73(); virtual void slot74(); virtual void slot75();
    virtual void slot76(); virtual void slot77(); virtual void slot78();
    virtual LevelObject* getAttachedObject();                               // 79 (+0x13c)

    unsigned char unobserved4[12];
    Updatable* updatable;                           // +0x10
    unsigned char unobserved14[0x2f4 - 0x14];
    glitch::scene::ISceneNode* sceneNode;           // +0x2f4
    unsigned char unobserved2f8[0x64c - 0x2f8];
    void* attachment;                               // +0x64c
};

class Character : public LevelObject {
};

// Player's primary base: slot 13 (+0x34) and slot 14 (+0x38) of Player's primary vtable.
class PlayerPrimary {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12();
    virtual void setControlsLocked(bool locked);                            // +0x34
    virtual void resetCamera();                                             // +0x38
};

class Player : public PlayerPrimary, public Character {
public:
    Character* character() { return this; }

    static Player* s_player;
};

// ---------------------------------------------------------------------------
// Camera and DebugCamera.

class Camera {
public:
    ~Camera();

    virtual bool isOnWater() const;
    virtual void init(LevelObject* target, int mode) = 0;
    virtual void update(float elapsed) = 0;
    virtual void enter();
    virtual void exit();
    virtual vector3df getFacing() const;
    virtual void updateAngles(int, int);
    virtual void updatePosition(float, const vector3df&, float, vector3df&, vector3df&, float, float);
    virtual void debug(glitch::video::IVideoDriver* driver) = 0;
    virtual void zoom(float fov);
    virtual void goToSide(bool);

    void setPosition(const vector3df& position);
    void setLookAt(const vector3df& lookAt);
    const vector3df& getLookAt() const;

protected:
    Camera();

    LevelObject* target;            // +0x04
    vector3df position;             // +0x08
    vector3df lookAt;               // +0x14
    bool active;                    // +0x20
    unsigned char state21;          // +0x21
    unsigned int unknown24;         // +0x24
    unsigned int unknown28;         // +0x28
};

class DebugCamera : public Camera {
public:
    DebugCamera();
    ~DebugCamera();

    virtual void init(LevelObject* target, int mode);
    virtual void update(float elapsed);
    virtual void enter();
    virtual void exit();
    virtual void debug(glitch::video::IVideoDriver* driver);
    virtual void zoom(float fov);

    void incVerticalAngle(float delta);
    void zoom(const PointList& points);
    void scroll(const PointList& points);
    void updateTouchInputs();

private:
    float angle;                    // +0x2c, degrees
    int pointCount;                 // +0x30
    int pointDistance;              // +0x34
    int previousX;                  // +0x38
    int previousY;                  // +0x3c
    float fov;                      // +0x40
    float zoomStep;                 // +0x44
};

// ---------------------------------------------------------------------------
// Bodies, retail address order.

void DebugCamera::incVerticalAngle(float delta)
{
    angle += delta;
}

void DebugCamera::debug(glitch::video::IVideoDriver*) {}

void DebugCamera::zoom(const PointList& points)
{
    Point2D<short>* first = *points.begin();
    PointList::const_iterator tail = points.end();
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

void DebugCamera::zoom(float fov)
{
    CameraManager::getInstance()->setFOV(fov);
}

void DebugCamera::exit()
{
    CHudManager::s_hudManager->show();
    CameraManager::getInstance()->setFOV(50.0f);
    active = false;
    Player::s_player->setControlsLocked(false);
}

void DebugCamera::enter()
{
    angle = 0.0f;
    if (target->attachment) {
        vector3df position = target->GetPosition();
        position.Z = target->getAttachedObject()->GetPosition().Z;
        vector3df up = target->GetRight();
        vector3df direction = target->GetFront();
        glitch::core::quaternion rotation;
        rotation.fromAngleAxis(angle * glitch::core::DEGTORAD, up);
        rotation.normalize();
        vector3df forward = rotation * direction * 300.0f;
        forward.normalize();
        vector3df toLookAt = getLookAt() - position;
        toLookAt.normalize();
        angle = acosf(glitch::core::clamp(forward.dotProduct(toLookAt), -1.0f, 1.0f)) * glitch::core::RADTODEG;
        angle = (toLookAt.Z < 0.0f ? 1.0f : -1.0f) * angle;
    }
    active = true;
}

void DebugCamera::init(LevelObject* object, int)
{
    Camera::init(object, 0);
    if (target) {
        CHudManager::s_hudManager->hide();
        vector3df position = target->sceneNode->getAbsolutePosition() - target->GetFront() * 100.0f;
        vector3df lookAt = target->GetFront() * 300.0f + position;
        setPosition(position);
        setLookAt(lookAt);
        Player::s_player->resetCamera();
    }
    active = false;
}

DebugCamera::~DebugCamera()
{
}

DebugCamera::DebugCamera()
{
    pointCount = 0;
    pointDistance = 0;
    previousX = 0;
    previousY = 0;
    fov = 50.0f;
    zoomStep = 0.1f;
    DebugCamera::init(0, 0);
    angle = 0.0f;
    active = false;
}

void DebugCamera::scroll(const PointList& points)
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
    LevelObject* character = Player::s_player->character();
    float yaw = horizontalFov / width * deltaX * -0.017453292f;
    character->SetRotation(character->GetRotation() * glitch::core::quaternion(0.0f, 0.0f, yaw));
    incVerticalAngle(-vertical);
    previousX = x;
    previousY = y;
}

void DebugCamera::updateTouchInputs()
{
    if (MenuManager::getInstance()->consumedCursors())
        return;
    TouchScreenBase* touch = TouchScreenBase::s_touchScreenBase;
    const TouchIDList ids = touch->getTouchIDList();
    PointList points;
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

void DebugCamera::update(float)
{
    if (!active)
        return;
    updateTouchInputs();
    if (!target)
        return;
    vector3df position = target->sceneNode->getAbsolutePosition() - target->GetFront() * 100.0f;
    target->updatable->refresh();
    vector3df up = target->GetRight();
    vector3df direction = target->GetFront();
    setPosition(position);
    glitch::core::quaternion rotation;
    rotation.fromAngleAxis(angle * 0.017453292f, up);
    rotation.normalize();
    setLookAt(rotation * direction * 300.0f + position);
}
