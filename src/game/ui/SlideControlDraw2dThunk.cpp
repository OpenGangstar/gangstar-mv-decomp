// SlideControl::draw2d non-virtual thunk (+4). Source copied from the
// legacy-b worker's verified unit slide-control-draw2d with the interface
// bases added; only the thunk is credited to this unit.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/SlideControl.cpp:165. See src/game/world/WCH-LICENSE.txt.
//
// Miami draws the track frame and the knob frame under the HUD alpha,
// without the WCH colour-array setup. Partial ABI views only.

class ASprite {
public:
    void PaintFrame(int frame, int x, int y, int flags) const;
};

// Interface bases of the Miami HUD elements: primary at +0, drawable at +4,
// touchable at +8.
class HudThunkPrimary {
public:
    virtual ~HudThunkPrimary();
};

class HudThunkDrawable {
public:
    virtual ~HudThunkDrawable();
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
};

class HudThunkTouchable {
public:
    virtual void processTouch(long) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class HudElement : public HudThunkPrimary, public HudThunkDrawable, public HudThunkTouchable {
public:
    virtual ~HudElement();
    void setAlpha() const;
    void resetAlpha() const;

protected:
    unsigned int flags; // +12
};

class SlideControl : public HudElement {
public:
    virtual ~SlideControl();
    virtual void draw2d() const;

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
