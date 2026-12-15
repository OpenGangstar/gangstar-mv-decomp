// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/TouchScreenBase.cpp:145 and TouchScreenBase.h.
// See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. The 56-byte slot stride, slot base +8, and the
// field offsets below are observed in the Miami accessors and match WCH.
template <class T>
struct Point2D {
    const void* vtable; // +0, Point2D has a virtual destructor in WCH
    T x;                // +4
    T y;                // +6
};

class TouchScreenBase {
public:
    Point2D<short>* getTouchPoint(long id);
    Point2D<short>* getFirstTouchPoint(long id);
    int getNumPoints(long id) const;
    int getSwipeDirection(long id) const;

protected:
    long getID(long externalId);

private:
    struct _TouchPointInfo {
        Point2D<short> first;    // +0
        Point2D<short> current;  // +8
        Point2D<short> previous; // +16
        double lastTouchTime;    // +24
        bool hasPoints;          // +32
        int numPoints;           // +36
        int swipeDirection;      // +40
        bool active;             // +44
        long externalId;         // +48
        unsigned char unknown52[4];
    };

    const void* vtable;           // +0
    unsigned char unknown4[4];    // +4
    _TouchPointInfo points[8];    // +8
};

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

int TouchScreenBase::getSwipeDirection(long id) const
{
    if (points[id].active && points[id].hasPoints)
        return points[id].swipeDirection;
    return 0;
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
