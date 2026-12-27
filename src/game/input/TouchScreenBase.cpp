// TouchScreenBase.cpp: one source for the retail translation unit TouchScreenBase.cpp
// (STT_FILE #16087), verified in miami_tu_v1. It merges the bodies of the former
// per-function units (TouchScreenBaseAccessors.cpp ... TouchScreenTouchIDList.cpp and
// the TouchScreenBase/TouchScreenGlf parts of TouchScreenStructors.cpp and
// TouchScreenPlatformForwarders.cpp) on one class view. Functions appear in retail
// address order.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/TouchScreenBase.{h,cpp}, src/game/core/Point2D.h and
// src/game/core/Rct.h. MIT notice retained in ../rendering/WCH-LICENSE.txt.
// TouchScreenGlf, the Miami getTouchIDList(long*, unsigned int) overload and
// the Miami field placement are reconstructed from Miami retail assembly.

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

namespace glitch {
namespace core {
template <class T>
struct vector2d {
    vector2d(T x, T y) : X(x), Y(y) {}
    // Comparing both coordinates in one call decides the registers of the region queries.
    bool operator<=(const vector2d<T>& other) const { return X <= other.X && Y <= other.Y; }
    bool operator>=(const vector2d<T>& other) const { return X >= other.X && Y >= other.Y; }
    T X;
    T Y;
};

template <class T>
class rect {
public:
    bool isPointInside(const vector2d<T>& pos) const
    {
        return UpperLeftCorner <= pos && LowerRightCorner >= pos;
    }

    vector2d<T> UpperLeftCorner;  // +0
    vector2d<T> LowerRightCorner; // +8
};
}
}  // namespace glitch

// Point2D<short> and IUpdatable are emitted by other translation units: retail
// loads both vtables through the GOT.
template <class T>
struct Point2D {
    Point2D(T x = 0, T y = 0) : x(x), y(y) {}
    virtual ~Point2D() {}

    T x;
    T y;
};

extern template struct Point2D<short>;

class IUpdatable {
public:
    virtual ~IUpdatable();
    virtual void update(double) = 0;
};

inline IUpdatable::~IUpdatable() {}

namespace rct_detail {

template <class T>
inline const T& minimum(const T& first, const T& second)
{
    return second < first ? second : first;
}

template <class T>
inline const T& maximum(const T& first, const T& second)
{
    return first < second ? second : first;
}

}  // namespace rct_detail

template <class Coordinate>
struct Rct {
    Rct(Coordinate left, Coordinate top, Coordinate right, Coordinate bottom)
        : left(left), top(top), right(right), bottom(bottom)
    {
        _validate();
    }
    virtual ~Rct() {}

    void _validate()
    {
        const Coordinate orderedLeft = rct_detail::minimum(left, right);
        const Coordinate orderedRight = rct_detail::maximum(left, right);
        const Coordinate orderedTop = rct_detail::minimum(top, bottom);
        const Coordinate orderedBottom = rct_detail::maximum(top, bottom);
        left = orderedLeft;
        top = orderedTop;
        right = orderedRight;
        bottom = orderedBottom;
    }

    Coordinate left;
    Coordinate top;
    Coordinate right;
    Coordinate bottom;
};

// STLport list reduced to the inline push_back and sort entry points.
void* CustomAlloc(unsigned int size);

template <class T>
class GameAllocator {
public:
    T* allocate(unsigned int count) { return static_cast<T*>(CustomAlloc(count * sizeof(T))); }
};

namespace std {

template <class RandomAccessIterator>
void sort(RandomAccessIterator first, RandomAccessIterator last);

template <class T>
struct less {
};

template <class T, class Allocator>
class list;

}  // namespace std

namespace stlp_priv {
template <class T, class Allocator, class Compare>
void _S_sort(std::list<T, Allocator>& list, Compare compare);
}

namespace std {

template <class T, class Allocator>
class list {
    struct node_base {
        node_base* next;
        node_base* prev;
    };
    struct node : node_base {
        T data;
    };

public:
    list()
    {
        header.next = &header;
        header.prev = &header;
    }

    void push_back(const T& value)
    {
        node* created = GameAllocator<node>().allocate(1);
        created->data = value;
        node_base* last = header.prev;
        created->next = &header;
        created->prev = last;
        last->next = created;
        header.prev = created;
    }

    void sort() { stlp_priv::_S_sort(*this, less<T>()); }

private:
    node_base header;
};

}  // namespace std

typedef std::list<long, GameAllocator<long> > TouchIDList;

namespace glf {

class TouchPad {
public:
    struct TpEvent {
        int type;
        short x;
        short y;
    };

