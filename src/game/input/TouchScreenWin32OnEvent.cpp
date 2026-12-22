// Reconstructed from Miami retail assembly.
// TouchScreenWin32::onEvent feeds glitch mouse events (EventType 1) to the
// TouchScreenBase handlers: left button down (0) presses, moves (6) drag
// only while the button is held, left button up (3) releases. In
// orientation 1 the point is mirrored inside the current viewport. The TU
// also carries glitch::ps::vHalf from the particle headers, which precedes
// the isDown static in the TU's .bss.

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
}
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
}  // namespace glitch

template <class T>
class Point2D {
public:
    Point2D(T px, T py) : x(px), y(py) {}
    virtual ~Point2D() {}

    T x;
    T y;
};

extern template class Point2D<short>;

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

class TouchScreenBase {
public:
    virtual void unknownTouchScreenSlot0();
    virtual void unknownTouchScreenSlot1();
    virtual void unknownTouchScreenSlot2();
    virtual void unknownTouchScreenSlot3();
    virtual void unknownTouchScreenSlot4();
    virtual void unknownTouchScreenSlot5();
    virtual void unknownTouchScreenSlot6();
    virtual void unknownTouchScreenSlot7();
    virtual void unknownTouchScreenSlot8();
    virtual void onTouchPressed(Point2D<short>& point, long id);   // slot 9 (+36)
    virtual void onTouchMoved(Point2D<short>& point, long id);     // slot 10 (+40)
    virtual void onTouchReleased(Point2D<short>& point, long id);  // slot 11 (+44)
};

class TouchScreenWin32 : public TouchScreenBase {
public:
    bool onEvent(const glitch::SEvent& event);
};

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
            onTouchPressed(point, 0);
            return true;
        case 3:
            isDown = false;
            onTouchReleased(point, 0);
            return true;
        case 6:
            if (isDown) {
                onTouchMoved(point, 0);
                return true;
            }
            break;
        }
    }
    return false;
}
