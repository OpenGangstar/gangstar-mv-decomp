// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/TouchScreenBase.cpp (ConvertCoord) and src/game/core/Point2D.h.
// MIT notice retained in ../world/WCH-LICENSE.txt. Miami reads the orientation
// from the video driver (+308) instead of GS3DStuff, only converts when a
// single render target is bound, and uses the current render target's
// viewport extent (+20..+32) instead of the fixed 480x320 screen.

template <class T>
struct Point2D {
    virtual ~Point2D();

    T x;
    T y;
};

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

class TouchScreenBase {
public:
    static void ConvertCoord(Point2D<short>& point);
};

void TouchScreenBase::ConvertCoord(Point2D<short>& point)
{
    VideoDriver* driver = GetVideoDriver();
    if (driver->targetCount() <= 1) {
        switch (driver->orientation) {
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
}