    long Uid() const;
    bool ConsumeEvent(TpEvent& event);

private:
    unsigned char unobserved0[500];
};

class Gamepad {
public:
    TouchPad& GetTouchPad(unsigned int index)
    {
        if (index >= m_touchPadCount)
            index = m_touchPadCount;
        return m_touchPads[index];
    }

    unsigned int GetTouchPadCount() const { return m_touchPadCount; }

    unsigned char unobserved0[28];
    unsigned int m_touchPadCount;  // +28
    TouchPad* m_touchPads;         // +32
};

class InputManager {
public:
    Gamepad* GetGamepad(unsigned int index);
};

}  // namespace glf

class TouchScreenBase : public IUpdatable {
public:
    TouchScreenBase();
    virtual ~TouchScreenBase();
    virtual void update(double elapsed);
    virtual short getLeftBound() const = 0;
    virtual short getRightBound() const = 0;
    virtual short getTopBound() const = 0;
    virtual short getBottomBound() const = 0;
    virtual Rct<short> getDimension() const;
    virtual void getDimension(Rct<short>& result) const;
    virtual void touchBegan(const Point2D<short>& point, long id);
    virtual void touchMoved(const Point2D<short>& point, long id);
    virtual void touchEnded(const Point2D<short>& point, long id);
    virtual void touchCancelled(const Point2D<short>& point, long id);
    virtual bool isRegionPressed(const glitch::core::rect<float>& region) const;
    virtual long getTouchIDInitiatedInRegion(const glitch::core::rect<float>& region) const;
    virtual long getTouchIDInRegion(const glitch::core::rect<float>& region) const;
    virtual Point2D<short>* getTouchPoint(long id);
    virtual Point2D<short>* getFirstTouchPoint(long id);
    virtual int getNumPoints(long id) const;
    virtual Point2D<short> getTouchDisplacement(long id) const;
    virtual int getSwipeDirection(long id) const;
    virtual TouchIDList getTouchIDList() const;

    void clear();
    void clearTouchPoint(long id);
    void enable();
    void disable();
    bool isEnabled() const;
    unsigned int getTouchIDList(long* ids, unsigned int capacity) const;
    static void ConvertCoord(Point2D<short>& point);

    static const double CLEAN_UP_DELAY;
    static TouchScreenBase* s_touchScreenBase;

protected:
    long getID(long externalId);

    struct _TouchPointInfo {
        _TouchPointInfo() : hasPoints(false), active(false) {}

        Point2D<short> first;     // +0
        Point2D<short> current;   // +8
        Point2D<short> previous;  // +16
        double lastTouchTime;     // +24
        bool hasPoints;           // +32
        int numPoints;            // +36
        int swipeDirection;       // +40
        bool active;              // +44
        long externalId;          // +48
        unsigned char unknown52[4];
    };

private:
    void _trace(const char* message) const;

protected:
    unsigned char unknown4[4];
    _TouchPointInfo points[8];  // +8
    double currentTime;         // +456
    bool enabled;               // +464
    int slotCount;              // +468
};

class TouchScreenGlf : public TouchScreenBase {
public:
    TouchScreenGlf(glf::InputManager& inputManager);
    virtual ~TouchScreenGlf();
    virtual void update(double elapsed);
    virtual short getLeftBound() const { return 0; }
    virtual short getRightBound() const { return 0; }
    virtual short getTopBound() const { return 0; }
    virtual short getBottomBound() const { return 0; }

private:
    glf::InputManager& inputManager;  // +472
};

const double TouchScreenBase::CLEAN_UP_DELAY = 0.5;
TouchScreenBase* TouchScreenBase::s_touchScreenBase = 0;

static const char beginMessage[] = "Finger pression detected";
static const char moveMessage[] = "Finger movement detected";
static const char releaseMessage[] = "Finger removal detected";
static const char cancelMessage[] = "INTERRUPTED";

TouchScreenBase::TouchScreenBase()
{
    enabled = true;
    slotCount = 0;
    currentTime = 0.0;
}

void TouchScreenBase::_trace(const char*) const
{
}

Rct<short> TouchScreenBase::getDimension() const
{
    return Rct<short>(getLeftBound(), getTopBound(), getRightBound(), getBottomBound());
}

void TouchScreenBase::getDimension(Rct<short>& result) const
{
    const short left = getLeftBound();
    const short top = getTopBound();
    const short right = getRightBound();
    const short bottom = getBottomBound();

    result.left = left;
    result.top = top;
    result.right = right;
    result.bottom = bottom;
}

void TouchScreenBase::clear()
{
    for (int i = 0; i < 8; ++i)
        points[i].active = false;
}

