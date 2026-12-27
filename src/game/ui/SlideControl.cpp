// SlideControl.cpp: one source for the retail translation unit SlideControl.cpp
// (STT_FILE #3651, retail path sources/Game/HUD/Elements/SlideControl.cpp), verified
// in per-TU mode (miami_tu_v1). It merges the former units SlideControlReset,
// SlideControlDraw2d and SlideControlDraw2dThunk on one class view. Functions appear
// in retail address order.
//
// The inline destructor is folded in from the legacy-b pool worker
// (HudButtonDestructors.cpp).
//
// update is the key function, so this file emits the SlideControl vtable.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/SlideControl.cpp:143, :165 and :193 and src/game/input/StickReleaseEvents.h,
// without the WCH colour-array setup. See src/game/world/WCH-LICENSE.txt. Miami raises
// through EventManager::s_eventManager and does not destroy the stack events.
//
// Class view: HudElement's interface bases are primary at +0, drawable at +4 and
// touchable at +8. Offsets are those of the retail loads and stores; gaps are
// unobserved.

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

// Sprite tables are unaligned, so their halfwords are read bytewise.
struct SpriteFrame {
    unsigned char unknown0[20];
    short firstFModule;  // +20
} __attribute__((packed));

struct SpriteFModule {
    unsigned short module;  // +0
    short x;                // +2
    short y;                // +4
} __attribute__((packed));

struct SpriteModule {
    unsigned char unknown0[6];
    short width;   // +6
    short height;  // +8
} __attribute__((packed));

class ASprite {
public:
    void PaintFrame(int frame, int x, int y, int flags) const;
    const SpriteFrame* GetFrame(int frame) const;
    const SpriteFModule* GetFModule(int fmodule) const;
    const SpriteModule* GetModule(int module) const;
};

// irr::core::vector2d<f32> / dimension2d<f32> / rect<f32> shapes for the touch region.
struct vector2df {
    vector2df() {}
    vector2df(float x, float y) : X(x), Y(y) {}
    vector2df(const vector2df& other) : X(other.X), Y(other.Y) {}
    vector2df& operator=(const vector2df& other)
    {
        X = other.X;
        Y = other.Y;
        return *this;
    }
    float X;
    float Y;
};

struct dimension2df {
    dimension2df(float width, float height) : Width(width), Height(height) {}
    float Width;
    float Height;
};

struct HudTouchRegion {
    HudTouchRegion() {}
    HudTouchRegion(const vector2df& position, const dimension2df& size)
        : UpperLeftCorner(position), LowerRightCorner(position.X + size.Width, position.Y + size.Height) {}
    vector2df UpperLeftCorner;
    vector2df LowerRightCorner;
};

class Application {
public:
    static Application* GetInstance();
    void GetScreenScaleFactors(float& x, float& y) const;
};

struct TouchPoint {
    int unknown0;
    short x;  // +4
    short y;  // +6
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
    virtual long getTouchIDInitiatedInRegion(const HudTouchRegion& region);  // slot 14 (+56)
    virtual void unknownTouchScreenSlot15();
    virtual const TouchPoint* getTouchPoint(long touch);       // slot 16 (+64)
    virtual const TouchPoint* getFirstTouchPoint(long touch);  // slot 17 (+68)
};

inline void* operator new(unsigned int, void* where)
{
    return where;
}

// getEventID is the key function of the events that this file does not define.
class IEvent {
public:
    explicit IEvent(int id) : eventID(id) {}
    virtual ~IEvent() {}
    virtual int getEventID() const;

protected:
    int eventID;  // +4
};

class EventManager {
public:
    void raise(const IEvent& event);
    static EventManager* s_eventManager;
};

class EvLeftRightStickMove : public IEvent {
public:
    EvLeftRightStickMove(bool right, float amount) : IEvent(9), right(right), amount(amount) {}
    virtual int getEventID() const;
    virtual ~EvLeftRightStickMove() {}

private:
    bool right;    // +8
    float amount;  // +12
};

