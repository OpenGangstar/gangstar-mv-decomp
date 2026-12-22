// AnalogStick::processTouchRelease and the stick-release events it raises.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/AnalogStick.cpp:323 and AnalogStick.h.
// Reference license retained in ../rendering/WCH-LICENSE.txt.
// Miami's HudElement is 88 bytes, so the stick members start at +88. The
// events are header-only; their WEAK destructors come from this function's
// event vtables.

class ASprite;

class IEvent {
public:
    explicit IEvent(int eventId) : id(eventId) {}
    virtual ~IEvent() {}
    virtual int getEventID() const { return id; }
protected:
    int id;  // +4
};

class EventManager {
public:
    static EventManager* s_eventManager;
    void raise(const IEvent& event);
};

class EvStickReleased : public IEvent {
public:
    EvStickReleased(float value, float offset) : IEvent(8), displacement(value), displacementX(offset) {}
    float displacement;
    float displacementX;
};

class EvLeftRightStickReleased : public IEvent {
public:
    EvLeftRightStickReleased(bool value, float offset) : IEvent(10), released(value), displacementX(offset) {}
    bool released;
    float displacementX;
};

class EvUpDownStickReleased : public IEvent {
public:
    EvUpDownStickReleased(bool value, float offset) : IEvent(12), released(value), displacementX(offset) {}
    bool released;
    float displacementX;
};

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
};

class IDrawable {
public:
    virtual ~IDrawable() {}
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

struct HudTouchRegion {
    float coordinates[4];
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudTouchRegion getTouchRegion() const;
    virtual void reset();
    virtual void setHand(bool hand);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
    virtual void setUsed(bool used);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;

protected:
    unsigned int flags;          // +12
    HudTouchRegion touchRegion;  // +16
    float unknown32;
    float unknown36;
    bool wasInRegionLastFrame;   // +40
    ASprite* sprite;             // +44
    int frame;                   // +48
    int unknown52;
    int unknown56;
    int unknown60;
    int unknown64;
    unsigned char unknown68[16];
    int alpha;                   // +84

    // Shared release epilogue of Miami touch elements.
    void endTouch()
    {
        if (flags & 1u) {
            flags &= ~2u;
            unknown64 = 0;
            alpha = 255;
        }
    }
};

class AnalogStick : public HudElement {
public:
    enum Mode { Mode0, Mode1, Mode2, ModeForceWidth = 0x7fffffff };

    virtual void update(double elapsed);
    virtual ~AnalogStick();
    virtual void reset();
    virtual void draw2d() const;
    virtual void processTouch(long id);
    virtual void processTouchRelease();

private:
    int unknown88;
    int stickRadius;
    float displacement;               // +96
    bool releasedHorizontal;          // +100
    bool releasedVertical;            // +101
    float displacementX;              // +104
    float displacementY;              // +108
    float magnitude;                  // +112
    float drawOriginX, drawOriginY, drawPositionX, drawPositionY;
    Mode mode;                        // +132
};

void AnalogStick::processTouchRelease()
{
    if (!(flags & 1u))
        return;

    if (flags & 2u) {
        if (mode == Mode0) {
            EventManager::s_eventManager->raise(EvLeftRightStickReleased(releasedHorizontal, displacementX));
        } else if (mode == Mode1) {
            EventManager::s_eventManager->raise(EvUpDownStickReleased(releasedVertical, displacementX));
        } else {
            EventManager::s_eventManager->raise(EvStickReleased(displacement, displacementX));
        }
    }
    displacementY = 0.0f;
    magnitude = 0.0f;
    endTouch();
}
