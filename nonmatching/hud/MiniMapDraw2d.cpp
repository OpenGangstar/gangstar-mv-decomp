// MiniMap.cpp: one source for the retail translation unit MiniMap.cpp (STT_FILE #3493,
// retail path sources/Game/HUD/Elements/MiniMap.cpp), verified in per-TU mode
// (miami_tu_v1). Reconstructed from Miami retail assembly.
//
// Defined here: TargetMarker::getInstance, folded in from the ui-1 pool worker
// (TargetMarkerGetInstance.cpp). It is a header inline that retail keeps as a WEAK copy
// in this TU, called out of line by draw2d. MiniMap's other members are not matched yet.
//
// The shape of draw2d follows gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/MiniMap.cpp. See src/game/hud/WCH-LICENSE.txt. Class views are partial:
// offsets are those of the retail loads and stores.

extern "C" double sqrt(double);
extern "C" double sin(double);
extern "C" double cos(double);
extern "C" float acosf(float);

namespace glitch {
namespace scene {
class ISceneNode;
}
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
    position2d() {}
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

}  // namespace core
}  // namespace glitch

typedef glitch::core::vector3d<float> Vector3;
typedef glitch::core::position2d<int> Point;
typedef glitch::core::rect<int> ClipRect;

// STLport list iteration: iterators convert to const_iterator, which the comparisons take
// by value (the same shapes as EventManager.cpp).
namespace std {

template <class T> struct _Nonconst_traits;
template <class T>
struct _Const_traits {
    typedef const T& reference;
    typedef _Const_traits<T> _ConstTraits;
    typedef _Nonconst_traits<T> _NonConstTraits;
};
template <class T>
struct _Nonconst_traits {
    typedef T& reference;
    typedef _Const_traits<T> _ConstTraits;
    typedef _Nonconst_traits<T> _NonConstTraits;
};

struct _List_node_base {
    _List_node_base* _M_next;
    _List_node_base* _M_prev;
};

template <class T>
struct _List_node : _List_node_base {
    T _M_data;
};

struct _List_iterator_base {
    _List_node_base* _M_node;

    _List_iterator_base(_List_node_base* node) : _M_node(node) {}
    void _M_incr() { _M_node = _M_node->_M_next; }
};

template <class T, class Traits>
struct _List_iterator : _List_iterator_base {
    typedef _List_iterator<T, typename Traits::_NonConstTraits> iterator;
    typedef _List_iterator<T, typename Traits::_ConstTraits> const_iterator;

    explicit _List_iterator(_List_node_base* node) : _List_iterator_base(node) {}
    _List_iterator(const iterator& other) : _List_iterator_base(other._M_node) {}

    typename Traits::reference operator*() const { return static_cast<_List_node<T>*>(_M_node)->_M_data; }
    _List_iterator& operator++()
    {
        _M_incr();
        return *this;
    }
    bool operator!=(const_iterator other) const { return _M_node != other._M_node; }
};

template <class T>
class list {
public:
    typedef _List_iterator<T, _Nonconst_traits<T> > iterator;
    typedef _List_iterator<T, _Const_traits<T> > const_iterator;

    const_iterator begin() const { return const_iterator(_M_node._M_next); }
    const_iterator end() const { return const_iterator(const_cast<_List_node_base*>(&_M_node)); }

private:
    _List_node_base _M_node;
};

}  // namespace std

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
    void SetPosition(float x, float y, float z);
    void Draw();
};

class LevelObject {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual ~LevelObject();  // slots 3 and 4
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual Vector3 GetPosition() const;  // slot 23
    virtual void slot24();
    virtual void slot25();
    virtual Vector3 GetFront() const;  // slot 26

    bool isType(int type) const { return s_type[objectType] == type; }
    static signed char s_type[];

    unsigned char unknown4[12];
    glitch::scene::ISceneNode* sceneNode;  // +16
    unsigned char unknown20[16];
    unsigned char objectType;  // +36, index into s_type
    unsigned char unknown37[43];
};

class Item : public LevelObject {
public:
    bool unlocked() const;

    int kind;  // +80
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
};

class TargetMarker {
public:
    TargetMarker();
    ~TargetMarker();
    void draw() const;

    // A function-local static, guarded by __cxa_guard_acquire/release.
    __attribute__((noinline)) static TargetMarker* getInstance()
    {
        static TargetMarker map;
        return &map;
    }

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
    float coordinates[4];
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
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
    virtual void update(double elapsed);
    virtual ~VirtualButton();

protected:
    int buttonType;  // +88
};

struct TrackedObject {
    LevelObject* object;
    AnimObject* marker;
    bool animated;
};

class MiniMap : public VirtualButton {
public:
    virtual void update(double elapsed);
    virtual ~MiniMap();
    virtual void draw2d() const;

private:
    Point _calculateXYOffset(const Vector3& position, const ClipRect& clip, bool north, bool special) const;

    std::list<TrackedObject> trackedObjects;  // +92
    LevelObject* followedObject;  // +100
    int border;                   // +104
    float scale;                  // +108
    unsigned char unknown112[32];
    int northFrame;               // +144
};

// Retail calls GCC's constant-propagated clone of rotateXYBy, shared with
// _calculateXYOffset. That member is not defined here yet, so GCC would inline the only
// remaining call; this out-of-line function stands for the clone and compiles to its bytes.
static __attribute__((noinline)) void rotateQuarterTurn(Vector3& vector, const Vector3& center)
{
    vector.rotateXYBy(90.0, center);
}

static inline float clampCosine(float value)
{
    const float lower = value < -1.0f ? -1.0f : value;
    return lower < 1.0f ? lower : 1.0f;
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
        ClipRect clip;
        clip.UpperLeftCorner.X = pixel.X - (width >> 1) + border;
        clip.UpperLeftCorner.Y = pixel.Y - (height >> 1) + border;
        clip.LowerRightCorner.X = width - border + (pixel.X - (width >> 1));
        clip.LowerRightCorner.Y = height - border + (pixel.Y - (height >> 1));
        const Point pixelOffset(x + border, y + border);
        Map* offsetMap = Map::getInstance();
        offsetMap->offset.Y = pixelOffset.Y;
        offsetMap->offset.X = pixelOffset.X;
        Map::getInstance()->clip = clip;
        Map::getInstance()->draw();
        sprite->PaintFrame(frame, 0, 0, 0);

        Point offset = _calculateXYOffset(Vector3(0.0f, 1.0f, 0.0f), clip, true, false);
        sprite->PaintFrame(northFrame, offset.X, offset.Y, 0);

        for (std::list<TrackedObject>::const_iterator it = trackedObjects.begin(); it != trackedObjects.end(); ++it) {
            LevelObject* object = (*it).object;
            if (object->isType(21))
                continue;
            if (object->isType(22))
                continue;
            bool special = false;
            if (object->isType(24)) {
                if (static_cast<Item*>(object)->kind == 5) {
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
                AnimObject* marker = (*it).marker;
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
        rotateQuarterTurn(rotated, Vector3());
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
