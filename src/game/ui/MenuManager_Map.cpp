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

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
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

int MenuManager::getMapMode() const
{
    return mapMode;
}

void MenuManager::cleanupMap() { TargetMarker::getInstance()->enabled = true; }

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
