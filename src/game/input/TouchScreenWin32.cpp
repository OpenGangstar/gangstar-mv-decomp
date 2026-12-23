// TouchScreenWin32.cpp: one source for the retail translation unit TouchScreenWin32.cpp
// (STT_FILE #16204), verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the
// former units TouchScreenWin32.cpp (bounds) and TouchScreenWin32OnEvent.cpp, plus the
// TouchScreenWin32 parts of TouchScreenStructors.cpp, on one class view. Functions
// appear in retail address order.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/TouchScreenBase.h, TouchScreenWin32.h and src/game/core/Point2D.h; MIT
// notice retained in ../rendering/WCH-LICENSE.txt. onEvent is reconstructed from Miami
// retail assembly.
//
// TouchScreenWin32 derives from TouchScreenBase and glitch::IEventReceiver (+472); its
// virtual order is read from retail _ZTV16TouchScreenWin32. The bound getters are
// inline (retail WEAK) and reached through that vtable, which is emitted here (an
// uncredited extra and their comdat referrer). Point2D<short> is instantiated in
// another translation unit. The TU also carries glitch::ps::vHalf from the particle
// headers, which precedes onEvent's isDown static in the TU's anchored .bss, so the TU
// uses -fno-data-sections.

namespace glitch {
namespace core {
template <typename T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    T X;
    T Y;
    T Z;
};

template <class T>
class rect;
}  // namespace core

namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}

struct SEvent {
    int EventType;          // +0; 1 = mouse input
    unsigned char unobserved4[4];
    int X;                  // +8
    int Y;                  // +12
    unsigned char unobserved16[4];
    int Event;              // +20; 0 = left down, 3 = left up, 6 = moved
};

class IEventReceiver {
public:
    virtual ~IEventReceiver() {}
    // Declared without a body: IEventReceiver's key function is undefined here, so its
    // vtable and inline destructors stay with their retail owner.
    virtual bool onEvent(const SEvent& event);
};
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

extern template struct Point2D<short>;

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
    virtual void touchBegan(const Point2D<short>& point, long id);      // +36
    virtual void touchMoved(const Point2D<short>& point, long id);      // +40
    virtual void touchEnded(const Point2D<short>& point, long id);      // +44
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

    static TouchScreenBase* s_touchScreenBase;

protected:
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
    bool enabled;
    int slotCount;                      // +468
};

struct Viewport {
    unsigned char unobserved0[20];
    int left;    // +20
    int top;     // +24
    int right;   // +28
    int bottom;  // +32
};

struct VideoDriver {
    unsigned char unobserved0[204];
    Viewport** m_viewportEnd;  // +204
    Viewport* currentViewport() const { return m_viewportEnd[-1]; }
};

struct GraphicsDevice {
    unsigned char unobserved0[16];
    VideoDriver* driver;  // +16
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unobserved0[0x179bc];
    GraphicsDevice* m_device;  // +0x179bc
};

class GS3DStuff {
public:
    static int s_orientation;
};

class TouchScreenWin32 : public TouchScreenBase, public glitch::IEventReceiver {
public:
    TouchScreenWin32();
    virtual bool onEvent(const glitch::SEvent& event);
    virtual ~TouchScreenWin32();
    virtual short getLeftBound() const { return 0; }
    virtual short getRightBound() const { return 0; }
    virtual short getTopBound() const { return 0; }
    virtual short getBottomBound() const { return 0; }
};

// Feeds glitch mouse events (EventType 1) to the TouchScreenBase handlers: left button
// down (0) presses, moves (6) drag only while the button is held, left button up (3)
// releases. In orientation 1 the point is mirrored inside the current viewport.
bool TouchScreenWin32::onEvent(const glitch::SEvent& event)
{
    static bool isDown;
    if (event.EventType == 1) {
        Point2D<short> point(event.X, event.Y);
        if (GS3DStuff::s_orientation == 1) {
            Viewport* viewport = Application::GetInstance()->m_device->driver->currentViewport();
            point.x = (viewport->right - viewport->left) - point.x;
            viewport = Application::GetInstance()->m_device->driver->currentViewport();
            point.y = (viewport->bottom - viewport->top) - point.y;
        }
        switch (event.Event) {
        case 0:
            isDown = true;
            touchBegan(point, 0);
            return true;
        case 3:
            isDown = false;
            touchEnded(point, 0);
            return true;
        case 6:
            if (isDown) {
                touchMoved(point, 0);
                return true;
            }
            break;
        }
    }
    return false;
}

TouchScreenWin32::~TouchScreenWin32()
{
}

TouchScreenWin32::TouchScreenWin32()
{
    s_touchScreenBase = this;
    slotCount = 0;
}