TouchScreenBase::~TouchScreenBase()
{
    clear();
}

void TouchScreenBase::clearTouchPoint(long id)
{
    points[id].active = false;
}

void TouchScreenBase::touchBegan(const Point2D<short>& point, long id)
{
    _trace(beginMessage);
    if (slotCount < id)
        slotCount = id + 1;

    _TouchPointInfo& slot = points[id];
    if (!slot.active) {
        Point2D<short> p(point);
        slot.first = p;
        slot.swipeDirection = 0;
        slot.numPoints = 1;
    }

    slot.previous = slot.current;
    slot.current = point;
    slot.hasPoints = true;
    slot.active = true;
    slot.lastTouchTime = currentTime;
}

void TouchScreenBase::touchMoved(const Point2D<short>& point, long id)
{
    _trace(moveMessage);
    _TouchPointInfo& slot = points[id];
    if (!slot.active)
        return;

    slot.previous = slot.current;
    slot.current = point;
    slot.lastTouchTime = currentTime;
    ++slot.numPoints;

    const short firstX = slot.first.x;
    const short currentX = slot.current.x;
    const int firstY = slot.first.y;
    const int currentY = slot.current.y;
    const int dx = firstX - currentX;
    const int dy = firstY - currentY;
    if (dx * dx + dy * dy >= 144 && slot.swipeDirection == 0) {
        if (firstX < currentX)
            slot.swipeDirection = 2;
        else
            slot.swipeDirection = 1;
    }
}

void TouchScreenBase::touchEnded(const Point2D<short>& point, long id)
{
    _trace(releaseMessage);
    touchCancelled(point, id);
}

void TouchScreenBase::touchCancelled(const Point2D<short>&, long id)
{
    _trace(cancelMessage);
    points[id].active = false;
    points[id].externalId = -1;
    if (slotCount - 1 == id)
        --slotCount;
}

// True if the touch point lies inside the region.
static inline bool containsTouchPoint(const glitch::core::rect<float>& region,
                                      const Point2D<short>& point)
{
    return region.isPointInside(glitch::core::vector2d<float>(point.x, point.y));
}

// True if an active touch is inside the region.
bool TouchScreenBase::isRegionPressed(const glitch::core::rect<float>& region) const
{
    for (int i = 0; i < slotCount; ++i) {
        const _TouchPointInfo& slot = points[i];
        if (containsTouchPoint(region, slot.current) && slot.hasPoints && slot.active)
            return true;
    }
    return false;
}

long TouchScreenBase::getTouchIDInitiatedInRegion(const glitch::core::rect<float>& region) const
{
    for (int i = 0; i < slotCount; ++i) {
        const _TouchPointInfo& slot = points[i];
        if (containsTouchPoint(region, slot.first) && slot.hasPoints && slot.active)
            return i;
    }
    return -1;
}

long TouchScreenBase::getTouchIDInRegion(const glitch::core::rect<float>& region) const
{
    for (int i = 0; i < slotCount; ++i) {
        const _TouchPointInfo& slot = points[i];
        if (containsTouchPoint(region, slot.current) && slot.hasPoints && slot.active)
            return i;
    }
    return -1;
}

Point2D<short>* TouchScreenBase::getTouchPoint(long id)
{
    if (points[id].active && points[id].hasPoints)
        return &points[id].current;
    return 0;
}

Point2D<short>* TouchScreenBase::getFirstTouchPoint(long id)
{
    if (points[id].active && points[id].hasPoints)
        return &points[id].first;
    return 0;
}

int TouchScreenBase::getNumPoints(long id) const
{
    int count = 0;
    if (points[id].active && points[id].hasPoints)
        count = points[id].numPoints;
    return count;
}

Point2D<short> TouchScreenBase::getTouchDisplacement(long id) const
{
    if (points[id].active && points[id].hasPoints) {
        const Point2D<short>& first = points[id].first;
        const Point2D<short>& current = points[id].current;
        const short currentX = current.x;
        if (first.x != currentX || first.y != current.y) {
            const Point2D<short>& previous = points[id].previous;
            return Point2D<short>(currentX - previous.x, current.y - previous.y);
        }
    }
    return Point2D<short>();
}

int TouchScreenBase::getSwipeDirection(long id) const
{
    if (points[id].active && points[id].hasPoints)
        return points[id].swipeDirection;
    return 0;
}

