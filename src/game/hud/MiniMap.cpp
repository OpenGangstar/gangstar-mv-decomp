// MiniMap.cpp: one source for the retail translation unit MiniMap.cpp (STT_FILE #3493,
// retail path sources/Game/HUD/Elements/MiniMap.cpp), verified in per-TU mode
// (miami_tu_v1). Reconstructed from Miami retail assembly.
//
// Defined here: TargetMarker::getInstance, folded in from the ui-1 pool worker
// (TargetMarkerGetInstance.cpp). It is a header inline that retail keeps as a WEAK copy
// in this TU, called by the constructors. The tracking-list members, the destructors and the
// constructors follow; the STLport list shapes are those of EventManager.cpp.
//
// The shape of draw2d follows gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/MiniMap.cpp. See src/game/hud/WCH-LICENSE.txt.
//
// Not matched yet: _calculateXYOffset (see nonmatching/hud). Class views are partial:
// offsets are those of the retail accesses.

extern "C" double sqrt(double);
extern "C" double sin(double);
extern "C" double cos(double);
extern "C" float acosf(float);
extern "C" float sqrtf(float);

void* CustomAlloc(unsigned int size);
void* CustomAlloc(unsigned int size, const char* filename, int line, int category);
void CustomFree(void* pointer, int category);

namespace glitch {
namespace core {
template <class T>
struct vector3d {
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
    void set(T x, T y, T z)
    {
        X = x;
        Y = y;
        Z = z;
    }
    vector3d& normalize();
    T dotProduct(const vector3d& other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    T getLength() const { return (T)sqrt((double)(X * X + Y * Y + Z * Z)); }
    void rotateXYBy(double degrees, const vector3d& center);

    T X, Y, Z;
};

template <class T>
void vector3d<T>::rotateXYBy(double degrees, const vector3d<T>& center)
{
    degrees *= 3.14159265358979323846 / 180.0;
    const T cs = (T)cos(degrees);
    const T sn = (T)sin(degrees);
    X -= center.X;
    Y -= center.Y;
    set((T)(X * cs - Y * sn), (T)(X * sn + Y * cs), Z);
    X += center.X;
    Y += center.Y;
}

template <class T>
struct position2d {
    position2d() : X(0), Y(0) {}
    position2d(T x, T y) : X(x), Y(y) {}
    position2d(const position2d& other) : X(other.X), Y(other.Y) {}
    position2d& operator=(const position2d& other)
    {
        X = other.X;
        Y = other.Y;
        return *this;
    }

    T X, Y;
};

template <class T>
struct rect {
    position2d<T> UpperLeftCorner;
    position2d<T> LowerRightCorner;
};
} // namespace core

// Header static of every TU that includes the engine's particle headers. Its constructor
// makes up the static initializer.
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
} // namespace ps
} // namespace glitch

inline void* operator new(unsigned int, void* place) { return place; }
inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

// ---------------------------------------------------------------------------
// STLport view

namespace stlp_priv {

struct _List_node_base {
    _List_node_base* _M_next;
    _List_node_base* _M_prev;
};

template<class T> struct _List_node : _List_node_base {
    T _M_data;
};

} // namespace stlp_priv

template<class T> class GameAllocator {
public:
    T* allocate(unsigned int count) { return static_cast<T*>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T* pointer, unsigned int) { CustomFree(pointer, 0); }
};

namespace std {

template<class T> struct _Nonconst_traits;
template<class T> struct _Const_traits {
    typedef const T& reference;
    typedef _Const_traits<T> _ConstTraits;
    typedef _Nonconst_traits<T> _NonConstTraits;
};
template<class T> struct _Nonconst_traits {
    typedef T& reference;
    typedef _Const_traits<T> _ConstTraits;
    typedef _Nonconst_traits<T> _NonConstTraits;
};

struct _List_iterator_base {
    stlp_priv::_List_node_base* _M_node;

