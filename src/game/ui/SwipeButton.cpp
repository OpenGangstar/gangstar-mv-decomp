// Reconstructed from Miami retail assembly.
// SwipeButton.cpp translation unit (retail file symbol index 3714).
// draw2d is adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/SwipeButton.cpp:18,
// with the class declarations from src/game/hud/HudElement.h. See
// src/game/world/WCH-LICENSE.txt. The destructors are from legacy-b's unit.
// HudElement has three interface bases: IUpdatable at +0, IDrawable at +4
// and ITouchable at +8. Overriding their members makes GCC emit the retail
// non-virtual thunks (_ZThn4_ / _ZThn8_). The destructor is inline (weak),
// as in retail. draw2d is declared first so it is the key function that
// emits the vtable here, as retail does. processTouch takes the touch
// screen's swipe direction (TouchScreenBase vtable slot 20, +80) and
// consumes the touch point when there is one. The unit also carries
// glitch::ps::vHalf from the particle headers.
// Partial Miami ABI views; slot and field names are placeholders.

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

class ASprite {
public:
    void PaintFrame(int frame, int x, int y, int flags) const;
};

struct HudTouchRegion;

class TouchScreenBase {
public:
    virtual ~TouchScreenBase();
    virtual void update(double elapsed);
    virtual short getLeftBound() const = 0;
    virtual short getRightBound() const = 0;
    virtual short getTopBound() const = 0;
    virtual short getBottomBound() const = 0;
    virtual void getDimension0();
    virtual void getDimension1();
    virtual void touchBegan();
    virtual void touchMoved();
    virtual void touchEnded();
    virtual void touchCancelled();
    virtual void isRegionPressed();
    virtual void getTouchIDInitiatedInRegion();
    virtual void getTouchIDInRegion();
    virtual void getTouchPoint();
    virtual void getFirstTouchPoint();
    virtual void getNumPoints();
    virtual void getTouchDisplacement();
    virtual int getSwipeDirection(long id) const;  // +80

    void clearTouchPoint(long id);

    static TouchScreenBase* s_touchScreenBase;
};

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

protected:
    unsigned int flags;  // +12, bit 0: active
    unsigned char unobserved16[28];
    ASprite* sprite;     // +44
    int frame;           // +48
    unsigned char unobserved52[36];
};

class SwipeButton : public HudElement {
public:
    SwipeButton(ASprite* sprite, int frame);
    virtual void draw2d() const;
    virtual ~SwipeButton() {}
    virtual void update(double elapsed);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();

private:
    int swipeDirection;  // +88
};

void SwipeButton::processTouchRelease()
{
}

void SwipeButton::draw2d() const
{
    if (flags & 1)
        sprite->PaintFrame(frame, 0, 0, 0);
}

void SwipeButton::processTouch(long touch)
{
    if (flags & 1) {
        TouchScreenBase* touchScreen = TouchScreenBase::s_touchScreenBase;
        int direction = touchScreen->getSwipeDirection(touch);
        if (direction) {
            swipeDirection = direction;
            touchScreen->clearTouchPoint(touch);
        } else {
            swipeDirection = 0;
        }
    }
}
