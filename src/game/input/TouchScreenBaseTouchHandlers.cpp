// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/TouchScreenBase.cpp and TouchScreenBase.h.
// See src/game/world/WCH-LICENSE.txt.
// Miami differences: touchEnded forwards through the virtual touchCancelled,
// and touchBegan sets hasPoints before active.

template <class T> struct Point2D {
    Point2D(T x = 0, T y = 0) : x(x), y(y) {}
    virtual ~Point2D() {}

    T x;
    T y;
};

namespace irr { namespace core { template <class T> class rect; } }
template <class T> struct Rct;
struct TouchIDList;

class IUpdatable {
public:
    virtual ~IUpdatable();
    virtual void update(double) = 0;
};

class TouchScreenBase : public IUpdatable {
public:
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

private:
    void _trace(const char* message) const;

    struct _TouchPointInfo {
        Point2D<short> first;       // +0
        Point2D<short> current;     // +8
        Point2D<short> previous;    // +16
        double lastTouchTime;       // +24
        bool hasPoints;             // +32
        int numPoints;              // +36
        int swipeDirection;         // +40
        bool active;                // +44
        long externalId;            // +48
        unsigned char unknown52[4];
    };

    unsigned char unknown4[4];
    _TouchPointInfo points[8];      // +8
    double currentTime;             // +456
    bool enabled;                   // +464
    int slotCount;                  // +468
};

static const char beginMessage[] = "Finger pression detected";
static const char moveMessage[] = "Finger movement detected";
static const char releaseMessage[] = "Finger removal detected";
static const char cancelMessage[] = "INTERRUPTED";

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
