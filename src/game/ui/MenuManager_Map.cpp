// Adapted from OpenGangstar/gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuManager.cpp
// and src/game/hud/MenuManager.h. License in ../rendering/WCH-LICENSE.txt.
// Retail translation unit MenuManager_Map.cpp (file symbol 14916). getMapMode
// came from menu-manager-repair-cost, cleanupMap from ui-menu-manager-accessors.
// Only the Miami fields consumed here are laid out.
//
// updateMap reads the touch screen singleton directly and divides the pinch
// distance by the application screen scale factors. The STLport list with
// GameAllocator is modelled with only the inline operations used here.

extern "C" float acosf(float);
extern "C" double sqrt(double);

namespace glitch {
namespace core {
inline float squareroot(const float value)
{
    return static_cast<float>(sqrt(static_cast<double>(value)));
}

template<class T>
class vector2d {
public:
    vector2d(T nx, T ny) : X(nx), Y(ny) {}

    T X;
    T Y;
};

template<class T>
class vector3d {
public:
    vector3d() {}
    vector3d(T nx, T ny, T nz) : X(nx), Y(ny), Z(nz) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    T dotProduct(const vector3d<T>& other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    T getLength() const { return squareroot(X * X + Y * Y + Z * Z); }

    T X;
    T Y;
    T Z;
};

template<class T>
inline const T& min_(const T& a, const T& b)
{
    return a < b ? a : b;
}

template<class T>
inline const T& max_(const T& a, const T& b)
{
    return a < b ? b : a;
}

template<class T>
inline T clamp(const T& value, const T& low, const T& high)
{
    return min_(max_(value, low), high);
}
}

// Shared header static; its dynamic initialisation is the TU's static initializer.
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

extern "C" float sqrtf(float value);
void* CustomAlloc(unsigned int size);
void CustomFree(void* pointer, int hint);

template <class T>
class GameAllocator {
};

namespace std {
struct _List_node_base {
    _List_node_base* _M_next;
    _List_node_base* _M_prev;
};

template <class T, class Allocator>
class list {
    struct Node : _List_node_base {
        T _M_data;
    };

public:
    list()
    {
        _M_node._M_next = &_M_node;
        _M_node._M_prev = &_M_node;
    }
    ~list() { clear(); }

    class const_iterator {
    public:
        const_iterator(const _List_node_base* node) : _M_node(node) {}
        const T& operator*() const { return static_cast<const Node*>(_M_node)->_M_data; }
        const_iterator& operator++()
        {
            _M_node = _M_node->_M_next;
            return *this;
        }
        bool operator!=(const const_iterator& other) const { return _M_node != other._M_node; }

    private:
        const _List_node_base* _M_node;
    };

    const_iterator begin() const { return const_iterator(_M_node._M_next); }
    const_iterator end() const { return const_iterator(&_M_node); }

    unsigned int size() const
    {
        int count = 0;
        const_iterator first = begin();
        const const_iterator last = end();
        while (first != last) {
            ++first;
            ++count;
        }
        return count;
    }

    T& front() { return static_cast<Node*>(_M_node._M_next)->_M_data; }
    T& back() { return static_cast<Node*>(_M_node._M_prev)->_M_data; }
    const T& front() const { return static_cast<const Node*>(_M_node._M_next)->_M_data; }
    const T& back() const { return static_cast<const Node*>(_M_node._M_prev)->_M_data; }

    void push_back(const T& value)
    {
        _List_node_base* position = &_M_node;
        Node* node = static_cast<Node*>(CustomAlloc(sizeof(Node)));
        node->_M_data = value;
        _List_node_base* previous = position->_M_prev;
        node->_M_next = position;
        node->_M_prev = previous;
        previous->_M_next = node;
        position->_M_prev = node;
    }

    void clear()
    {
        Node* current = static_cast<Node*>(_M_node._M_next);
        while (current != &_M_node) {
            Node* node = current;
            current = static_cast<Node*>(current->_M_next);
            CustomFree(node, 0);
        }
        _M_node._M_next = &_M_node;
        _M_node._M_prev = &_M_node;
    }

private:
    _List_node_base _M_node;
};
}

template <class T>
struct Point2D {
    virtual ~Point2D() {}

