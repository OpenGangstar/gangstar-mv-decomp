// SlideControl.cpp: one source for the retail translation unit SlideControl.cpp
// (STT_FILE #3651, retail path sources/Game/HUD/Elements/SlideControl.cpp), verified
// in per-TU mode (miami_tu_v1). It merges the former units SlideControlReset,
// SlideControlDraw2d and SlideControlDraw2dThunk on one class view. Functions appear
// in retail address order.
//
// Not selected here: processTouch and its +8 thunk (the body is unmatched; the
// verified thunk stays in unit slide-control-process-touch), and the unmatched
// update, processTouchRelease, constructors, destructors and static initializer.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/SlideControl.cpp:143 and :165, without the WCH colour-array setup. See
// src/game/world/WCH-LICENSE.txt.
//
// Class view: HudElement's interface bases are primary at +0, drawable at +4 and
// touchable at +8. Offsets are those of the retail loads and stores; gaps are
// unobserved.

class ASprite {
public:
    void PaintFrame(int frame, int x, int y, int flags) const;
};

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
    unsigned int flags;   // +12: bit 0 visible, bit 1 sliding
};

class SlideControl : public HudElement {
public:
    // processTouch is not matched yet; declared first, it is the key function here,
    // so the SlideControl vtable and the processTouch thunk stay out of this file.
    virtual void processTouch(long touch);
    virtual ~SlideControl();
    virtual void draw2d() const;
    void reset();

private:
    unsigned char unknown16[28];
    ASprite* sprite;      // +44
    int trackFrame;       // +48
    unsigned char unknown52[56];
    float knobOffset;     // +108
    float knobX;          // +112
    float knobY;          // +116
    unsigned char unknown120[12];
    int knobFrame;        // +132
};

// Stops sliding and recentres the knob.
void SlideControl::reset()
{
    flags &= ~2u;
    knobOffset = 0.0f;
    knobX = 0.0f;
    knobY = 0.0f;
}

// Draws the track and the knob with the element's alpha while visible.
void SlideControl::draw2d() const
{
    if (!(flags & 1))
        return;

    setAlpha();
    sprite->PaintFrame(trackFrame, 0, 0, 0);
    sprite->PaintFrame(knobFrame, static_cast<int>(knobX), static_cast<int>(knobY), 0);
    resetAlpha();
}
