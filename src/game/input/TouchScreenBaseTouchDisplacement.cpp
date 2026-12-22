// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/TouchScreenBase.cpp and TouchScreenBase.h.
// See src/game/world/WCH-LICENSE.txt.
// Miami tests active/hasPoints positively and shares one zero return.

template <class T> struct Point2D {
    Point2D(T x = 0, T y = 0) : x(x), y(y) {}
    virtual ~Point2D() {}

    T x;
    T y;
};

void operator delete(void*) throw();

class TouchScreenBase {
public:
    virtual ~TouchScreenBase();
    virtual Point2D<short> getTouchDisplacement(long id) const;

private:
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
};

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
