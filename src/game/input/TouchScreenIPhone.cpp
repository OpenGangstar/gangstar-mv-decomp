// TouchScreenIPhone.cpp: one source for the retail translation unit TouchScreenIPhone.cpp
// (STT_FILE #16173), verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the former
// TouchScreenIPhoneBounds.cpp and TouchScreenIPhoneTouchEvents.cpp units and the
// TouchScreenIPhone functions of TouchScreenStructors.cpp and TouchScreenPlatformForwarders.cpp.
// Functions appear in retail address order.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/TouchScreenBase.{h,cpp}, TouchScreenIPhone.{h,cpp} and
// src/game/core/Point2D.h. MIT notice retained in ../rendering/WCH-LICENSE.txt. The touch
// callbacks are reconstructed from Miami retail assembly.
//
// The destructor is TouchScreenIPhone's key function, so this TU emits its vtable, which
// holds the inline (retail WEAK) bound getters; the vtable is the declared COMDAT referrer of
// those getters. TouchScreenBase::update is declared ahead of its destructor so the base
// vtable stays external. Miami TouchScreenIPhone stores its bounds as shorts at +472..+478.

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
class rect;
}
}  // namespace glitch

template <class T>
struct Rct;
struct TouchIDList;

template <class T>
struct Point2D {
    Point2D(T x = 0, T y = 0) : x(x), y(y) {}
    virtual ~Point2D() {}

    T x;
    T y;
};

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double) = 0;
};

class TouchScreenBase : public IUpdatable {
public:
    TouchScreenBase();
    virtual void update(double elapsed);
    virtual ~TouchScreenBase();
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
    static void ConvertCoord(Point2D<short>& point);

    static TouchScreenBase* s_touchScreenBase;

protected:
    long getID(long externalId);

    struct _TouchPointInfo {
        _TouchPointInfo() : hasPoints(false), active(false) {}

        Point2D<short> first;
        Point2D<short> current;
        Point2D<short> previous;
        double lastTouchTime;
        bool hasPoints;
        int numPoints;
        int swipeDirection;
        bool active;
        long externalId;
        unsigned char unknown52[4];
    };

    unsigned char unknown4[4];
    _TouchPointInfo points[8];
    double currentTime;
    bool enabled;
    int slotCount;
};

class TouchScreenIPhone : public TouchScreenBase {
public:
    TouchScreenIPhone(float left, float top, float right, float bottom);
    virtual ~TouchScreenIPhone();
    virtual short getLeftBound() const { return left; }
    virtual short getRightBound() const { return right; }
    virtual short getTopBound() const { return top; }
    virtual short getBottomBound() const { return bottom; }
    virtual long getTouchIDInRegion(const glitch::core::rect<float>& region) const;
    virtual bool isRegionPressed(const glitch::core::rect<float>& region) const;

    // Platform touch callbacks: convert to a Point2D<short> and forward to TouchScreenBase.
    void touchBegan(float x, float y, double time, int taps, float, float, long externalId);
    void touchMoved(float x, float y, double time, int taps, float, float, long externalId);
    void touchEnded(float x, float y, double time, int taps, float, float, long externalId);
    void touchCancelled(float x, float y, double time, int taps, float, float, long externalId);

private:
    short left, right, top, bottom; // +472
};

void TouchScreenIPhone::touchCancelled(float x, float y, double, int, float, float, long externalId)
{
    long id = getID(externalId);
    Point2D<short> point((short)x, (short)y);
    ConvertCoord(point);
    TouchScreenBase::touchCancelled(point, id);
}

void TouchScreenIPhone::touchEnded(float x, float y, double, int, float, float, long externalId)
{
    long id = getID(externalId);
    Point2D<short> point((short)x, (short)y);
    ConvertCoord(point);
    TouchScreenBase::touchEnded(point, id);
}

void TouchScreenIPhone::touchMoved(float x, float y, double, int, float, float, long externalId)
{
    long id = getID(externalId);
    Point2D<short> point((short)x, (short)y);
    ConvertCoord(point);
    TouchScreenBase::touchMoved(point, id);
}

void TouchScreenIPhone::touchBegan(float x, float y, double, int, float, float, long externalId)
{
    long id = getID(externalId);
    Point2D<short> point((short)x, (short)y);
    ConvertCoord(point);
    TouchScreenBase::touchBegan(point, id);
}

long TouchScreenIPhone::getTouchIDInRegion(const glitch::core::rect<float>& region) const
{
    return TouchScreenBase::getTouchIDInRegion(region);
}

bool TouchScreenIPhone::isRegionPressed(const glitch::core::rect<float>& region) const
{
    return TouchScreenBase::isRegionPressed(region);
}

TouchScreenIPhone::~TouchScreenIPhone()
{
}

TouchScreenIPhone::TouchScreenIPhone(float left, float top, float right, float bottom)
{
    this->left = static_cast<short>(left);
    this->right = static_cast<short>(right);
    this->top = static_cast<short>(top);
    this->bottom = static_cast<short>(bottom);
    s_touchScreenBase = this;
}