class EvUpDownStickMove : public IEvent {
public:
    EvUpDownStickMove(bool up, float amount) : IEvent(11), up(up), amount(amount) {}
    virtual int getEventID() const;
    virtual ~EvUpDownStickMove() {}

private:
    bool up;       // +8
    float amount;  // +12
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

class HudThunkPrimary {
public:
    virtual ~HudThunkPrimary();
    virtual void update(double elapsed) = 0;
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

class HudElement : public HudThunkPrimary, public HudThunkDrawable, public HudThunkTouchable {
public:
    HudElement(ASprite* sprite, int frame, bool hand);
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudTouchRegion getTouchRegion();
    virtual void reset();
    virtual void setHand(bool hand);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
    virtual void setUsed(bool used);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;
    void setAlpha() const;
    void resetAlpha() const;

protected:
    unsigned int flags;   // +12: bit 0 visible, bit 1 sliding
    HudTouchRegion touchRegion;  // +16
    float positionX;      // +32
    float positionY;      // +36
    unsigned char unknown40[4];
    ASprite* sprite;      // +44
    int trackFrame;       // +48
    unsigned char unknown52[12];
    int touchId;          // +64
    unsigned char unknown68[16];
    int alpha;            // +84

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
    enum SlideControlMode { Horizontal, Vertical, SlideControlModeForceWidth = 0x7fffffff };

    SlideControl(ASprite* sprite, int trackFrame, int knobFrame, SlideControlMode mode);
    virtual ~SlideControl() {}
    virtual void update(double elapsed);
    virtual void reset();
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual void draw2d() const;

private:
    int minimumX;         // +88
    int maximumX;         // +92
    int minimumY;         // +96
    int maximumY;         // +100
    SlideControlMode mode; // +104
    float knobOffset;     // +108
    float knobX;          // +112
    float knobY;          // +116
    float knobCenterX;    // +120
    float knobCenterY;    // +124
    bool releasedUp;      // +128
    bool releasedRight;   // +129
    bool horizontal;      // +130
    int knobFrame;        // +132
};

// Stops sliding and recentres the knob.
void SlideControl::reset()
{
    flags &= ~2u;
    knobOffset = 0.0f;
    knobX = 0.0f;
    knobY = 0.0f;
}

// Draws the track and the knob with the element's alpha while visible.
void SlideControl::draw2d() const
{
    if (!(flags & 1))
        return;

    setAlpha();
    sprite->PaintFrame(trackFrame, 0, 0, 0);
    sprite->PaintFrame(knobFrame, static_cast<int>(knobX), static_cast<int>(knobY), 0);
    resetAlpha();
}

// Looks for a touch that began in the control's region, scaled to the screen, and
// processes it or its release. The body is that of AnalogStick::update.
void SlideControl::update(double)
{
    Application* application = Application::GetInstance();
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    application->GetScreenScaleFactors(scaleX, scaleY);
    if (__builtin_expect(!(flags & 1), 0))
        return;
    TouchScreenBase* screen = TouchScreenBase::s_touchScreenBase;
    const float& x = scaleX;
    const float& y = scaleY;
    HudTouchRegion region;
    region.UpperLeftCorner.X = x * touchRegion.UpperLeftCorner.X;
    region.UpperLeftCorner.Y = y * touchRegion.UpperLeftCorner.Y;
    region.LowerRightCorner.X = x * touchRegion.LowerRightCorner.X;
    region.LowerRightCorner.Y = y * touchRegion.LowerRightCorner.Y;
    long id = screen->getTouchIDInitiatedInRegion(region);
    if (id != -1)
        processTouch(id);
    else
        processTouchRelease();
}

void SlideControl::processTouchRelease()
{
    if (__builtin_expect(!isActive(), 0))
        return;

    unsigned int horizontalStorage[sizeof(EvLeftRightStickReleased) / sizeof(unsigned int)];
    unsigned int verticalStorage[sizeof(EvUpDownStickReleased) / sizeof(unsigned int)];
    if (flags & 2u) {
        if (mode == Horizontal) {
            EventManager* events = EventManager::s_eventManager;
            events->raise(*new (horizontalStorage) EvLeftRightStickReleased(releasedRight, knobOffset));
        } else {
            EventManager* events = EventManager::s_eventManager;
            events->raise(*new (verticalStorage) EvUpDownStickReleased(releasedUp, knobOffset));
        }
    }
    knobX = 0.0f;
    knobY = 0.0f;
    releaseTouch();
}

// Moves the knob with the touch along the control's axis, up to the travel limit, and
// raises the event with the direction and the fraction of the travel.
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
                releasedRight = false;
                xOffset = minimumX;
                if (-x > xOffset) {
                    xOffset = -xOffset;
                    fraction = 1.0f;
                    knobOffset = fraction;
                } else {
                    const float offset = static_cast<float>(x);
                    const float extent = static_cast<float>(xOffset);
                    fraction = offset / extent;
                    if (!(fraction > 0.0f))
                        fraction = -offset / extent;
                    knobOffset = fraction;
                    xOffset = x;
                }
            } else {
                releasedRight = true;
                xOffset = maximumX;
                if (x > xOffset) {
                    fraction = 1.0f;
                    knobOffset = fraction;
                } else {
                    const float offset = static_cast<float>(x);
                    const float extent = static_cast<float>(xOffset);
                    fraction = offset / extent;
                    if (!(fraction > 0.0f))
                        fraction = -offset / extent;
                    knobOffset = fraction;
                    xOffset = x;
                }
            }
            yOffset = y;
        } else {
            if (y < 0) {
                releasedUp = true;
                const int distance = -y;
                yOffset = minimumY;
                if (distance > yOffset) {
                    yOffset = -yOffset;
                    fraction = 1.0f;
                    knobOffset = fraction;
                } else {
                    fraction = static_cast<float>(distance) / static_cast<float>(yOffset);
                    knobOffset = fraction;
                    yOffset = y;
                }
            } else {
                releasedUp = false;
                yOffset = maximumY;
                if (y > yOffset) {
                    fraction = 1.0f;
                    knobOffset = fraction;
                } else {
                    fraction = static_cast<float>(y) / static_cast<float>(yOffset);
                    knobOffset = fraction;
                    yOffset = y;
                }
            }
            xOffset = x;
        }

        if (this->mode == Horizontal)
            EventManager::s_eventManager->raise(EvLeftRightStickMove(releasedRight, fraction));
        else
            EventManager::s_eventManager->raise(EvUpDownStickMove(releasedUp, fraction));

        knobX = static_cast<float>(xOffset);
        knobY = static_cast<float>(yOffset);
    }
    if (flags & 1)
        flags |= 2;
}

