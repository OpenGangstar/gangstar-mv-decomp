// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/SlideControl.cpp:165. See src/game/world/WCH-LICENSE.txt.
//
// Miami draws the track frame and the knob frame under the HUD alpha,
// without the WCH colour-array setup. Partial ABI views only.

class ASprite {
public:
    void PaintFrame(int frame, int x, int y, int flags) const;
};

class HudElement {
public:
    void setAlpha() const;
    void resetAlpha() const;

protected:
    void* vtable;
    unsigned char unknown4[8];
    unsigned int flags; // +12
};

class SlideControl : public HudElement {
public:
    void draw2d() const;

private:
    unsigned char unknown16[28];
    ASprite* sprite;    // +44
    int trackFrame;     // +48
    unsigned char unknown52[60];
    float knobX;        // +112
    float knobY;        // +116
    unsigned char unknown120[12];
    int knobFrame;      // +132
};

void SlideControl::draw2d() const
{
    if (!(flags & 1))
        return;

    setAlpha();
    sprite->PaintFrame(trackFrame, 0, 0, 0);
    sprite->PaintFrame(knobFrame, static_cast<int>(knobX), static_cast<int>(knobY), 0);
    resetAlpha();
}
