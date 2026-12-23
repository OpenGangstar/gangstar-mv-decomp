// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/HudElement.cpp:47-78. See src/game/world/WCH-LICENSE.txt.
// Miami draws on layer 1 and rescales the touch region. The inline
// processTouch/processTouchRelease copies are emitted by ArmorBar.cpp.
// on release. getDrawingLayer and ReSetElemRegion moved to HudElement.cpp.

class HudElement {
public:
    void update(double elapsed);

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

void __attribute__((weak)) HudElement::update(double)
{
}
