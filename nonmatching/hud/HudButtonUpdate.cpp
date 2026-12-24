// Nonmatching candidate for SlideControl::update and VirtualButton::update;
// see HudButtonUpdate.md. The destructors in this file match (production copy:
// src/game/hud/HudButtonDestructors.cpp).
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/HudElement.h and the touch-control class declarations.
// The upstream MIT notice is retained in src/game/hud/WCH-LICENSE.txt.
// Miami's ToggleButton derives from VirtualButton: its destructor stores the
// VirtualButton vtable before the HudElement base destructor.
// SlideControl::update and VirtualButton::update are reconstructed from the
// Miami listing: when the element is enabled (flags bit 0), the scaled touch
// rectangle (+16..+28) is checked against TouchScreenBase vtable +0x38.
#define VSLOT(n) virtual void slot##n();

class ASprite;
struct HudTouchRegion;

class Application {
public:
    static Application* GetInstance();
    void GetScreenScaleFactors(float& x, float& y) const;
};

struct TouchRect {
    float x;
    float y;
    float width;
    float height;
};

class TouchScreenBase {
public:
    static TouchScreenBase* s_touchScreenBase;

    VSLOT(0) VSLOT(1) VSLOT(2) VSLOT(3) VSLOT(4) VSLOT(5) VSLOT(6)
    VSLOT(7) VSLOT(8) VSLOT(9) VSLOT(10) VSLOT(11) VSLOT(12) VSLOT(13)
    virtual int getTouch(const TouchRect& rect);       // vtable +0x38
    virtual int getHeldTouch(const TouchRect& rect);   // vtable +0x3c, name provisional
};

class IUpdatable {
public:
    virtual ~IUpdatable();
    virtual void update(double) = 0;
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
    virtual void processTouch(long) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudTouchRegion getTouchRegion();
    virtual void reset();
    virtual void setHand(bool);
    virtual void processTouch(long);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
    virtual void setUsed(bool);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;

protected:
    // Named fields are the ones the update functions use; names are provisional.
    unsigned int flags;          // +12
    float x;                     // +16
    float y;                     // +20
    float width;                 // +24
    float height;                // +28
    unsigned char unknown20[8];
    bool held;                   // +40
    unsigned char unknown29[47];
};

typedef char HudElementSize[sizeof(HudElement) == 88 ? 1 : -1];

// The destructors are inline in the class, as their deleting destructors
// contain the whole body. SlideControl::reset and
// ToggleButton::processTouchRelease are defined here as empty stand-ins for
// the retail key functions that emit those vtables, as is
// SwipeButton::update (its real body is owned elsewhere). The stand-ins add
// no slot and are not matched.
class SlideControl : public HudElement {
public:
    virtual void update(double);
    virtual void reset();
    virtual ~SlideControl() {}
};

class SwipeButton : public HudElement {
public:
    virtual void update(double);
    virtual ~SwipeButton() {}
};

class VirtualButton : public HudElement {
public:
    virtual void update(double);
    virtual ~VirtualButton() {}
};

class ToggleButton : public VirtualButton {
public:
    virtual void processTouchRelease();
    virtual ~ToggleButton() {}
};

void SlideControl::reset()
{
}

void SwipeButton::update(double)
{
}

void SlideControl::update(double)
{
    Application* application = Application::GetInstance();
    float scaleX = 0;
    float scaleY = 0;
    application->GetScreenScaleFactors(scaleX, scaleY);
    if (flags & 1) {
        TouchScreenBase* touchScreen = TouchScreenBase::s_touchScreenBase;
        TouchRect rect = { scaleX * x, scaleY * y, scaleX * width, scaleY * height };
        int touch = touchScreen->getTouch(rect);
        if (touch != -1)
            processTouch(touch);
        else
            processTouchRelease();
    }
}

void VirtualButton::update(double)
{
    Application* application = Application::GetInstance();
    float scaleX = 0;
    float scaleY = 0;
    application->GetScreenScaleFactors(scaleX, scaleY);
    if (flags & 1) {
        TouchScreenBase* touchScreen = TouchScreenBase::s_touchScreenBase;
        TouchRect rect = { scaleX * x, scaleY * y, scaleX * width, scaleY * height };
        int touch = touchScreen->getTouch(rect);
        if (touch != -1)
            processTouch(touch);
        else if (isUsed())
            processTouchRelease();
        held = touchScreen->getHeldTouch(rect) != -1;
    }
}

void ToggleButton::processTouchRelease()
{
}