    T x;
    T y;
};

typedef std::list<long, GameAllocator<long> > TouchIDList;
typedef std::list<Point2D<short>*, GameAllocator<Point2D<short>*> > MapPointList;

class TouchScreenBase {
public:
    virtual ~TouchScreenBase();
    virtual void update(double elapsed);
    virtual short getLeftBound() const = 0;
    virtual short getRightBound() const = 0;
    virtual short getTopBound() const = 0;
    virtual short getBottomBound() const = 0;
    virtual void getDimension0();
    virtual void getDimension1();
    virtual void touchBegan();
    virtual void touchMoved();
    virtual void touchEnded();
    virtual void touchCancelled();
    virtual void isRegionPressed();
    virtual void getTouchIDInitiatedInRegion();
    virtual void getTouchIDInRegion();
    virtual Point2D<short>* getTouchPoint(long id);      // +0x40
    virtual Point2D<short>* getFirstTouchPoint(long id); // +0x44
    virtual int getNumPoints(long id) const;
    virtual void getTouchDisplacement();
    virtual int getSwipeDirection(long id) const;
    virtual TouchIDList getTouchIDList() const;          // +0x54

    static TouchScreenBase* s_touchScreenBase;
};

class Application {
public:
    static Application* GetInstance();
    void GetScreenDimensions(int& width, int& height) const;
    void GetScreenScaleFactors(float& x, float& y) const;
};

class TargetMarker {
public:
    static TargetMarker* getInstance();

    void draw() const;

    unsigned char unknown0[12];
    float angle;  // +12
    union {
        bool enabled; // +16
        bool visible; // updateMarkers' name for it
    };
    int x;        // +20
    int y;        // +24
};

struct MapTexture {
    unsigned char unknown0[36];
    int width;  // +36
    int height; // +40
};

struct ScaledSize {
    int width;
    int height;
};

class Map {
public:
    static Map* getInstance();
    static int s_iPadOffSet;

    void getScaledSize(ScaledSize& size) const
    {
        const MapTexture* image = texture;
        const float imageWidth = image->width;
        const int imageHeight = image->height;
        const float inverse = 1.0f / scale;
        size.width = static_cast<int>(imageWidth * inverse);
        size.height = static_cast<int>(inverse * imageHeight);
    }

    MapTexture* texture; // +0
    float rotation;      // +4
    float scale;         // +8
    float offsetX;       // +12
    float offsetY;       // +16
    int screenX;         // +20
    int screenY;         // +24
    int left;            // +28
    int top;             // +32
    int right;           // +36
    int bottom;          // +40
    float minX;          // +44
    float minY;          // +48
    float maxX;          // +52
    float maxY;          // +56
};

class Positioned {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void unknown8();
    virtual void unknown9();
    virtual void unknown10();
    virtual void unknown11();
    virtual void unknown12();
    virtual void unknown13();
    virtual void unknown14();
    virtual void unknown15();
    virtual void unknown16();
    virtual void unknown17();
    virtual void unknown18();
    virtual void unknown19();
    virtual void unknown20();
    virtual void unknown21();
    virtual void unknown22();
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual void unknown24();
    virtual void unknown25();
    virtual glitch::core::vector3d<float> GetFront() const;
};

class Vehicle : public Positioned {
};

class PlayerBase {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void unknown8();
    virtual void unknown9();
    virtual void unknown10();
    virtual void unknown11();
    virtual void unknown12();
    virtual void unknown13();
    virtual void unknown14();
    virtual void unknown15();
    virtual void unknown16();
    virtual Vehicle* getVehicle();
};

class Player : public PlayerBase, public Positioned {
public:
    static Player* s_player;
};

// A level object as the map draws it.
class LevelObject {
public:
    static signed char s_type[];

    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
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
    virtual glitch::core::vector3d<float> GetPosition() const;  // +92

    unsigned char unknown4[12];
    void* driver;              // +16
    unsigned char unknown20[16];
    unsigned char typeIndex;   // +36
    unsigned char unknown37[43];
    int itemType;              // +80
};

class Shop : public LevelObject {
public:
    bool unlocked() const;
};

class Item : public LevelObject {
public:
    bool unlocked() const;
};

class GameObjectManager {
public:
    static bool isVehicle(const LevelObject* object);
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();

    void* unknown0;
    int wantedLevel;  // +4
};

class AnimObject {
public:
    void SetPosition(float x, float y, float z);
    void UpdateFrame(float elapsed);
    void Draw();
};

// An object shown on the map, its icon and whether the icon is animated.
struct TrackedObject {
    TrackedObject(LevelObject* object, AnimObject* icon, bool animated)
        : object(object), icon(icon), animated(animated) {}

