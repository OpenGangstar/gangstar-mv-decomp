// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/ToggleButton.h and ToggleButton.cpp:70. See
// src/game/world/WCH-LICENSE.txt. Miami toggles in processTouch, latched by
// the byte at +97 (cleared in processTouchRelease).

class ASprite {
public:
    void PaintFrame(int frame, int x, int y, int flags) const;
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
    virtual void draw2d() const;

protected:
    unsigned int flags;  // +12
    unsigned char unobserved16[28];
    ASprite* sprite;     // +44
};

class VirtualButton : public HudElement {
public:
    virtual ~VirtualButton();
    virtual void processTouch(long touch);
};

class ToggleButton : public VirtualButton {
public:
    virtual ~ToggleButton();
    virtual void processTouch(long touch);
    virtual void draw2d() const;

private:
    unsigned char unobserved48[44];
    int inactiveFrame;  // +92
    bool toggled;       // +96
    bool touchLatched;  // +97
};

void ToggleButton::processTouch(long touch)
{
    // Retail tests the active bit by sign after a 31-bit shift.
    if (static_cast<int>(flags << 31) < 0) {
        VirtualButton::processTouch(touch);
        if (!touchLatched)
            toggled = !toggled;
        touchLatched = true;
    }
}

void ToggleButton::draw2d() const
{
    if (flags & 1) {
        if (toggled)
            HudElement::draw2d();
        else
            sprite->PaintFrame(inactiveFrame, 0, 0, 0);
    }
}
