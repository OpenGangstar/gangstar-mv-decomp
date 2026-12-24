// SlideControl::processTouch. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/SlideControl.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// Miami reads the screen scale factors first and divides the touch offsets
// by them. An invalid touch returns without logging, and the knob offsets
// are kept as integers until they are stored.
//
// processTouch and its _ZThn8_ thunk are both verified from this unit.

class IEvent {
public:
    explicit IEvent(int id) : eventID(id) {}
    virtual ~IEvent() {}
    virtual int getEventID() const;

protected:
    int eventID;  // 4
};

class EvLeftRightStickMove : public IEvent {
public:
    EvLeftRightStickMove(bool right, float amount) : IEvent(9), right(right), amount(amount) {}
    virtual int getEventID() const;
    virtual ~EvLeftRightStickMove() {}

private:
    bool right;    // 8
    float amount;  // 12
};

class EvUpDownStickMove : public IEvent {
public:
    EvUpDownStickMove(bool up, float amount) : IEvent(11), up(up), amount(amount) {}
    virtual int getEventID() const;
    virtual ~EvUpDownStickMove() {}

private:
    bool up;       // 8
    float amount;  // 12
};

class EventManager {
public:
    static EventManager* s_eventManager;

    void raise(const IEvent& event);
};

struct TouchPoint {
    int unknown0;
    short x;  // 4
    short y;  // 6
};

class TouchScreenBase {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void unknown8();
    virtual void unknown9();
    virtual void unknown10();
    virtual void unknown11();
    virtual void unknown12();
    virtual void unknown13();
    virtual void unknown14();
    virtual void unknown15();
    virtual const TouchPoint* getTouchPoint(long touch);       // 16
    virtual const TouchPoint* getFirstTouchPoint(long touch);  // 17

    static TouchScreenBase* s_touchScreenBase;
};

class Application {
public:
    static Application* GetInstance();
    void GetScreenScaleFactors(float& x, float& y) const;
};

class HudPrimary {
public:
    virtual ~HudPrimary();
};

class HudSecondary {
public:
    virtual ~HudSecondary();
};

// ITouchable: the third base, at +8. Overriding processTouch emits the
// _ZThn8_ thunk.
class HudTertiary {
public:
    virtual void processTouch(long touch) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class HudElement : public HudPrimary, public HudSecondary, public HudTertiary {
public:
    virtual ~HudElement();

protected:
    unsigned int flags;  // 12
    unsigned char unknown16[72];
};

class SlideControl : public HudElement {
public:
    enum SlideControlMode { Horizontal, Vertical };

    virtual ~SlideControl();
    virtual void processTouch(long touch);
    virtual void processTouchRelease();

private:
    int minimumX;       // 88
    int maximumX;       // 92
    int minimumY;       // 96
    int maximumY;       // 100
    int mode;           // 104
    float unknown108;   // 108
    float knobOffsetX;  // 112
    float knobOffsetY;  // 116
    float knobCenterX;  // 120
    float knobCenterY;  // 124
    union {
        bool releasedUp;
        bool upward;
    };  // 128
    union {
        bool releasedRight;
        bool rightward;
    };  // 129
    bool horizontal;    // 130
};

void SlideControl::processTouch(long touch)
{
    Application* application = Application::GetInstance();
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    application->GetScreenScaleFactors(scaleX, scaleY);
    if (flags & 1) {
        TouchScreenBase* screen = TouchScreenBase::s_touchScreenBase;
        const TouchPoint* current = screen->getTouchPoint(touch);
        if (!current)
            return;

        const TouchPoint* first = screen->getFirstTouchPoint(touch);
        int x, y;
        if (horizontal) {
            x = static_cast<int>(static_cast<float>(current->x - first->x) / scaleX);
            y = static_cast<int>(static_cast<float>(current->y - first->y) / scaleY);
        } else {
            x = static_cast<int>((current->x - scaleX * knobCenterX) / scaleX);
            y = static_cast<int>((current->y - scaleY * knobCenterY) / scaleY);
        }

        const int mode = this->mode;
        if (mode == Horizontal)
            y = 0;
        else if (mode == Vertical)
            x = 0;
        if (!x && !y)
            return;

        int xOffset, yOffset;
        float fraction;
        if (mode == Horizontal) {
            if (x < 0) {
                rightward = false;
                xOffset = minimumX;
                if (-x > xOffset) {
                    xOffset = -xOffset;
                    fraction = 1.0f;
                    unknown108 = fraction;
                } else {
                    const float offset = static_cast<float>(x);
                    const float extent = static_cast<float>(xOffset);
                    fraction = offset / extent;
                    if (!(fraction > 0.0f))
                        fraction = -offset / extent;
                    unknown108 = fraction;
                    xOffset = x;
                }
            } else {
                rightward = true;
                xOffset = maximumX;
                if (x > xOffset) {
                    fraction = 1.0f;
                    unknown108 = fraction;
                } else {
                    const float offset = static_cast<float>(x);
                    const float extent = static_cast<float>(xOffset);
                    fraction = offset / extent;
                    if (!(fraction > 0.0f))
                        fraction = -offset / extent;
                    unknown108 = fraction;
                    xOffset = x;
                }
            }
            yOffset = y;
        } else {
            if (y < 0) {
                upward = true;
                const int distance = -y;
                yOffset = minimumY;
                if (distance > yOffset) {
                    yOffset = -yOffset;
                    fraction = 1.0f;
                    unknown108 = fraction;
                } else {
                    fraction = static_cast<float>(distance) / static_cast<float>(yOffset);
                    unknown108 = fraction;
                    yOffset = y;
                }
            } else {
                upward = false;
                yOffset = maximumY;
                if (y > yOffset) {
                    fraction = 1.0f;
                    unknown108 = fraction;
                } else {
                    fraction = static_cast<float>(y) / static_cast<float>(yOffset);
                    unknown108 = fraction;
                    yOffset = y;
                }
            }
            xOffset = x;
        }

        if (this->mode == Horizontal)
            EventManager::s_eventManager->raise(EvLeftRightStickMove(releasedRight, fraction));
        else
            EventManager::s_eventManager->raise(EvUpDownStickMove(releasedUp, fraction));

        knobOffsetX = static_cast<float>(xOffset);
        knobOffsetY = static_cast<float>(yOffset);
    }
    if (flags & 1)
        flags |= 2;
}
