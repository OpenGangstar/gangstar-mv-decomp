// The TouchScreenAndroid.cpp translation unit (file symbol 16055), reconstructed
// from Miami retail assembly. Class layouts are adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/input/TouchScreenBase.{h,cpp}
// and src/game/core/Point2D.h; MIT notice retained in ../rendering/WCH-LICENSE.txt.
//
// Merged from touchscreen-android-touch-events and the TouchScreenAndroid parts of
// touch-screen-structors, touchscreen-platform-forwarders and
// android-platform-stubs. Miami TouchScreenAndroid stores its bounds as shorts at
// +472..+478. The bound getters are defined in the class (retail WEAK, emitted
// with the vtable).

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

    static void ConvertCoord(Point2D<short>& point);

    static TouchScreenBase* s_touchScreenBase;

protected:
    long getID(long externalId);

    struct _TouchPointInfo {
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
    bool enabled;   // +464
    int slotCount;  // +468
};

bool isAcceptingInteractionEvents();

class TouchScreenAndroid : public TouchScreenBase {
public:
    TouchScreenAndroid(float left, float top, float right, float bottom);
    virtual ~TouchScreenAndroid();
    virtual short getLeftBound() const { return left; }
    virtual short getRightBound() const { return right; }
    virtual short getTopBound() const { return top; }
    virtual short getBottomBound() const { return bottom; }
    virtual long getTouchIDInRegion(const glitch::core::rect<float>& region) const;
    virtual bool isRegionPressed(const glitch::core::rect<float>& region) const;

    // Platform touch callbacks: convert to a Point2D<short> and forward to
    // TouchScreenBase.
    void touchBegan(float x, float y, double time, int taps, float, float, long externalId);
    void touchMoved(float x, float y, double time, int taps, float, float, long externalId);
    void touchEnded(float x, float y, double time, int taps, float, float, long externalId);
    void touchCancelled(float x, float y, double time, int taps, float, float, long externalId);

private:
    short left;    // +472
    short right;   // +474
    short top;     // +476
    short bottom;  // +478
};

bool isAcceptingInteractionEvents()
{
    return true;
}

void TouchScreenAndroid::touchCancelled(float x, float y, double, int, float, float, long externalId)
{
    if (!enabled)
        return;
    if (!isAcceptingInteractionEvents())
        return;
    long id = getID(externalId);
    Point2D<short> point((short)x, (short)y);
    ConvertCoord(point);
    TouchScreenBase::touchCancelled(point, id);
}

void TouchScreenAndroid::touchEnded(float x, float y, double, int, float, float, long externalId)
{
    if (!enabled)
        return;
    if (!isAcceptingInteractionEvents())
        return;
    long id = getID(externalId);
    Point2D<short> point((short)x, (short)y);
    ConvertCoord(point);
    TouchScreenBase::touchEnded(point, id);
}

void TouchScreenAndroid::touchMoved(float x, float y, double, int, float, float, long externalId)
{
    if (!enabled)
        return;
    if (!isAcceptingInteractionEvents())
        return;
    long id = getID(externalId);
    Point2D<short> point((short)x, (short)y);
    ConvertCoord(point);
    TouchScreenBase::touchMoved(point, id);
}

void TouchScreenAndroid::touchBegan(float x, float y, double, int, float, float, long externalId)
{
    if (!enabled)
        return;
    if (!isAcceptingInteractionEvents())
        return;
    long id = getID(externalId);
    Point2D<short> point((short)x, (short)y);
    ConvertCoord(point);
    TouchScreenBase::touchBegan(point, id);
}

long TouchScreenAndroid::getTouchIDInRegion(const glitch::core::rect<float>& region) const
{
    return TouchScreenBase::getTouchIDInRegion(region);
}

bool TouchScreenAndroid::isRegionPressed(const glitch::core::rect<float>& region) const
{
    return TouchScreenBase::isRegionPressed(region);
}

TouchScreenAndroid::~TouchScreenAndroid()
{
}

TouchScreenAndroid::TouchScreenAndroid(float left, float top, float right, float bottom)
{
    this->left = static_cast<short>(left);
    this->right = static_cast<short>(right);
    this->top = static_cast<short>(top);
    this->bottom = static_cast<short>(bottom);
    s_touchScreenBase = this;
}