    _List_iterator_base(stlp_priv::_List_node_base* node) : _M_node(node) {}
    void _M_incr() { _M_node = _M_node->_M_next; }
};

template<class T, class Traits> struct _List_iterator : _List_iterator_base {
    typedef _List_iterator<T, typename Traits::_NonConstTraits> iterator;
    typedef _List_iterator<T, typename Traits::_ConstTraits> const_iterator;

    explicit _List_iterator(stlp_priv::_List_node_base* node) : _List_iterator_base(node) {}
    // Copy constructor of iterator, conversion from iterator for const_iterator.
    _List_iterator(const iterator& other) : _List_iterator_base(other._M_node) {}

    typename Traits::reference operator*() const
    {
        return static_cast<stlp_priv::_List_node<T>*>(_M_node)->_M_data;
    }
    _List_iterator& operator++()
    {
        _M_incr();
        return *this;
    }
    bool operator==(const_iterator other) const { return _M_node == other._M_node; }
    bool operator!=(const_iterator other) const { return _M_node != other._M_node; }
};

template<class T, class Alloc> class list {
    typedef stlp_priv::_List_node_base NodeBase;
    typedef stlp_priv::_List_node<T> Node;

public:
    typedef _List_iterator<T, _Nonconst_traits<T> > iterator;
    typedef _List_iterator<T, _Const_traits<T> > const_iterator;

    // The node base is value-initialized first, as in STLport's _STLP_alloc_proxy.
    list() : _M_node() { _M_node._M_prev = _M_node._M_next = &_M_node; }
    ~list() { clear(); }

    iterator begin() { return iterator(_M_node._M_next); }
    iterator end() { return iterator(&_M_node); }
    const_iterator begin() const { return const_iterator(_M_node._M_next); }
    const_iterator end() const { return const_iterator(const_cast<NodeBase*>(&_M_node)); }

    iterator insert(iterator position, const T& value)
    {
        Node* node = static_cast<Node*>(CustomAlloc(sizeof(Node)));
        new (&node->_M_data) T(value);
        NodeBase* next = position._M_node;
        NodeBase* previous = next->_M_prev;
        node->_M_next = next;
        node->_M_prev = previous;
        previous->_M_next = node;
        next->_M_prev = node;
        return iterator(node);
    }
    void push_back(const T& value) { insert(end(), value); }

    iterator erase(iterator position)
    {
        NodeBase* next = position._M_node->_M_next;
        NodeBase* previous = position._M_node->_M_prev;
        Node* node = static_cast<Node*>(position._M_node);
        previous->_M_next = next;
        next->_M_prev = previous;
        GameAllocator<Node>().deallocate(node, 1);
        return iterator(next);
    }

    void clear()
    {
        Node* current = static_cast<Node*>(_M_node._M_next);
        while (current != &_M_node) {
            Node* node = current;
            current = static_cast<Node*>(current->_M_next);
            GameAllocator<Node>().deallocate(node, 1);
        }
        _M_node._M_next = &_M_node;
        _M_node._M_prev = &_M_node;
    }

private:
    NodeBase _M_node;
};

} // namespace std

// ---------------------------------------------------------------------------

namespace glitch {
namespace core {
template <class T>
class vector2d {
public:
    vector2d(T x, T y) : X(x), Y(y) {}
    vector2d(const vector2d& other) : X(other.X), Y(other.Y) {}
    void rotateBy(double degrees, const vector2d& center);
    vector2d& operator=(const vector2d& other)
    {
        X = other.X;
        Y = other.Y;
        return *this;
    }

    T X;
    T Y;
};
typedef vector2d<float> vector2df;
}
namespace scene {
class ISceneNode;
}
}

namespace EvVButton {
namespace ButtonType {
enum Type { MiniMap = 9 };
}
}

typedef glitch::core::vector3d<float> Vector3;
typedef glitch::core::position2d<int> Point;
typedef glitch::core::rect<int> ClipRect;

// Sprite tables are unaligned, so their halfwords are read bytewise.
struct SpriteFrame {
    unsigned char unknown0[20];
    short firstFModule;  // +20
} __attribute__((packed));

struct SpriteFModule {
    unsigned short module;  // +0
    short x;                // +2
    short y;                // +4
} __attribute__((packed));

struct SpriteModule {
    unsigned char unknown0[6];
    short width;   // +6
    short height;  // +8
} __attribute__((packed));

