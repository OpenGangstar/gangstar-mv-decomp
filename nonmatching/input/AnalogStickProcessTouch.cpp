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
// Not defined here: processTouch and processTouchRelease (open, with their thunks), the
// constructors (open), the six stick-event destructors (reached only from the open functions),
// and the static initializer. Point2D<short>, whose destructors are also reached only from the
// open functions, is instantiated explicitly (folded in from the misc-2 pool worker).
// (reached only from the open functions).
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

class IEvent {
public:
    explicit IEvent(int eventId) : id(eventId) {}
    virtual ~IEvent() {}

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

struct TouchRegion {
    float left;
    float top;
    float right;
    float bottom;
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
    virtual long getTouchIDInitiatedInRegion(const TouchRegion& region); // slot 14 (+56)
    virtual void unknownTouchScreenSlot15();
    virtual const Point2D<short>* getTouchPoint(long id) const;       // slot 16 (+64)
    virtual const Point2D<short>* getFirstTouchPoint(long id) const;  // slot 17 (+68)
    virtual void unknownTouchScreenSlot18();
    virtual Point2D<short> getTouchDisplacement(long id) const;       // slot 19 (+76)
};

class ASprite {
public:
    void PaintFrame(int frame, int x, int y, int flags) const;
};

struct HudTouchRegion;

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
    TouchRegion touch;         // +16
    unsigned int unknown32;    // +32
    unsigned int unknown36;    // +36
    bool wasInRegionLastFrame; // +40
    ASprite* sprite;           // +44
    int baseFrame;             // +48
    unsigned char unobserved52[88 - 52];
};

typedef char HudElementExtent[sizeof(HudElement) == 88 ? 1 : -1];

class AnalogStick : public HudElement {
public:
    enum Mode { Mode0, Mode1, Mode2, ModeForceWidth = 0x7fffffff };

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
    float drawOriginX, drawOriginY;         // +116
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
    TouchRegion region;
    region.left = x * touch.left;
    region.top = y * touch.top;
    region.right = x * touch.right;
    region.bottom = y * touch.bottom;
    long id = screen->getTouchIDInitiatedInRegion(region);
    if (id != -1)
        processTouch(id);
    else
        processTouchRelease();
}

// Moves the knob to the touch, clamped to the stick's radius, and raises the move event of
// the current mode. Mode0 only moves horizontally and Mode1 only vertically. As in the
// reference project, the drawing position's Y is offset by the first touch's x.
void AnalogStick::processTouch(long id)
{
    Application* application = Application::GetInstance();
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    application->GetScreenScaleFactors(scaleX, scaleY);
    if (!(flags & 1))
        return;
    TouchScreenBase* screen = TouchScreenBase::s_touchScreenBase;
    const Point2D<short>* current = screen->getTouchPoint(id);
    if (!current)
        return;
    Point2D<short> touchDisplacement = screen->getTouchDisplacement(id);
    const Point2D<short>* first = screen->getFirstTouchPoint(id);
    if (!first)
        first = current;

    const float positionY = static_cast<float>(current->y - first->x) + drawOriginY;
    drawPositionX = drawOriginX + static_cast<float>(current->x - first->x);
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
        const int length = dx < 0 ? -dx : dx;
        const int radius = stickRadius;
        if (length > radius) {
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
        const int length = dy < 0 ? -dy : dy;
        const int radius = stickRadius;
        if (length > radius) {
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
    if (flags & 1)
        flags |= 2;
}
