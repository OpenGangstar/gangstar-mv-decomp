// SwipeButton::processTouch, reconstructed from Miami retail assembly.
// getSwipeDirection is TouchScreenBase vtable slot 20 (+80).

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
};

class SwipeButton : public HudElement {
public:
    virtual ~SwipeButton();
    virtual void processTouch(long touch);

private:
    unsigned int flags;  // +12
    unsigned char unobserved16[72];
    int swipeDirection;  // +88
};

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