class ASprite {
public:
    void PaintFrame(int frame, int x, int y, int flags) const;
    const SpriteFrame* GetFrame(int frame) const;
    const SpriteFModule* GetFModule(int fmodule) const;
    const SpriteModule* GetModule(int module) const;
};

class AnimObject {
public:
    AnimObject();
    ~AnimObject();
    void SetAnim(int animation);
    void UpdateFrame(float elapsed);
    void SetPosition(float x, float y, float z);
    void Draw();

    unsigned char unknown0[40];
    ASprite* sprite;  // +40
};

class LevelObject {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void unknownSlot9();
    virtual void unknownSlot10();
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual void unknownSlot14();
    virtual void unknownSlot15();
    virtual void unknownSlot16();
    virtual void unknownSlot17();
    virtual void unknownSlot18();
    virtual void unknownSlot19();
    virtual void unknownSlot20();
    virtual void unknownSlot21();
    virtual void unknownSlot22();
    virtual Vector3 GetPosition() const;   // slot 23
    virtual void unknownSlot24();
    virtual void unknownSlot25();
    virtual Vector3 GetFront() const;      // slot 26
    virtual void unknownSlot27();
    virtual void unknownSlot28();
    virtual void unknownSlot29();
    virtual void unknownSlot30();
    virtual void unknownSlot31();
    virtual void unknownSlot32();
    virtual void unknownSlot33();
    virtual void unknownSlot34();
    virtual float getSpeed() const;        // slot 35 (+140)

    int getMapIcon() const;
    bool isType(int type) const { return s_type[typeId] == type; }

    unsigned char unknown4[12];
    glitch::scene::ISceneNode* sceneNode;  // +16
    unsigned char unknown20[16];
    unsigned char typeId;                  // +36
    unsigned char unknown37[43];
    int state;                             // +80

    static signed char s_type[];
};

class Item : public LevelObject {
public:
    bool unlocked() const;
};

class GameObjectManager {
public:
    static bool isVehicle(const LevelObject* object);
    static bool isHelicopter(LevelObject* object);
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    int getWantedLevel() const { return wantedLevel; }

private:
    unsigned char unknown0[4];
    int wantedLevel;  // +4
};

class CameraManager {
public:
    static CameraManager* getInstance();
    const Vector3& getLookAt() const;
    const Vector3& getPosition() const;
};

struct MapImage {
    unsigned char unknown0[36];
    int width;   // +36
    int height;  // +40
};

class Map {
public:
    static Map* getInstance();
    void draw();

    MapImage* image;    // +0
    float rotation;     // +4
    float scale;        // +8
    float positionX;    // +12, fraction of the map
    float positionY;    // +16
    Point offset;       // +20
    ClipRect clip;      // +28
    glitch::core::rect<float> bounds;  // +44, in world units
    unsigned char unknown60[8];
    float pixelsPerUnit;  // +68

    float getPixelsPerUnit() const { return pixelsPerUnit; }
};

class TargetMarker {
public:
    TargetMarker();
    ~TargetMarker();

    // A function-local static, guarded by __cxa_guard_acquire/release. noinline: retail keeps the
    // weak copy and calls it from the constructors; GCC would inline it here.
    __attribute__((noinline)) static TargetMarker* getInstance()
    {
        static TargetMarker map;
        return &map;
    }
    void init(ASprite* sprite, int markerFrame, int targetFrame);
    void draw() const;

    ASprite* sprite;   // +0
    int markerFrame;   // +4
    int targetFrame;   // +8
    float depth;       // +12
    bool enabled;      // +16
    int offsetX;       // +20
    int offsetY;       // +24
};

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
};

class IDrawable {
public:
    virtual ~IDrawable() {}
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
};

class ITouchable {
public:
    virtual void processTouch(long touch) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

struct HudTouchRegion {
    HudTouchRegion() : UpperLeftCorner(0.0f, 0.0f), LowerRightCorner(0.0f, 0.0f) {}

