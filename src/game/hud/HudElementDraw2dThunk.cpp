// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/HudElement.cpp:91. See src/game/world/WCH-LICENSE.txt.
// Miami moves the colour selection into setAlpha()/resetAlpha() and paints
// the current frame at the origin.
// Unit hud-element-draw2d-thunk selects only the ARM thunk _ZThn4_NK10HudElement6draw2dEv
// that GCC emits with draw2d; the draw2d body (verified by the hud unit) is an uncredited
// extra definition placed at its retail address.

class ASprite {
public:
    void PaintFrame(int frame, int x, int y, int flags) const;
};

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double) = 0;
};

class IDrawable {
public:
    virtual ~IDrawable() {}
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
    virtual void draw2d() const;
    void setAlpha() const;
    void resetAlpha() const;

protected:
    unsigned int flags;   // +12, bit 0 = visible
    unsigned char unobserved16[28];
    ASprite* sprite;      // +44
    int frame;            // +48
};

void HudElement::draw2d() const
{
    if (!(flags & 1))
        return;
    setAlpha();
    sprite->PaintFrame(frame, 0, 0, 0);
    resetAlpha();
}
