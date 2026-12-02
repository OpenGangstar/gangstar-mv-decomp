// Adapted from pinned WCH TouchScreenBase.cpp/.h at
// 69988911f45f44aa0abe5305ed57be7161e1d984; MIT notice in src/game/rendering/WCH-LICENSE.txt.
// Observed ABI prefixes only; no allocation-ready class or Point2D vtable is defined.
namespace glitch { namespace core {
template<class T> struct rect { T left, top, right, bottom; };
} }

struct ObservedTouchPoint {
    unsigned char unobserved0[4];
    short x, y;
};

class TouchScreenBase {
    struct __attribute__((aligned(8))) TouchSlot {
        unsigned char unobserved0[8];
        ObservedTouchPoint current;
        unsigned char unobserved16[16];
        bool hasPoints;
        unsigned char unobserved33[11];
        bool active;
        unsigned char unobserved45[11];
    };
    unsigned char unobserved0[8];
    TouchSlot points[8];
    unsigned char unobserved456[12];
    int slotCount;
public:
    bool isRegionPressed(const glitch::core::rect<float>& region) const;
};

static inline bool containsTouchPoint(const glitch::core::rect<float>& region,
                                     const ObservedTouchPoint& point)
{
    const float x = point.x;
    const float y = point.y;
    if (!(x >= region.left)) return false;
    if (!(y >= region.top)) return false;
    if (!(x <= region.right)) return false;
    return y <= region.bottom;
}

bool TouchScreenBase::isRegionPressed(const glitch::core::rect<float>& region) const
{
    for (int i = 0; i < slotCount; ++i) {
        const TouchSlot& slot = points[i];
        if (containsTouchPoint(region, slot.current) && slot.hasPoints && slot.active)
            return true;
    }
    return false;
}
