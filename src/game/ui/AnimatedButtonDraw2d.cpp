// Reconstructed from Miami retail assembly; structure follows
// gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/AnimatedButton.cpp:96 (Miami has no gray color path).
// See src/game/world/WCH-LICENSE.txt.

class AnimObject {
public:
    void Draw();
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

// HudElement primary vtable through isVisible (+20).
class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    void setAlpha() const;
    void resetAlpha() const;
};

class AnimatedButton : public HudElement {
public:
    virtual ~AnimatedButton();
    virtual void draw2d() const;

private:
    unsigned char unobserved12[80];
    AnimObject* animation;  // +92
};

void AnimatedButton::draw2d() const
{
    if (!isVisible())
        return;
    setAlpha();
    animation->Draw();
    resetAlpha();
}
