// Partial Miami ABI views for an isolated compilation probe.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/SlideControl.{cpp,h}, src/game/core/GameEvents.h and
// src/game/input/DirectionalStickEvents.h. MIT notice in src/game/rendering/WCH-LICENSE.txt.

class Application {
public:
    static Application* GetInstance();
    void GetScreenScaleFactors(float&, float&) const;
};

struct TouchPoint {
    unsigned char opaque[4];
    short x, y;
};

class TouchScreenBase {
    // Only the two called slots are modeled. Earlier signatures are unknown.
    virtual void slot00();
    virtual void slot04();
    virtual void slot08();
    virtual void slot0c();
    virtual void slot10();
    virtual void slot14();
    virtual void slot18();
    virtual void slot1c();
    virtual void slot20();
    virtual void slot24();
    virtual void slot28();
    virtual void slot2c();
    virtual void slot30();
    virtual void slot34();
    virtual void slot38();
    virtual void slot3c();
public:
    static TouchScreenBase* s_touchScreenBase;
    virtual const TouchPoint* getTouchPoint(long);
    virtual const TouchPoint* getFirstTouchPoint(long);
};

class IEvent {
    int id;
public:
    explicit IEvent(int value) : id(value) {}
    virtual ~IEvent() {}
    virtual int getEventID() const { return id; }
};

struct EvLeftRightStickMove : IEvent {
    EvLeftRightStickMove(bool right, float amount)
        : IEvent(9), positive(right), distance(amount) {}
    bool positive;
    float distance;
};

struct EvUpDownStickMove : IEvent {
    EvUpDownStickMove(bool up, float amount)
        : IEvent(11), positive(up), distance(amount) {}
    bool positive;
    float distance;
};

class EventManager {
public:
    static EventManager* s_eventManager;
    void raise(const IEvent&);
};

class SlideControl {
    unsigned char prefix[12];
    unsigned int flags;
    unsigned char unknown16[72];
    int minimumX, maximumX, minimumY, maximumY;
    int mode;
    float distance, xOffset, yOffset, knobCenterX, knobCenterY;
    bool upward, rightward, relativeTouch;
public:
    void processTouch(long);
};

void SlideControl::processTouch(long touch)
{
    float scaleX = 0.0f, scaleY = 0.0f;
    Application::GetInstance()->GetScreenScaleFactors(scaleX, scaleY);
    if (!(flags & 1))
        return;

    TouchScreenBase* screen = TouchScreenBase::s_touchScreenBase;
    const TouchPoint* current = screen->getTouchPoint(touch);
    if (!current)
        return;
    const TouchPoint* first = screen->getFirstTouchPoint(touch);

    int x, y;
    if (relativeTouch) {
        x = static_cast<int>(static_cast<float>(current->x - first->x) / scaleX);
        y = static_cast<int>(static_cast<float>(current->y - first->y) / scaleY);
    } else {
        x = static_cast<int>((static_cast<float>(current->x) - scaleX * knobCenterX) / scaleX);
        y = static_cast<int>((static_cast<float>(current->y) - scaleY * knobCenterY) / scaleY);
    }

    const int selectedMode = mode;
    if (selectedMode == 0)
        y = 0;
    if (selectedMode == 1)
        x = 0;
    if (!y && !x)
        return;

    int outputX = x, outputY = y;
    if (selectedMode == 0) {
        if (x < 0) {
            rightward = false;
            const int limit = minimumX;
            if (-x > limit) {
                outputX = -limit;
                distance = 1.0f;
            } else {
                const float offset = static_cast<float>(x);
                const float extent = static_cast<float>(limit);
                const float fraction = offset / extent;
                distance = fraction > 0.0f ? fraction : -offset / extent;
            }
        } else {
            rightward = true;
            const int limit = maximumX;
            if (x > limit) {
                outputX = limit;
                distance = 1.0f;
            } else {
                const float offset = static_cast<float>(x);
                const float extent = static_cast<float>(limit);
                const float fraction = offset / extent;
                distance = fraction > 0.0f ? fraction : -offset / extent;
            }
        }
    } else if (y < 0) {
        upward = true;
        const int limit = minimumY;
        if (-y > limit) {
            outputY = -limit;
            distance = 1.0f;
        } else {
            distance = static_cast<float>(-y) / static_cast<float>(limit);
        }
    } else {
        upward = false;
        const int limit = maximumY;
        if (y > limit) {
            outputY = limit;
            distance = 1.0f;
        } else {
            distance = static_cast<float>(y) / static_cast<float>(limit);
        }
    }

    if (selectedMode == 0)
        EventManager::s_eventManager->raise(EvLeftRightStickMove(rightward, distance));
    else
        EventManager::s_eventManager->raise(EvUpDownStickMove(upward, distance));
    xOffset = static_cast<float>(outputX);
    yOffset = static_cast<float>(outputY);
    if (flags & 1)
        flags |= 2;
}
