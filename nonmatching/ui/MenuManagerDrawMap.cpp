// Inactive research source: see MenuManagerDrawMap.md. Earns no credit.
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

extern "C" float sqrtf(float value);
void* CustomAlloc(unsigned int size);
void CustomFree(void* pointer, int hint);

template <class T>
class GameAllocator {
};

namespace glitch {
namespace core {
template <class T>
struct vector3d {
    T X;
    T Y;
    T Z;
};
}  // namespace core
}  // namespace glitch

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
    void GetScreenScaleFactors(float& x, float& y) const;
};

class TargetMarker {
public:
    static TargetMarker* getInstance();

    void draw() const;

    unsigned char unobserved0[16];
    bool enabled; // +16
    int x;        // +20
};

struct MapTexture {
    unsigned char unknown0[36];
    int width;  // +36
    int height; // +40
};

class Map {
public:
    static Map* getInstance();
    static int s_iPadOffSet;

    void getScaledSize(int& width, int& height) const
    {
        width = static_cast<int>(texture->width * (1.0f / scale));
        height = static_cast<int>(texture->height * (1.0f / scale));
    }

    MapTexture* texture; // +0
    float rotation;      // +4
    float scale;         // +8
    unsigned char unknown12[16];
    int left;            // +28
    int top;             // +32
    int right;           // +36
    int bottom;          // +40
    float minX;          // +44
    float minY;          // +48
    float maxX;          // +52
    float maxY;          // +56
};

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
    void Draw();
};

// One object tracked by the MiniMap and its marker.
struct TrackedObject {
    LevelObject* object;
    AnimObject* marker;
};

// STLport list traits: an iterator has a user copy constructor and is compared
// with a const_iterator taken by value.
struct TrackedObjectTraits {
    typedef TrackedObject& reference;
    typedef TrackedObject* pointer;
};
struct ConstTrackedObjectTraits {
    typedef const TrackedObject& reference;
    typedef const TrackedObject* pointer;
};

class TrackedObjectList {
    struct Node : std::_List_node_base {
        TrackedObject data; // +8
    };

    template <class Traits>
    struct Iterator {
        typedef Iterator<TrackedObjectTraits> iterator;
        typedef Iterator<ConstTrackedObjectTraits> const_iterator;

        explicit Iterator(std::_List_node_base* node) : node(node) {}
        // Copy constructor of iterator, conversion from iterator for const_iterator.
        Iterator(const iterator& other) : node(other.node) {}
        typename Traits::reference operator*() const { return static_cast<Node*>(node)->data; }
        typename Traits::pointer operator->() const { return &**this; }
        Iterator& operator++()
        {
            node = node->_M_next;
            return *this;
        }
        bool operator==(const_iterator other) const { return node == other.node; }
        bool operator!=(const_iterator other) const { return node != other.node; }

        std::_List_node_base* node;
    };

public:
    typedef Iterator<TrackedObjectTraits> iterator;

    iterator begin() { return iterator(head._M_next); }
    iterator end() { return iterator(&head); }

private:
    std::_List_node_base head;
};

struct MiniMap {
    unsigned char unknown0[92];
    TrackedObjectList trackedObjects; // +92
};

class CHudManager {
public:
    static CHudManager* s_hudManager;

    unsigned char unknown0[156];
    MiniMap* minimap; // +156
};

class MenuManager {
public:
    int getMapMode() const;
    void cleanupMap();
    void updateMap();

private:
    // updateMap reads the mode through an inline accessor (the operand order of its
    // compare shows it); the exported getMapMode is a separate out-of-line function.
    int currentMapMode() const { return mapMode; }
    void _scrollMap(const MapPointList& points);
    void _zoomMap(const MapPointList& points);
    void _drawMap() const;

    int unknown0;
    int width;            // +4
    int height;           // +8
    int left;             // +12
    int top;              // +16
    int right;            // +20
    int bottom;           // +24
    int offsetX;          // +28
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

// Draws the marker of every tracked object inside the window, except locked
// shops, unavailable wanted-level items and empty vehicles, then the target
// marker. Markers move left by the scaled iPad offset.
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
    int mapWidth;
    int mapHeight;
    Map::getInstance()->getScaledSize(mapWidth, mapHeight);

    MiniMap* minimap = CHudManager::s_hudManager->minimap;
    for (TrackedObjectList::iterator it = minimap->trackedObjects.begin();
         it != minimap->trackedObjects.end(); ++it) {
        LevelObject* object = it->object;
        switch (LevelObject::s_type[object->typeIndex]) {
        case 21:
            if (!static_cast<Shop*>(object)->unlocked())
                continue;
            break;
        case 24:
            if (object->itemType == 5
                && (WantedLevelManager::getInstance()->wantedLevel <= 0
                    || !static_cast<Item*>(object)->unlocked()))
                continue;
            break;
        }
        if (!object->driver && GameObjectManager::isVehicle(object))
            continue;

        const glitch::core::vector3d<float> position = object->GetPosition();
        const float positionY = position.Y;
        const int x = static_cast<int>(mapWidth * ((position.X - minX) / (maxX - minX)));
        const int y = static_cast<int>(mapHeight * ((-positionY - minY) / (maxY - minY)));
        if (__builtin_expect(left <= x && top <= y && right >= x && bottom >= y, 1)) {
            AnimObject* marker = it->marker;
            marker->SetPosition(offsetX - left + x - Map::s_iPadOffSet / scaleX, y - top, 0);
            if (LevelObject::s_type[object->typeIndex] != 22)
                marker->Draw();
        }
    }

    TargetMarker* target = TargetMarker::getInstance();
    target->x = static_cast<int>(target->x - Map::s_iPadOffSet / scaleX);
    TargetMarker::getInstance()->draw();
}
