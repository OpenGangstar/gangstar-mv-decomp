// Inactive research source: see MenuManagerZoomMap.md. Earns no credit.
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
    unsigned char unknown12[16];
    int left;            // +28
    int top;             // +32
    int right;           // +36
    int bottom;          // +40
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
        int viewY = static_cast<int>(top + height / 2 + extraY * -0.5f);
        int viewX = static_cast<int>(left + width / 2 + extraX * -0.5f);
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
