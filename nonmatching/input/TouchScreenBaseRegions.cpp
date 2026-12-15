// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/TouchScreenBase.cpp:240 and TouchScreenBase.h.
// See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. Miami uses glitch::core::rect<float> where WCH
// uses irr::core::rect<float>; slotCount at +468 is observed in Miami.
// Nonmatching candidate (hi-register permutation); see TouchScreenBaseRegions.md.
namespace glitch { namespace core {
template <class T>
struct vector2d {
    vector2d(T x, T y) : X(x), Y(y) {}
    T X;
    T Y;
};

template <class T>
class rect {
public:
    bool isPointInside(const vector2d<T>& pos) const
    {
        return UpperLeftCorner.X <= pos.X && UpperLeftCorner.Y <= pos.Y &&
               LowerRightCorner.X >= pos.X && LowerRightCorner.Y >= pos.Y;
    }

    vector2d<T> UpperLeftCorner;  // +0
    vector2d<T> LowerRightCorner; // +8
};
} }

template <class T>
struct Point2D {
    const void* vtable; // +0, Point2D has a virtual destructor in WCH
    T x;                // +4
    T y;                // +6
};

class TouchScreenBase {
public:
    bool isRegionPressed(const glitch::core::rect<float>& region) const;
    long getTouchIDInitiatedInRegion(const glitch::core::rect<float>& region) const;
    long getTouchIDInRegion(const glitch::core::rect<float>& region) const;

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
    double currentTime;           // +456
    bool enabled;                 // +464
    int slotCount;                // +468
};

static inline bool containsTouchPoint(const glitch::core::rect<float>& region,
                                      const Point2D<short>& point)
{
    return region.isPointInside(glitch::core::vector2d<float>(point.x, point.y));
}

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


