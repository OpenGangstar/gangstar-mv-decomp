// AnalogStick.cpp: one source for the retail translation unit AnalogStick.cpp
// (STT_FILE #3053, ../sources/Game/HUD/Elements/AnalogStick.cpp), verified in
// got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the former per-function units
// AnalogStickDraw2d.cpp, AnalogStickState.cpp, AnalogStickUpdate.cpp and
// HudElementDrawThunk.cpp, and the HudElement flag accessors this TU keeps as retail-WEAK
// copies (formerly in HudElement.cpp's hud-element-flags unit). Functions appear in retail
// address order.
//
// HudElement's flag accessors and draw() are inline in its header, so this TU emits WEAK
// copies; _ZTV11AnalogStick is their only referrer here.
//
// Point2D<short> is instantiated explicitly (folded in from the misc-2 pool worker).
//
// Class views are partial: offsets are those of the retail loads and stores; gaps are
// unobserved padding. HudElement's layout follows the verified HudElement.cpp unit.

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

extern "C" float sqrtf(float value);
extern "C" float atan2f(float y, float x);

// getEventID is IEvent's key function and is declared only: retail keeps the
// weak IEvent vtable and members in Application.cpp.
class IEvent {
public:
    explicit IEvent(int eventId) : id(eventId) {}
    virtual ~IEvent() {}
    virtual int getEventID() const;

private:
    int id;  // +4
};

class EventManager {
public:
    static EventManager* s_eventManager;
    void raise(const IEvent& event);
};

class EvStickMove : public IEvent {
public:
    EvStickMove(float value, float offset) : IEvent(7), displacement(value), displacementX(offset) {}
    virtual ~EvStickMove() {}

private:
    float displacement;   // +8
    float displacementX;  // +12
};

class EvLeftRightStickMove : public IEvent {
public:
    EvLeftRightStickMove(bool value, float offset) : IEvent(9), released(value), displacementX(offset) {}
    virtual ~EvLeftRightStickMove() {}

private:
    bool released;        // +8
    float displacementX;  // +12
};

class EvUpDownStickMove : public IEvent {
public:
    EvUpDownStickMove(bool value, float offset) : IEvent(11), released(value), displacementX(offset) {}
    virtual ~EvUpDownStickMove() {}

private:
    bool released;        // +8
    float displacementX;  // +12
};

// The released events are raised by processTouchRelease alone. `used` on their destructors dates from
// before that function was matched; retail keeps this file's weak copies of them and of the vtables.
class EvStickReleased : public IEvent {
public:
    EvStickReleased(float value, float offset) : IEvent(8), displacement(value), displacementX(offset) {}
    virtual __attribute__((used)) ~EvStickReleased() {}

private:
    float displacement;   // +8
    float displacementX;  // +12
};

class EvLeftRightStickReleased : public IEvent {
public:
    EvLeftRightStickReleased(bool value, float offset) : IEvent(10), released(value), displacementX(offset) {}
    virtual __attribute__((used)) ~EvLeftRightStickReleased() {}

private:
    bool released;        // +8
    float displacementX;  // +12
};

class EvUpDownStickReleased : public IEvent {
public:
    EvUpDownStickReleased(bool value, float offset) : IEvent(12), released(value), displacementX(offset) {}
    virtual __attribute__((used)) ~EvUpDownStickReleased() {}

private:
    bool released;        // +8
    float displacementX;  // +12
};

class Application {
public:
    static Application* GetInstance();
    void GetScreenScaleFactors(float& x, float& y) const;
};

template <class T>
struct Point2D {
    virtual ~Point2D() {}

    T x;
    T y;
};

template struct Point2D<short>;

// irr::core::vector2d<f32> / dimension2d<f32> / rect<f32> shapes for the element's region.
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
    virtual long getTouchIDInitiatedInRegion(const HudTouchRegion& region); // slot 14 (+56)
    virtual void unknownTouchScreenSlot15();
    virtual const Point2D<short>* getTouchPoint(long id) const;       // slot 16 (+64)
    virtual const Point2D<short>* getFirstTouchPoint(long id) const;  // slot 17 (+68)
    virtual void unknownTouchScreenSlot18();
    virtual Point2D<short> getTouchDisplacement(long id) const;       // slot 19 (+76)
};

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
    const SpriteFrame* GetFrame(int frame) const;
    const SpriteFModule* GetFModule(int fmodule) const;
    const SpriteModule* GetModule(int module) const;
    void PaintFrame(int frame, int x, int y, int flags) const;
};

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double) = 0;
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
    virtual void processTouch(long) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    HudElement(ASprite* sprite, int frame, bool hand);
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide()
    {
        flags &= ~3u;
        wasInRegionLastFrame = false;
    }
    virtual void show() { flags |= 1; }
    virtual bool isVisible() const { return flags & 1; }
    virtual bool isBlinking() const { return (flags >> 4) & 1; }
    virtual HudTouchRegion getTouchRegion();
    virtual void reset();
    virtual void setHand(bool value)
    {
        if (value) flags |= 8;
        else flags &= ~8u;
    }
    virtual void processTouch(long);
    virtual void processTouchRelease();
    virtual bool isUsed() const { return (flags >> 1) & 1; }
    virtual void setUsed(bool value)
    {
        if (value) flags |= 2;
        else flags &= ~2u;
    }
    virtual void draw() const {}
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;

    void setAlpha() const;
    void resetAlpha() const;