    glitch::core::vector2df UpperLeftCorner;
    glitch::core::vector2df LowerRightCorner;
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    HudElement(ASprite* sprite, int frame, bool hand);
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudTouchRegion getTouchRegion();
    virtual void reset();
    virtual void setHand(bool hand);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
    virtual void setUsed(bool used);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;

protected:
    unsigned int flags;          // +12
    HudTouchRegion touchRegion;  // +16
    unsigned char unknown32[12];
    ASprite* sprite;             // +44
    int frame;                   // +48
    unsigned char unknown52[36];
};

class VirtualButton : public HudElement {
public:
    VirtualButton(ASprite* sprite, int frame, EvVButton::ButtonType::Type type, bool hand);
    virtual void update(double elapsed);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual ~VirtualButton() {}

protected:
    int buttonType;  // +88
};

// An object shown on the map, its icon and whether the icon is animated.
struct TrackedObject {
    TrackedObject(LevelObject* object, AnimObject* icon, bool animated)
        : object(object), icon(icon), animated(animated) {}

    LevelObject* object;
    AnimObject* icon;
    bool animated;
};

class MiniMap : public VirtualButton {
public:
    MiniMap(ASprite* sprite, int frame, int markerFrame, int targetFrame, int northFrame);

    // The key function: this file emits the vtable.
    virtual void update(double elapsed);
    virtual ~MiniMap();
    virtual void draw2d() const;

    void deregisterForMapTracking(LevelObject* object);
    void cleanCarForMapTracking();
    void deregisterAllForMapTracking();
    void registerForMapTracking(LevelObject* object, bool animated);

private:
    Point _calculateXYOffset(const Vector3& position, const ClipRect& clip, bool north, bool special) const;

    typedef std::list<TrackedObject, GameAllocator<TrackedObject> > TrackedObjectList;