// Reads the track and knob placement from the sprite and derives the knob's travel
// limits and the touch region, which is widened across the direction of travel.
SlideControl::SlideControl(ASprite* sprite, int trackFrame, int knobFrame, SlideControlMode mode)
    : HudElement(sprite, trackFrame, true)
{
    this->mode = mode;
    knobOffset = 0.0f;
    knobX = 0.0f;
    knobY = 0.0f;
    knobCenterX = 0.0f;
    knobCenterY = 0.0f;
    releasedUp = false;
    releasedRight = false;
    this->knobFrame = knobFrame;

    const SpriteFrame* trackSpriteFrame = this->sprite->GetFrame(this->trackFrame);
    const SpriteFModule* track = this->sprite->GetFModule(trackSpriteFrame->firstFModule);
    const float trackY = track->y;
    const float trackX = track->x;
    positionX = trackX;
    positionY = trackY;
    const SpriteModule* trackModule = this->sprite->GetModule(track->module);
    const SpriteFrame* knobSpriteFrame = this->sprite->GetFrame(this->knobFrame);
    const SpriteFModule* knob = this->sprite->GetFModule(knobSpriteFrame->firstFModule);
    knobX = 0.0f;
    knobY = 0.0f;
    const SpriteModule* knobModule = this->sprite->GetModule(knob->module);
    const float centerY = (knobModule->height >> 1) + knob->y;
    const float centerX = (knobModule->width >> 1) + knob->x;
    knobCenterX = centerX;
    knobCenterY = centerY;

    if (this->mode == Horizontal) {
        horizontal = true;
        const int halfHeightDifference = (trackModule->height - knobModule->height) >> 1;
        minimumX = knob->x - track->x - halfHeightDifference;
        maximumX = track->x + trackModule->width - knob->x - knobModule->width - halfHeightDifference;
        touchRegion = HudTouchRegion(vector2df(track->x, track->y - 20),
                                     dimension2df(trackModule->width, trackModule->height + 40));
    } else {
        horizontal = false;
        const int halfWidthDifference = (trackModule->width - knobModule->width) >> 1;
        minimumY = knob->y - track->y - halfWidthDifference;
        maximumY = track->y + trackModule->height - knob->y - knobModule->height - halfWidthDifference;
        touchRegion = HudTouchRegion(vector2df(track->x - 16, track->y),
                                     dimension2df(trackModule->width + 32, trackModule->height));
    }
}