    LevelObject* object;
    AnimObject* icon;
    bool animated;
};

// The minimap's list, with the STLport iterator view of ../hud/MiniMap.cpp.
namespace stlp_priv {

struct _List_node_base {
    _List_node_base* _M_next;
    _List_node_base* _M_prev;
};

template<class T> struct _List_node : _List_node_base {
    T _M_data;
};

} // namespace stlp_priv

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

// The list above has only the operations of updateMap; this one is walked with iterators.
template<> class list<TrackedObject, GameAllocator<TrackedObject> > {
    typedef TrackedObject T;
    typedef stlp_priv::_List_node_base NodeBase;

public:
    typedef _List_iterator<T, _Nonconst_traits<T> > iterator;
    typedef _List_iterator<T, _Const_traits<T> > const_iterator;

    iterator begin() { return iterator(_M_node._M_next); }
    iterator end() { return iterator(&_M_node); }

private:
    NodeBase _M_node;
};

} // namespace std

typedef std::list<TrackedObject, GameAllocator<TrackedObject> > TrackedObjectList;

struct MiniMap {
    unsigned char unknown0[92];
    TrackedObjectList trackedObjects;  // +92
};

class CHudManager {
public:
    static CHudManager* s_hudManager;

    unsigned char unknown0[156];
    MiniMap* minimap;  // +156
};

class MenuManager {
public:
    int getMapMode() const;
    void cleanupMap();
    void initMap();
    void _drawMap() const;
    void updateMarkers(int elapsed);
    // Whether a point of the scaled map lies in the visible window. _drawMap needs one joined
    // test per corner; the split and the two helper names are inferred.
    bool isInWindow(int x, int y) const { return isPastTopLeft(x, y) && isBeforeBottomRight(x, y); }
    bool isPastTopLeft(int x, int y) const { return x >= left && y >= top; }
    bool isBeforeBottomRight(int x, int y) const { return x <= right && y <= bottom; }
    void updateMap();

private:
    // updateMap reads the mode through an inline accessor (the operand order of its
    // compare shows it); the exported getMapMode is a separate out-of-line function.
    int currentMapMode() const { return mapMode; }
    void _positionMapOnPoint(glitch::core::vector2d<float>& point);
    void _scrollMap(const MapPointList& points);
    void _zoomMap(const MapPointList& points);