protected:
    unsigned int flags;        // +12
    HudTouchRegion touch;      // +16
    float positionX;           // +32
    float positionY;           // +36
    bool wasInRegionLastFrame; // +40
    ASprite* sprite;           // +44
    int baseFrame;             // +48
    unsigned char unobserved52[12];
    int touchTime;             // +64
    unsigned char unobserved68[16];
    int alpha;                 // +84
};

typedef char HudElementExtent[sizeof(HudElement) == 88 ? 1 : -1];

class AnalogStick : public HudElement {
public:
    enum Mode { Mode0, Mode1, Mode2, ModeForceWidth = 0x7fffffff };

    AnalogStick(ASprite* sprite, int baseFrame, int knobFrame);
    virtual ~AnalogStick() {}
    virtual void update(double elapsed);
    virtual void reset();
    virtual void draw2d() const;
    virtual void processTouch(long id);
    virtual void processTouchRelease();
    void switchMode(Mode value);

private:
    unsigned char unobserved88[92 - 88];
    int stickRadius;                        // +92
    float displacement;                     // +96
    bool releasedHorizontal;                // +100
    bool releasedVertical;                  // +101
    unsigned char unobserved102[2];
    float displacementX;                    // +104
    float knobX;                            // +108
    float knobY;                            // +112
    float knobCenterX, knobCenterY;         // +116
    float drawPositionX, drawPositionY;     // +124
    Mode mode;                              // +132
    int knobFrame;                          // +136
};

void AnalogStick::switchMode(Mode value)
{
    mode = value;
}

void AnalogStick::reset()
{
    flags &= ~2u;
    displacement = 0.0f;
    displacementX = 0.0f;
    knobX = 0.0f;
    knobY = 0.0f;
}

void AnalogStick::draw2d() const
{
    if (!(flags & 1))
        return;
    setAlpha();
    sprite->PaintFrame(baseFrame, 0, 0, 0);
    sprite->PaintFrame(knobFrame, static_cast<int>(knobX), static_cast<int>(knobY), 0);
    resetAlpha();
}

void AnalogStick::update(double)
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
    region.UpperLeftCorner.X = x * touch.UpperLeftCorner.X;
    region.UpperLeftCorner.Y = y * touch.UpperLeftCorner.Y;
    region.LowerRightCorner.X = x * touch.LowerRightCorner.X;
    region.LowerRightCorner.Y = y * touch.LowerRightCorner.Y;
    long id = screen->getTouchIDInitiatedInRegion(region);
    if (id != -1)
        processTouch(id);
    else
        processTouchRelease();
}

// Raises the release event of the current mode and centres the knob. The final flag test is
// outside the guarded block, as in processTouch.
void AnalogStick::processTouchRelease()
{
    if (flags & 1) {
        if (flags & 2) {
            if (mode == Mode0)
                EventManager::s_eventManager->raise(EvLeftRightStickReleased(releasedHorizontal, displacementX));
            else if (mode == Mode1)
                EventManager::s_eventManager->raise(EvUpDownStickReleased(releasedVertical, displacementX));
            else
                EventManager::s_eventManager->raise(EvStickReleased(displacement, displacementX));
        }
        knobX = 0.0f;
        knobY = 0.0f;
    }
    if (flags & 1) {
        flags &= ~2u;
        touchTime = 0;
        alpha = 255;
    }
}