void TouchScreenBase::update(double elapsed)
{
    currentTime = elapsed;

    for (int i = 0; i < 8; ++i) {
        _TouchPointInfo& slot = points[i];
        if (!slot.hasPoints && slot.lastTouchTime + CLEAN_UP_DELAY < currentTime) {
            if (slot.active) {
                slot.active = false;
                slot.externalId = -1;
                if (slotCount == i)
                    slotCount = i - 1;
            }
        } else if (slot.active) {
            slotCount = i + 1;
        }
    }
}

long TouchScreenBase::getID(long externalId)
{
    long freeSlot = -1;
    long i = 0;
    for (; i < 8; ++i) {
        if (points[i].externalId == externalId)
            return i;
        if (!points[i].active && freeSlot == -1)
            freeSlot = i;
    }

    // A new external ID requires a free touch slot.
    points[freeSlot].externalId = externalId;
    return freeSlot;
}

void TouchScreenBase::enable()
{
    enabled = true;
}

void TouchScreenBase::disable()
{
    enabled = false;
}

bool TouchScreenBase::isEnabled() const
{
    return enabled;
}

TouchScreenGlf::TouchScreenGlf(glf::InputManager& inputManager) : inputManager(inputManager)
{
    s_touchScreenBase = this;
    slotCount = 0;
}

TouchScreenGlf::~TouchScreenGlf()
{
}

unsigned int TouchScreenBase::getTouchIDList(long* ids, unsigned int capacity) const
{
    unsigned int count = 0;
    for (int i = 0; i < 8; ++i) {
        if (points[i].active && count < capacity)
            ids[count++] = i;
    }
    std::sort(ids, ids + count);
    return count;
}

// The video driver view that ConvertCoord reads. The engine reports orientation 0 while an
// off-screen render target is bound (inlined the same way in CCommonGLDriver::setViewportImpl).
struct RenderTarget {
    unsigned char unobserved0[20];
    int left;    // +20
    int top;     // +24
    int right;   // +28
    int bottom;  // +32
};

struct VideoDriver {
    unsigned char unobserved0[200];
    RenderTarget** targetsBegin;  // +200
    RenderTarget** targetsEnd;    // +204
    unsigned char unobserved208[100];
    int orientation;  // +308

    unsigned int targetCount() const { return targetsEnd - targetsBegin; }
    RenderTarget* currentTarget() const { return targetsEnd[-1]; }
    int getOrientation() const { return targetCount() > 1 ? 0 : orientation; }
};

struct Device {
    unsigned char unobserved0[16];
    VideoDriver* driver;  // +16
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unobserved0[0x179bc];
    Device* device;  // +0x179bc
};

VideoDriver* GetVideoDriver();

static inline int viewportWidth()
{
    RenderTarget* target = Application::GetInstance()->device->driver->currentTarget();
    return target->right - target->left;
}

static inline int viewportHeight()
{
    RenderTarget* target = Application::GetInstance()->device->driver->currentTarget();
    return target->bottom - target->top;
}

// Rotates a touch from the panel's axes to those of the current screen orientation.
void TouchScreenBase::ConvertCoord(Point2D<short>& point)
{
    switch (GetVideoDriver()->getOrientation()) {
    case 1: {
        const short x = point.x;
        point.x = viewportWidth() - point.y;
        point.y = x;
        break;
    }
    case 2:
        point.x = viewportWidth() - point.x;
        point.y = viewportHeight() - point.y;
        break;
    case 3: {
        const short x = point.x;
        point.x = point.y;
        point.y = viewportHeight() - x;
        break;
    }
    }
}

// TouchScreenGlf::update drains every glf touch pad of gamepad 0, converts each
// event point to screen coordinates and dispatches it to the press (0), move (1, 2)
// or release (3) handler before the common TouchScreenBase update.
void TouchScreenGlf::update(double elapsed)
{
    glf::Gamepad* gamepad = inputManager.GetGamepad(0);
    for (unsigned int i = 0; i < gamepad->GetTouchPadCount(); ++i) {
        glf::TouchPad& touchPad = gamepad->GetTouchPad(i);
        long id = getID(touchPad.Uid());
        glf::TouchPad::TpEvent event;
        while (touchPad.ConsumeEvent(event)) {
            Point2D<short> point(event.x, event.y);
            ConvertCoord(point);
            if (event.type == 0)
                touchBegan(point, id);
            else if (event.type == 1)
                touchMoved(point, id);
            else if (event.type == 2)
                touchMoved(point, id);
            else if (event.type == 3)
                touchEnded(point, id);
        }
    }
    TouchScreenBase::update(elapsed);
}

TouchIDList TouchScreenBase::getTouchIDList() const
{
    TouchIDList list;
    for (int i = 0; i < 8; ++i) {
        if (points[i].active)
            list.push_back(i);
    }
    list.sort();
    return list;
}
