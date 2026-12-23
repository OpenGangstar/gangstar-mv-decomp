// Inactive research source: see MenuManagerPositionMap.md. Earns no credit.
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
struct vector2d {
    T X;
    T Y;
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

    unsigned char unobserved0[16];
    bool enabled; // +16
};

struct MapTexture {
    unsigned char unknown0[36];
    int width;  // +36
    int height; // +40
};

class Map {
public:
    static Map* getInstance();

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

class MenuManager {
public:
    int getMapMode() const;
    void cleanupMap();
    void updateMap();

private:
    // updateMap reads the mode through an inline accessor (the operand order of its
    // compare shows it); the exported getMapMode is a separate out-of-line function.
    int currentMapMode() const { return mapMode; }
    void _positionMapOnPoint(glitch::core::vector2d<float>& point);
    void _scrollMap(const MapPointList& points);
    void _zoomMap(const MapPointList& points);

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

// Centres the window on a world position, clamps it to the map plus the margins
// and copies it to the Map with the zoom reset.
void MenuManager::_positionMapOnPoint(glitch::core::vector2d<float>& point)
{
    Application* application = Application::GetInstance();
    float scaleX = 0;
    float scaleY = 0;
    application->GetScreenScaleFactors(scaleX, scaleY);
    int marginX = width / 3;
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
    float textureHeight = texture->height;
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
