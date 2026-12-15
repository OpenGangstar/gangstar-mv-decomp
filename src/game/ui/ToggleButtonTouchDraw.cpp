// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/ToggleButton.h and ToggleButton.cpp:70. See
// src/game/world/WCH-LICENSE.txt. Miami toggles in processTouch, latched by
// the byte at +97 (cleared in processTouchRelease).

class ASprite {
public:
    void PaintFrame(int frame, int x, int y, int flags) const;
};

class HudElement {
public:
    void draw2d() const;

protected:
    unsigned char unobserved0[12];
    unsigned int flags;  // +12
    unsigned char unobserved16[28];
    ASprite* sprite;     // +44
};

class VirtualButton : public HudElement {
public:
    void processTouch(long touch);
};

class ToggleButton : public VirtualButton {
public:
    void processTouch(long touch);
    void draw2d() const;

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
