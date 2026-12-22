// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/SwipeButton.cpp:18. See src/game/world/WCH-LICENSE.txt.
// Miami offsets: flags +12, sprite +44, frame +48.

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
};

class SwipeButton : public HudElement {
public:
    virtual ~SwipeButton();
    virtual void draw2d() const;

private:
    unsigned int flags;  // +12
    unsigned char unobserved16[28];
    ASprite* sprite;     // +44
    int frame;           // +48
};

void SwipeButton::draw2d() const
{
    if (flags & 1)
        sprite->PaintFrame(frame, 0, 0, 0);
}
