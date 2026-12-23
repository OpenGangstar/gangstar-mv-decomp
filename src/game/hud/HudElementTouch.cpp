// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/HudElement.cpp:47-78. See src/game/world/WCH-LICENSE.txt.
// Miami latches a pressed bit (flags bit 1) while visible, restarts the fade
// on release. getDrawingLayer and ReSetElemRegion moved to HudElement.cpp.

class HudElement {
public:
    void update(double elapsed);
    void processTouch(long id);
    void processTouchRelease();

private:
    unsigned char unobserved0[12];
    unsigned int flags;   // +12, bit 0 visible, bit 1 pressed
    float regionLeft;     // +16
    float regionTop;      // +20
    float regionRight;    // +24
    float regionBottom;   // +28
    unsigned char unobserved32[32];
    int fadeElapsed;      // +64
    unsigned char unobserved68[16];
    int alpha;            // +84
};

void __attribute__((weak)) HudElement::processTouch(long)
{
    if (flags & 1)
        flags |= 2;
}

void __attribute__((weak)) HudElement::processTouchRelease()
{
    if (flags & 1) {
        flags &= ~2u;
        fadeElapsed = 0;
        alpha = 255;
    }
}

void __attribute__((weak)) HudElement::update(double)
{
}