    TrackedObjectList trackedObjects;  // +92
    LevelObject* followedObject;       // +100
    int iconSize;                      // +104
    float scale;                       // +108
    int unknown112;
    int unknown116;
    int unknown120;
    int unknown124;
    float minimumSpeed;                // +128
    float maximumSpeed;                // +132
    float minimumScale;                // +136
    float maximumScale;                // +140
    int northFrame;                    // +144
};

// Zooms the map with the speed of the followed object and advances the animated icons.
void MiniMap::update(double elapsed)
{
    if (!followedObject || !(flags & 1))
        return;

    const float speed = followedObject->getSpeed();
    if (speed <= minimumSpeed)
        scale = minimumScale;
    else if (speed < maximumSpeed)
        scale = minimumScale + (maximumScale - minimumScale)
            * ((speed - minimumSpeed) / (maximumSpeed - minimumSpeed));
    else
        scale = maximumScale;

    for (TrackedObjectList::iterator it = trackedObjects.begin(); it != trackedObjects.end(); ++it) {
        if ((*it).animated)
            (*it).icon->UpdateFrame(static_cast<float>(elapsed));
    }
}

// Removes the object's icon from the map, if it has one.
void MiniMap::deregisterForMapTracking(LevelObject* object)
{
    if (object->getMapIcon() == -1)
        return;
    for (TrackedObjectList::iterator it = trackedObjects.begin(); it != trackedObjects.end(); ++it) {
        if (object == (*it).object) {
            delete (*it).icon;
            trackedObjects.erase(it);
            return;
        }
    }
}

// Removes the first tracked vehicle that no longer has a scene node.
void MiniMap::cleanCarForMapTracking()
{
    for (TrackedObjectList::iterator it = trackedObjects.begin(); it != trackedObjects.end(); ++it) {
        if ((*it).object && !(*it).object->sceneNode && GameObjectManager::isVehicle((*it).object)) {
            delete (*it).icon;
            trackedObjects.erase(it);
            return;
        }
    }
}

// Removes every tracked object except those of type 21 and 22 and those of type 24 in state 5.
// Retail goes on to the next entry before it tests the type, so an object that is not kept
// removes the entry after its own.
void MiniMap::deregisterAllForMapTracking()
{
    TrackedObjectList::iterator it = trackedObjects.begin();
    while (it != trackedObjects.end()) {
        LevelObject* object = (*it).object;
        if (object) {
            signed char type = LevelObject::s_type[object->typeId];
            ++it;
            if ((unsigned int)(type - 21) <= 1 || (type == 24 && object->state == 5))
                continue;
        }
        delete (*it).icon;
        it = trackedObjects.erase(it);
    }
}

// Adds an icon for the object unless it has none or is tracked already.
void MiniMap::registerForMapTracking(LevelObject* object, bool animated)
{
    if (object->getMapIcon() == -1)
        return;
    for (TrackedObjectList::iterator it = trackedObjects.begin(); it != trackedObjects.end(); ++it) {
        if (object == (*it).object)
            return;
    }
    AnimObject* icon = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\HUD\\Elements\\MiniMap.cpp", 90, 1)
        AnimObject();
    icon->sprite = sprite;
    icon->SetAnim(object->getMapIcon());
    trackedObjects.push_back(TrackedObject(object, icon, animated));
}

MiniMap::~MiniMap()
{
    // Retail advances through the link of the node it has just freed.
    for (TrackedObjectList::iterator it = trackedObjects.begin(); it != trackedObjects.end(); ++it) {
        delete (*it).icon;
        trackedObjects.erase(it);
    }
}

// Pulls the touch region in by the icon size on every side.
MiniMap::MiniMap(ASprite* sprite, int frame, int markerFrame, int targetFrame, int northFrame)
    : VirtualButton(sprite, frame, EvVButton::ButtonType::MiniMap, true), followedObject(0), iconSize(4),
      scale(1.0f), unknown112(0), unknown116(0), unknown120(0), unknown124(0), minimumSpeed(20.0f),
      maximumSpeed(100.0f), minimumScale(0.9f), maximumScale(1.5f), northFrame(northFrame)
{
    TargetMarker::getInstance()->init(sprite, markerFrame, targetFrame);
    const float margin = static_cast<float>(iconSize);
    const glitch::core::vector2df upperLeft(touchRegion.UpperLeftCorner);
    const glitch::core::vector2df inset(margin + upperLeft.X, margin + upperLeft.Y);
    const glitch::core::vector2df lowerRight(touchRegion.LowerRightCorner);
    touchRegion.UpperLeftCorner = inset;
    touchRegion.LowerRightCorner.X = lowerRight.X - margin;
    touchRegion.LowerRightCorner.Y = lowerRight.Y - margin;
}

static inline float clampCosine(float value)
{
    const float lower = value < -1.0f ? -1.0f : value;
    return lower < 1.0f ? lower : 1.0f;
}

Point MiniMap::_calculateXYOffset(const Vector3& position, const ClipRect& clip,
                                  bool north, bool special) const
{
    const float ratio = Map::getInstance()->getPixelsPerUnit() / scale;
    Point result;
    const SpriteFrame* spriteFrame = sprite->GetFrame(frame);
    const SpriteFModule* frameModule = sprite->GetFModule(spriteFrame->firstFModule);
    const SpriteModule* module = sprite->GetModule(frameModule->module);
    const int originX = frameModule->x;
    const int originY = frameModule->y;
    const int width = module->width;
    const int height = module->height;

    Vector3 direction = CameraManager::getInstance()->getLookAt();
    const Vector3 cameraPosition = CameraManager::getInstance()->getPosition();
    direction.X -= cameraPosition.X;
    direction.Y -= cameraPosition.Y;
    direction.Z = 0;
    direction.normalize();

    const float pi = 3.14159265f;
    const float halfPi = 1.57079633f;
    const float quarterPi = 0.785398163f;
    const float threeQuarterPi = 2.35619449f;
    float angle;
    Vector3 offset;
    bool centered = false;
    if (!north) {
        float length;
        offset.X = position.X - followedObject->GetPosition().X;
        offset.Y = position.Y - followedObject->GetPosition().Y;
        offset.Z = 0;
        length = offset.getLength();
        centered = length == 0;
        if (centered) {
        showCenter:
            result.X = (width >> 1) + originX;
            result.Y = (height >> 1) + originY;
            return result;
        }
        angle = acosf(clampCosine(offset.dotProduct(direction) /
                                  (direction.getLength() * offset.getLength())));
        Vector3 rotated = direction;
        rotated.rotateXYBy(90.0, Vector3());
        if (offset.dotProduct(rotated) > 0)
            angle = -angle;

        const float distance = ratio * length;
        float half = (clip.LowerRightCorner.X - clip.UpperLeftCorner.X) * 0.5f;
        float radiusSquared = half * half;
        half = (clip.LowerRightCorner.Y - clip.UpperLeftCorner.Y) * 0.5f;
        half *= half;
        radiusSquared += half;
        const float radius = static_cast<float>(static_cast<int>(sqrtf(radiusSquared)));
        if (distance < radius) {
            glitch::core::vector2df point(0, distance);
            point.rotateBy((angle + pi) * (180.0f / pi), glitch::core::vector2df(0, 0));
            result.X = width / 2 + static_cast<int>(point.X);
            result.Y = height / 2 + static_cast<int>(point.Y);
            if (result.X > iconSize && result.X < width - iconSize &&
                result.Y > iconSize && result.Y < height - iconSize) {
                result.X += originX;
                result.Y += originY;
                return result;
            }
        }
        if (special) {
            result.X = -1;
            result.Y = -1;
            return result;
        }
    } else {
        angle = acosf(clampCosine(direction.dotProduct(position) /
                                  (direction.getLength() * position.getLength())));
        if (direction.X > 0)
            angle = -angle;
    }

    // Inferred: centered is always false here and GCC removes the test. Retail's bytes cannot show
    // it; its block order, registers and stack slots only fit with a test of this weight.
    if (centered)
        goto showCenter;
    if (angle == 0) {
        result.X = width / 2;
        result.Y = iconSize;
    } else if (angle == quarterPi) {
        result.X = width - iconSize;
        result.Y = iconSize;
    } else if (angle == halfPi) {
        result.X = width - iconSize;
        result.Y = height / 2;
    } else if (angle == threeQuarterPi) {
        result.X = width - iconSize;
        result.Y = height - iconSize;
    } else if (angle == pi || angle == -pi) {
        result.X = width / 2;
        result.Y = height - iconSize;
    } else if (angle == -threeQuarterPi) {
        result.X = iconSize;
        result.Y = height - iconSize;
    } else if (angle == -halfPi) {
        result.X = iconSize;
        result.Y = height / 2;
    } else if (angle == -quarterPi) {
        result.X = iconSize;
        result.Y = iconSize;
    } else if (angle > -quarterPi && angle < quarterPi) {
        result.X = static_cast<int>((width - iconSize * 2) * ((angle + quarterPi) / halfPi) + iconSize);
        result.Y = iconSize;
    } else if (angle > quarterPi && angle < threeQuarterPi) {
        result.X = width - iconSize;
        result.Y = static_cast<int>((height - iconSize * 2) * ((angle - quarterPi) / halfPi) + iconSize);
    } else if (angle > threeQuarterPi || angle < -threeQuarterPi) {
        if (angle < 0) {
            angle = -angle;
            angle -= threeQuarterPi;
        } else {
            angle = -(angle - pi - quarterPi);
        }
        result.X = static_cast<int>((width - iconSize * 2) * (angle / halfPi) + iconSize);
        result.Y = height - iconSize;
    } else {
        result.X = iconSize;
        angle = -angle;
        result.Y = static_cast<int>((height - iconSize * 2) * ((angle - quarterPi) / halfPi) + iconSize);
    }
    result.X += originX;
    result.Y += originY;
    return result;
}

// Draws the map around the followed object, the north marker, the icons of the tracked
// objects and the marker that shows where the followed object faces.
void MiniMap::draw2d() const
{
    if (!followedObject)
        return;
    if (!(flags & 1))
        return;
    {
        const float worldX = followedObject->GetPosition().X;
        const float worldY = followedObject->GetPosition().Y;
        const glitch::core::rect<float> bounds = Map::getInstance()->bounds;
        const glitch::core::position2d<float> mapPosition(
            (worldX - bounds.UpperLeftCorner.X) / (bounds.LowerRightCorner.X - bounds.UpperLeftCorner.X),
            (-worldY - bounds.UpperLeftCorner.Y) / (bounds.LowerRightCorner.Y - bounds.UpperLeftCorner.Y));
        const MapImage* image = Map::getInstance()->image;
        const Point pixel(static_cast<int>(mapPosition.X * image->width),
                          static_cast<int>(mapPosition.Y * image->height));

        Vector3 direction = CameraManager::getInstance()->getLookAt();
        const Vector3 cameraPosition = CameraManager::getInstance()->getPosition();
        direction.X -= cameraPosition.X;
        direction.Y -= cameraPosition.Y;
        direction.Z = 0.0f;
        direction.normalize();
        float rotation = acosf(clampCosine(direction.dotProduct(Vector3(0.0f, 1.0f, 0.0f))));
        if (!(direction.X > 0.0f))
            rotation = -rotation;
        Map::getInstance()->rotation = rotation;
        Map* positionMap = Map::getInstance();
        positionMap->positionX = mapPosition.X;
        positionMap->positionY = mapPosition.Y;
        Map::getInstance()->scale = scale;

        const SpriteFrame* spriteFrame = sprite->GetFrame(frame);
        const SpriteFModule* fmodule = sprite->GetFModule(spriteFrame->firstFModule);
        const SpriteModule* module = sprite->GetModule(fmodule->module);
        const int x = fmodule->x;
        const int y = fmodule->y;
        const int width = module->width;
        const int height = module->height;
        const int left = pixel.X - (width >> 1);
        const int top = pixel.Y - (height >> 1);
        ClipRect clip;
        clip.UpperLeftCorner.X = left + iconSize;
        clip.UpperLeftCorner.Y = top + iconSize;
        clip.LowerRightCorner.X = width - iconSize + left;
        clip.LowerRightCorner.Y = height - iconSize + top;
        const Point pixelOffset(x + iconSize, y + iconSize);
        Map* offsetMap = Map::getInstance();
        offsetMap->offset.X = pixelOffset.X;
        offsetMap->offset.Y = pixelOffset.Y;
        Map::getInstance()->clip = clip;
        Map::getInstance()->draw();
        sprite->PaintFrame(frame, 0, 0, 0);

        Point offset = _calculateXYOffset(Vector3(0.0f, 1.0f, 0.0f), clip, true, false);
        sprite->PaintFrame(northFrame, offset.X, offset.Y, 0);

        for (TrackedObjectList::const_iterator it = trackedObjects.begin(); it != trackedObjects.end(); ++it) {
            LevelObject* object = (*it).object;
            if (object->isType(21))
                continue;
            if (object->isType(22))
                continue;
            bool special = false;
            if (object->isType(24)) {
                if (object->state == 5) {
                    if (WantedLevelManager::getInstance()->getWantedLevel() <= 0)
                        continue;
                    if (!static_cast<Item*>(object)->unlocked())
                        continue;
                    special = true;
                }
            }
            if (!object->sceneNode && GameObjectManager::isVehicle(object))
                continue;
            offset = _calculateXYOffset(object->GetPosition(), clip, false, special);
            if (offset.X > 0 && offset.Y > 0) {
                AnimObject* marker = (*it).icon;
                marker->SetPosition(offset.X, offset.Y, 0.0f);
                marker->Draw();
            }
        }

        Vector3 heading;
        if (GameObjectManager::isHelicopter(followedObject))
            heading = direction;
        else
            heading = followedObject->GetFront();
        heading.normalize();
        float angle = acosf(clampCosine(direction.dotProduct(heading) / (direction.getLength() * heading.getLength())));
        Vector3 rotated = direction;
        rotated.rotateXYBy(90.0, Vector3());
        if (rotated.dotProduct(heading) > 0.0f)
            angle = -angle;

        const Point center(width / 2 + x, height / 2 + y);
        TargetMarker::getInstance()->depth = angle;
        TargetMarker* marker = TargetMarker::getInstance();
        marker->offsetX = center.X;
        marker->offsetY = center.Y;
        TargetMarker::getInstance()->draw();
    }
}