    // initMap uses its own names for three of the fields.
    int unknown0;
    union {
        int width;        // +4
        int mapWidth;
    };
    union {
        int height;       // +8
        int mapHeight;
    };
    int left;             // +12
    int top;              // +16
    int right;            // +20
    int bottom;           // +24
    union {
        int offsetX;      // +28
        int mapPanel;
    };
    float zoom;           // +32
    float maximumZoom;    // +36
    float minimumZoom;    // +40
    unsigned char unknown44[4];
    int previousX;        // +48
    int previousY;        // +52
    int previousDistance; // +56
    int mapMode;          // +60
    float zoomStep;       // +64
};

int MenuManager::getMapMode() const
{
    return mapMode;
}

// Centres the window on a world position, clamps it to the map plus the margins
// and copies it to the Map with the zoom reset.
void MenuManager::_positionMapOnPoint(glitch::core::vector2d<float>& point)
{
    Application* application = Application::GetInstance();
    float scaleX = 0;
    float scaleY = 0;
    application->GetScreenScaleFactors(scaleX, scaleY);
    int marginX = width / 3;
    float textureHeight;
    int marginY = height / 8;

    Map* map = Map::getInstance();
    float minX = map->minX;
    float minY = map->minY;
    float rangeX = map->maxX;
    float rangeY = map->maxY;
    rangeX -= minX;
    rangeY -= minY;
    float positionX = (point.X - minX) / rangeX;
    float positionY = (-point.Y - minY) / rangeY;

    const MapTexture* texture = Map::getInstance()->texture;
    float textureWidth = texture->width;
    int x = static_cast<int>(positionX * textureWidth);
    textureHeight = texture->height;
    int y = static_cast<int>(positionY * textureHeight);

    float viewWidth = width;
    float factorX = scaleX;
    positionX = x;
    float halfWidth = viewWidth / (factorX * -2.0f);
    positionX += halfWidth;
    x = static_cast<int>(positionX);
    float viewHeight = height;
    float factorY = scaleY;
    positionY = y;
    float halfHeight = viewHeight / (factorY * -2.0f);
    positionY += halfHeight;
    y = static_cast<int>(positionY);

    if (x < -marginX) {
        x = -marginX;
    } else {
        float extra = (factorX - 1.0f) * 480.0f;
        textureWidth += extra;
        float slack = marginX / 3;
        if (x + width > textureWidth + slack) {
            float limit = textureWidth - viewWidth;
            x = static_cast<int>(slack + limit);
        }
    }
    if (y >= -marginY) {
        float extra = (factorY - 1.0f) * 320.0f;
        textureHeight += extra;
        float slack = marginY;
        if (y + height > textureHeight + slack) {
            float limit = textureHeight - viewHeight;
            y = static_cast<int>(slack + limit);
        }
    } else {
        y = -marginY;
    }

    left = x;
    top = y;
    right = x + width;
    bottom = y + height;
    zoom = 1.0f;
    Map::getInstance()->scale = zoom;
    map = Map::getInstance();
    map->offsetX = 0;
    map->offsetY = 0;
    map = Map::getInstance();
    map->left = left;
    map->top = top;
    map->right = right;
    map->bottom = bottom;
}

// Turns the change in pinch distance into a clamped zoom step. When the zoom
// changes, the window keeps its centre while the map is rescaled, is clamped to
// the scaled map plus the margins, and is copied to the Map.
void MenuManager::_zoomMap(const MapPointList& points)
{
    Application* application = Application::GetInstance();
    float scaleX = 0;
    float scaleY = 0;
    application->GetScreenScaleFactors(scaleX, scaleY);
    int marginX = width / 3;
    int marginY = height / 8;
    const Point2D<short>* first = points.front();
    const Point2D<short>* last = points.back();
    float x = static_cast<float>(first->x - last->x);
    float y = static_cast<float>(first->y - last->y);
    y /= scaleY;
    x /= scaleX;
    int distance = static_cast<int>(sqrtf(x * x + y * y));
    int delta = distance - previousDistance;
    if (delta < 0)
        delta = -delta;
    float oldZoom = zoom;
    if (distance < previousDistance) {
        zoom += delta * zoomStep;
        if (zoom >= maximumZoom)
            zoom = maximumZoom;
    } else if (distance > previousDistance) {
        zoom -= delta * zoomStep;
        if (zoom <= minimumZoom)
            zoom = minimumZoom;
    }
    previousDistance = distance;
    if (zoom != oldZoom) {
        const MapTexture* texture = Map::getInstance()->texture;
        float extraX = (scaleX - 1.0f) * 480.0f;
        float extraY = (scaleY - 1.0f) * 320.0f;
        int viewY = static_cast<int>(top + height / 2 + extraY * -0.5f);
        int viewX = static_cast<int>(left + width / 2 + extraX * -0.5f);
        float sourceWidth = static_cast<float>(texture->width);
        float textureWidth = extraX + sourceWidth;
        float oldInverse = 1.0f / oldZoom;
        float sourceHeight = static_cast<float>(texture->height);
        float textureHeight = extraY + sourceHeight;
        float inverse = 1.0f / zoom;
        int scaledWidth = static_cast<int>(textureWidth * inverse);
        int scaledHeight = static_cast<int>(textureHeight * inverse);
        float mapWidth = static_cast<float>(scaledWidth);
        float mapHeight = static_cast<float>(scaledHeight);
        float ratioY = viewY / (oldInverse * textureHeight);
        float ratioX = viewX / (textureWidth * oldInverse);
        int centerY = static_cast<int>(mapHeight * ratioY);
        int centerX = static_cast<int>(mapWidth * ratioX);
        left = static_cast<int>(centerX - width / 2 + extraX * 0.5f);
        top = static_cast<int>(centerY - height / 2 + extraY * 0.5f);
        right = left + width;
        bottom = top + height;
        if (left <= -marginX) {
            left = -marginX;
            right = width - marginX;
        } else if (right >= static_cast<int>(textureWidth * (1.0f / zoom)) + (scaleX - 1.0f) * 480.0f + marginX / 3) {
            left = static_cast<int>(scaledWidth - width + (scaleX - 1.0f) * 480.0f + marginX / 3);
            right = static_cast<int>(scaledWidth + (scaleX - 1.0f) * 480.0f + marginX / 3);
        }
        if (top <= -marginY) {
            top = -marginY;
            bottom = height - marginY;
        } else if (bottom >= scaledHeight + (scaleY - 1.0f) * 320.0f + marginY) {
            top = static_cast<int>(scaledHeight - height + (scaleY - 1.0f) * 320.0f + marginY);
            bottom = static_cast<int>(scaledHeight + (scaleY - 1.0f) * 320.0f + marginY);
        }
        Map* map = Map::getInstance();
        map->left = left;
        map->top = top;
        map->right = right;
        map->bottom = bottom;
    }
    Map::getInstance()->scale = zoom;
}

// Draws the icon of every shown object inside the window, then the target marker. The icons move
// left by the scaled iPad offset.
void MenuManager::_drawMap() const
{
    Application* application = Application::GetInstance();
    float scaleX = 0;
    float scaleY = 0;
    application->GetScreenScaleFactors(scaleX, scaleY);
    const Map* map = Map::getInstance();
    const float minX = map->minX;
    const float minY = map->minY;
    const float maxX = map->maxX;
    const float maxY = map->maxY;
    ScaledSize size;
    Map::getInstance()->getScaledSize(size);

    MiniMap* minimap = CHudManager::s_hudManager->minimap;
    for (TrackedObjectList::iterator it = minimap->trackedObjects.begin();
         it != minimap->trackedObjects.end(); ++it) {
        LevelObject* object = (*it).object;
        switch (LevelObject::s_type[object->typeIndex]) {
        case 21:
            if (!static_cast<Shop*>(object)->unlocked())
                continue;
            break;
        case 24:
            if (object->itemType == 5) {
                if (WantedLevelManager::getInstance()->wantedLevel <= 0)
                    continue;
                if (!static_cast<Item*>(object)->unlocked())
                    continue;
            }
            break;
        }
        if (!object->driver && GameObjectManager::isVehicle(object))
            continue;

        const glitch::core::vector3d<float> position = object->GetPosition();
        const float positionY = position.Y;
        const int x = static_cast<int>(size.width * ((position.X - minX) / (maxX - minX)));
        const int y = static_cast<int>(size.height * ((-positionY - minY) / (maxY - minY)));
        if (isInWindow(x, y)) {
            AnimObject* icon = (*it).icon;
            icon->SetPosition(offsetX - left + x - Map::s_iPadOffSet / scaleX, y - top, 0);
            if (LevelObject::s_type[object->typeIndex] != 22)
                icon->Draw();
        }
    }

    TargetMarker* target = TargetMarker::getInstance();
    target->x = static_cast<int>(target->x - Map::s_iPadOffSet / scaleX);
    TargetMarker::getInstance()->draw();
}

void MenuManager::cleanupMap() { TargetMarker::getInstance()->enabled = true; }

// Fits the map to the screen, centres it on the player or the player's vehicle and turns the
// target marker to the direction they face.
void MenuManager::initMap()
{
    int height, width;
    Application::GetInstance()->GetScreenDimensions(width, height);
    mapWidth = width;
    mapHeight = height;
    mapPanel = 0;
    maximumZoom = static_cast<float>(Map::getInstance()->texture->width) / 480.0f;
    Map::getInstance()->rotation = 0.0f;
    int panel = mapPanel;
    Map* map = Map::getInstance();
    map->screenX = panel;
    map->screenY = 0;

    Player* player = Player::s_player;
    glitch::core::vector3d<float> position = player->GetPosition();
    Vehicle* vehicle = player->getVehicle();
    if (vehicle)
        position = vehicle->GetPosition();
    glitch::core::vector2d<float> point(position.X, position.Y);
    _positionMapOnPoint(point);

    glitch::core::vector3d<float> front = player->GetFront();
    if (vehicle)
        front = vehicle->GetFront();
    float dot = front.dotProduct(glitch::core::vector3d<float>(0.0f, 1.0f, 0.0f));
    dot /= front.getLength();
    const float cosine = dot;
    float angle = acosf(glitch::core::clamp(cosine, -1.0f, 1.0f));
    if (!(front.X > 0.0f))
        angle = -angle;
    TargetMarker::getInstance()->angle = angle;
}

// Puts the target marker at the map position of the player or the player's vehicle, hides it
// when that is outside the window, and advances the animated icons of the minimap.
void MenuManager::updateMarkers(int elapsed)
{
    Player* player = Player::s_player;
    glitch::core::vector3d<float> position = player->GetPosition();
    if (Positioned* vehicle = player->getVehicle())
        position = vehicle->GetPosition();

    const Map* map = Map::getInstance();
    const float minX = map->minX;
    const float minY = map->minY;
    float rangeX = map->maxX;
    float rangeY = map->maxY;
    rangeX -= minX;
    rangeY -= minY;
    const float relativeX = (position.X - minX) / rangeX;
    const float relativeY = (-position.Y - minY) / rangeY;
    ScaledSize size;
    Map::getInstance()->getScaledSize(size);
    const int x = static_cast<int>(size.width * relativeX);
    const int y = static_cast<int>(size.height * relativeY);
    if (isInWindow(x, y)) {
        const int markerX = offsetX - left + x;
        const int markerY = y - top;
        TargetMarker* target = TargetMarker::getInstance();
        target->x = markerX;
        target->y = markerY;
        TargetMarker::getInstance()->visible = true;
    } else {
        TargetMarker::getInstance()->visible = false;
    }

    MiniMap* minimap = CHudManager::s_hudManager->minimap;
    TrackedObjectList::iterator it = minimap->trackedObjects.begin();
    while (it != minimap->trackedObjects.end()) {
        if (!(*it).animated) {
            ++it;
            continue;
        }
        (*it).icon->UpdateFrame(elapsed);
        ++it;
    }
}

// Moves the window by the drag since the last touch point, clamps it to the
// scaled map plus the margins and copies it to the Map.
void MenuManager::_scrollMap(const MapPointList& points)
{
    Application* application = Application::GetInstance();
    float scaleX = 0;
    float scaleY = 0;
    application->GetScreenScaleFactors(scaleX, scaleY);
    int marginX = width / 3;
    int marginY = height / 8;
    const Point2D<short>* point = points.front();
    int y, x;
    x = point->x;
    y = point->y;
    int dx = static_cast<int>((previousX - x) / scaleX);
    int dy = static_cast<int>((previousY - y) / scaleY);
    Map* map = Map::getInstance();
    const MapTexture* texture = map->texture;
    int textureHeight = texture->height;
    int textureWidth = texture->width;
    int scaledWidth = static_cast<int>(textureWidth * (1.0f / map->scale));
    int scaledHeight = static_cast<int>(textureHeight * (1.0f / map->scale));
    left += dx;
    right += dx;
    top += dy;
    bottom += dy;
    if (left + dx <= -marginX) {
        left = -marginX;
        right = width - marginX;
    } else if (right + dx >= scaledWidth + (scaleX - 1.0f) * 480.0f + marginX / 3) {
        left = static_cast<int>(scaledWidth + (scaleX - 1.0f) * 480.0f - width + marginX / 3);
        right = static_cast<int>(scaledWidth + (scaleX - 1.0f) * 480.0f + marginX / 3);
    }
    if (top + dy <= -marginY) {
        top = -marginY;
        bottom = height - marginY;
    } else if (bottom + dy >= scaledHeight + (scaleY - 1.0f) * 320.0f + marginY) {
        top = static_cast<int>(scaledHeight + (scaleY - 1.0f) * 320.0f - height + marginY);
        bottom = static_cast<int>(scaledHeight + (scaleY - 1.0f) * 320.0f + marginY);
    }
    map = Map::getInstance();
    map->left = left;
    map->top = top;
    map->right = right;
    map->bottom = bottom;
    previousX = x;
    previousY = y;
}

void MenuManager::updateMap()
{
    Application* application = Application::GetInstance();
    float scaleX = 0;
    float scaleY = 0;
    application->GetScreenScaleFactors(scaleX, scaleY);
    TouchScreenBase* touch = TouchScreenBase::s_touchScreenBase;
    const TouchIDList ids = touch->getTouchIDList();
    MapPointList points;
    for (TouchIDList::const_iterator i = ids.begin(); i != ids.end(); ++i) {
        Point2D<short>* first = touch->getFirstTouchPoint(*i);
        if (first->x > offsetX && first->x < offsetX + width
            && first->y > 0 && first->y < height)
            points.push_back(touch->getTouchPoint(*i));
    }
    if (static_cast<int>(points.size()) != currentMapMode()) {
        mapMode = points.size();
        if (mapMode == 1) {
            Point2D<short>* point = points.front();
            int x = point->x;
            int y = point->y;
            previousX = x;
            previousY = y;
        } else if (mapMode == 2) {
            Point2D<short>* first = points.front();
            Point2D<short>* last = points.back();
            float x = static_cast<float>(first->x - last->x);
            float y = static_cast<float>(first->y - last->y);
            y /= scaleY;
            x /= scaleX;
            previousDistance = static_cast<int>(sqrtf(x * x + y * y));
        }
    } else {
        if (mapMode == 1)
            _scrollMap(points);
        else if (mapMode == 2)
            _zoomMap(points);
    }
}
