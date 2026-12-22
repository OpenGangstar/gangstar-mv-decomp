// SlideControl::processTouchRelease. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/SlideControl.cpp:193
// and src/game/input/StickReleaseEvents.h (see src/game/world/WCH-LICENSE.txt).
// Miami raises through EventManager::s_eventManager, does not destroy the
// stack events, and resets the touch state only while the control is active.

inline void* operator new(unsigned int, void* where)
{
    return where;
}

class IEvent {
public:
    explicit IEvent(int id) : eventID(id) {}
    virtual ~IEvent();
    int eventID;  // +4
};

class EventManager {
public:
    void raise(const IEvent& event);
    static EventManager* s_eventManager;
};

class EvLeftRightStickReleased : public IEvent {
    bool first;    // +8
    float second;  // +12

public:
    EvLeftRightStickReleased(bool active, float value) : IEvent(10), first(active), second(value) {}
    virtual ~EvLeftRightStickReleased();
};

class EvUpDownStickReleased : public IEvent {
    bool first;    // +8
    float second;  // +12

public:
    EvUpDownStickReleased(bool active, float value) : IEvent(12), first(active), second(value) {}
    virtual ~EvUpDownStickReleased();
};

// HudElement's three interface bases (gangstar-wch-decomp src/game/hud/HudElement.h):
// IUpdatable at +0, IDrawable at +4, ITouchable at +8. Overriding their
// members makes GCC emit the retail non-virtual thunks (_ZThn4_ / _ZThn8_).
class IUpdatable {
public:
    virtual ~IUpdatable();
    virtual void update(double elapsed) = 0;
};

class IDrawable {
public:
    virtual ~IDrawable();
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
};

class ITouchable {
public:
    virtual void processTouch(long touch) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    virtual ~HudElement();

protected:
    unsigned int flags;  // +12
    unsigned char unobserved16[48];
    int touchId;         // +64
    unsigned char unobserved68[16];
    int alpha;           // +84

    bool isActive() const { return flags & 1u; }
    void releaseTouch()
    {
        if (isActive()) {
            flags &= ~2u;
            touchId = 0;
            alpha = 255;
        }
    }
};

class SlideControl : public HudElement {
public:
    enum SlideControlMode { Horizontal, Vertical };

    virtual ~SlideControl();
    virtual void processTouchRelease();

private:
    unsigned char unobserved88[16];
    int mode;           // +104
    float value;        // +108
    float offsetX;      // +112
    float offsetY;      // +116
    unsigned char unobserved120[8];
    bool releasedUp;    // +128
    bool releasedRight; // +129
};

void SlideControl::processTouchRelease()
{
    if (!isActive())
        return;

    unsigned int horizontalStorage[sizeof(EvLeftRightStickReleased) / sizeof(unsigned int)];
    unsigned int verticalStorage[sizeof(EvUpDownStickReleased) / sizeof(unsigned int)];
    if (flags & 2u) {
        if (mode == Horizontal) {
            EventManager* events = EventManager::s_eventManager;
            events->raise(*new (horizontalStorage) EvLeftRightStickReleased(releasedRight, value));
        } else {
            EventManager* events = EventManager::s_eventManager;
            events->raise(*new (verticalStorage) EvUpDownStickReleased(releasedUp, value));
        }
    }
    offsetX = 0.0f;
    offsetY = 0.0f;
    releaseTouch();
}