// Moves the knob to the touch, clamped to the stick's radius, and raises the move event of
// the current mode. The final flag test is outside the guarded block: a hidden stick reaches
// it too. Mode0 only moves horizontally and Mode1 only vertically. As in the
// reference project, the drawing position's Y is offset by the first touch's x.
void AnalogStick::processTouch(long id)
{
    Application* application = Application::GetInstance();
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    application->GetScreenScaleFactors(scaleX, scaleY);
    if (flags & 1) {
        TouchScreenBase* screen = TouchScreenBase::s_touchScreenBase;
        const Point2D<short>* current = screen->getTouchPoint(id);
        if (!current)
            return;
        Point2D<short> touchDisplacement = screen->getTouchDisplacement(id);
        const Point2D<short>* first = screen->getFirstTouchPoint(id);
        if (!first)
            first = current;

        const float positionY = static_cast<float>(current->y - first->x) + knobCenterY;
        drawPositionX = knobCenterX + static_cast<float>(current->x - first->x);
        drawPositionY = positionY;

        int dy = static_cast<int>(static_cast<float>(first->y - current->y) / scaleX);
        int dx = static_cast<int>(static_cast<float>(current->x - first->x) / scaleY);
        if (mode == Mode0)
            dy = 0;
        else if (mode == Mode1)
            dx = 0;
        releasedHorizontal = dx > 0;
        releasedVertical = dy > 0;
        if (dx == 0 && dy == 0)
            return;

        if (dy == 0 && dx != 0) {
            const int radius = stickRadius;
            const int length = dx < 0 ? -dx : dx;
            if (radius < length) {
                const float sign = releasedHorizontal ? 1.0f : -1.0f;
                dx = static_cast<int>(sign * static_cast<float>(radius));
                displacementX = 1.0f;
            } else {
                const float offset = static_cast<float>(dx);
                const float extent = static_cast<float>(radius);
                const float fraction = offset / extent;
                displacementX = fraction > 0.0f ? fraction : -offset / extent;
            }
            displacement = dx > 0 ? -1.5707964f : 1.5707964f;
        } else if (dx == 0 && dy != 0) {
            const int radius = stickRadius;
            const int length = dy < 0 ? -dy : dy;
            if (radius < length) {
                const float sign = releasedVertical ? 1.0f : -1.0f;
                dy = static_cast<int>(sign * static_cast<float>(radius));
                displacementX = 1.0f;
            } else {
                const float offset = static_cast<float>(dy);
                const float extent = static_cast<float>(radius);
                const float fraction = offset / extent;
                displacementX = fraction > 0.0f ? fraction : -offset / extent;
            }
            displacement = dy > 0 ? 0.0f : 3.1415927f;
        } else {
            const float radius = static_cast<float>(stickRadius);
            const float offsetY = static_cast<float>(dy);
            float squares = offsetY * offsetY;
            const float offsetX = static_cast<float>(dx);
            const float squareX = offsetX * offsetX;
            squares += squareX;
            const float length = sqrtf(squares);
            if (radius < length) {
                const float scale = radius / length;
                displacementX = 1.0f;
                dy = static_cast<int>(offsetY * scale);
                dx = static_cast<int>(offsetX * scale);
            } else {
                displacementX = length / radius;
            }
            displacement = -atan2f(static_cast<float>(dx), static_cast<float>(dy));
        }

        if (mode == Mode0)
            EventManager::s_eventManager->raise(EvLeftRightStickMove(releasedHorizontal, displacementX));
        else if (mode == Mode1)
            EventManager::s_eventManager->raise(EvUpDownStickMove(releasedVertical, displacementX));
        else
            EventManager::s_eventManager->raise(EvStickMove(displacement, displacementX));
        knobX = static_cast<float>(dx);
        knobY = static_cast<float>(-dy);
    }
    if (flags & 1)
        flags |= 2;
}

// Reads the base and knob placement from the sprite. The touch region is a 140-unit
// square around the centre of the base.
AnalogStick::AnalogStick(ASprite* sprite, int baseFrame, int knobFrame)
    : HudElement(sprite, baseFrame, true), displacement(0.0f), releasedHorizontal(false), releasedVertical(false),
      displacementX(0.0f), knobX(0.0f), knobY(0.0f), knobCenterX(0.0f), knobCenterY(0.0f),
      drawPositionX(0.0f), drawPositionY(0.0f), mode(Mode2), knobFrame(knobFrame)
{
    const SpriteFrame* baseSpriteFrame = this->sprite->GetFrame(this->baseFrame);
    const SpriteFModule* base = this->sprite->GetFModule(baseSpriteFrame->firstFModule);
    const float baseY = base->y;
    const float baseX = base->x;
    positionX = baseX;
    positionY = baseY;
    const SpriteModule* baseModule = this->sprite->GetModule(base->module);
    touch = HudTouchRegion(vector2df(base->x - 70 + baseModule->width / 2, base->y - 70 + baseModule->height / 2),
                           dimension2df(140.0f, 140.0f));

    const SpriteFrame* knobSpriteFrame = this->sprite->GetFrame(this->knobFrame);
    const SpriteFModule* knob = this->sprite->GetFModule(knobSpriteFrame->firstFModule);
    knobX = 0.0f;
    knobY = 0.0f;
    const SpriteModule* knobModule = this->sprite->GetModule(knob->module);
    const float centerY = (knobModule->height >> 1) + knob->y;
    const float centerX = (knobModule->width >> 1) + knob->x;
    knobCenterX = centerX;
    knobCenterY = centerY;
    stickRadius = static_cast<int>(((baseModule->width >> 1) - (knobModule->width >> 1)) + 30.0f);
}
