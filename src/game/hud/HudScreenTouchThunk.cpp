// HudScreen::processTouch non-virtual thunk (+8). Source copied from the
// vehicles worker's verified unit hud-screen-touch with the interface bases
// added; only the thunk is credited to this unit.
// Reconstructed from Miami retail assembly.
// HudScreen::processTouch accumulates the touch drag (+108/+112) and
// forwards it to the active look camera (0 or 1) while the HUD screen is
// enabled and no camera mode 4, menu cursor or cinematic owns the input;
// it then records the absolute touch point and marks the screen touched.

template <class T>
class Point2D {
public:
    virtual ~Point2D() {}

    T x;
    T y;
};

extern template class Point2D<short>;

class Timer {
public:
    virtual void unknownTimerSlot0();
    virtual void unknownTimerSlot1();
    virtual void unknownTimerSlot2();
    virtual int getTime();  // slot 3 (+12)
};

struct TimeSource {
    unsigned char unobserved0[32];
    Timer* timer;  // +32
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unobserved0[0x179bc];
    TimeSource* m_time;  // +0x179bc
};

class TouchScreenBase {
public:
    static TouchScreenBase* s_touchScreenBase;
    virtual void unknownTouchScreenSlot0();
    virtual void unknownTouchScreenSlot1();
    virtual void unknownTouchScreenSlot2();
    virtual void unknownTouchScreenSlot3();
    virtual void unknownTouchScreenSlot4();
    virtual void unknownTouchScreenSlot5();
    virtual void unknownTouchScreenSlot6();
    virtual void unknownTouchScreenSlot7();
    virtual void unknownTouchScreenSlot8();
    virtual void unknownTouchScreenSlot9();
    virtual void unknownTouchScreenSlot10();
    virtual void unknownTouchScreenSlot11();
    virtual void unknownTouchScreenSlot12();
    virtual void unknownTouchScreenSlot13();
    virtual void unknownTouchScreenSlot14();
    virtual void unknownTouchScreenSlot15();
    virtual Point2D<short>* getTouchPoint(long id);  // slot 16 (+64)
    virtual void unknownTouchScreenSlot17();
    virtual void unknownTouchScreenSlot18();
    virtual Point2D<short> getTouchDelta(long id);  // slot 19 (+76)
};

class Camera {
public:
    virtual void unknownCameraSlot0();
    virtual void unknownCameraSlot1();
    virtual void unknownCameraSlot2();
    virtual void unknownCameraSlot3();
    virtual void unknownCameraSlot4();
    virtual void unknownCameraSlot5();
    virtual void updateAngles(int dx, int dy);  // slot 6 (+24)
};

class CameraManager {
public:
    static CameraManager* getInstance();
    bool isActiveCamera(int camera) const;

    unsigned char unobserved0[4];
    int m_mode;          // +4
    Camera* m_camera;    // +8
};

class MenuManager {
public:
    static MenuManager* getInstance();
    bool consumedCursors() const;
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

// Interface bases of the Miami HUD elements: primary at +0, drawable at +4,
// touchable at +8.
class HudThunkPrimary {
public:
    virtual ~HudThunkPrimary();
};

class HudThunkDrawable {
public:
    virtual ~HudThunkDrawable();
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
};

class HudThunkTouchable {
public:
    virtual void processTouch(long) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class HudScreen : public HudThunkPrimary, public HudThunkDrawable, public HudThunkTouchable {
public:
    virtual ~HudScreen();
    virtual void processTouch(long id);

    unsigned char unobserved0[76];
    bool m_enabled;      // +88
    bool m_touched;      // +89
    bool m_dragging;     // +90
    unsigned char unobserved91[1];
    int m_touchStart;    // +92
    unsigned char unobserved96[4];
    int m_touchX;        // +100
    int m_touchY;        // +104
    int m_dragX;         // +108
    int m_dragY;         // +112
};

void HudScreen::processTouch(long id)
{
    if (m_enabled && CameraManager::getInstance()->m_mode != 4
        && !MenuManager::getInstance()->consumedCursors()
        && !ScriptManager::getInstance()->isInCinematic()) {
        TouchScreenBase* touchScreen = TouchScreenBase::s_touchScreenBase;
        int now = Application::GetInstance()->m_time->timer->getTime();
        if (!m_touchStart)
            m_touchStart = now;
        if (id != -1) {
            short dx;
            short dy;
            {
                Point2D<short> delta = touchScreen->getTouchDelta(id);
                dx = delta.x;
                dy = delta.y;
            }
            if (!m_dragging) {
                m_dragging = true;
                m_dragX = 0;
                m_dragY = 0;
            }
            m_dragX += dx;
            m_dragY += dy;
            if (CameraManager::getInstance()->isActiveCamera(0))
                CameraManager::getInstance()->m_camera->updateAngles(dx, dy);
            if (CameraManager::getInstance()->isActiveCamera(1))
                CameraManager::getInstance()->m_camera->updateAngles(dx, dy);
        }
        Point2D<short>* point = touchScreen->getTouchPoint(id);
        if (point) {
            m_touchX = point->x;
            m_touchY = point->y;
        }
        m_touched = true;
        return;
    }
    m_touched = ScriptManager::getInstance()->isInCinematic();
}
