// Reconstructed from Miami retail assembly.
// WCH ToggleButton::processTouchRelease (src/game/ui/ToggleButton.cpp:62)
// toggles state; Miami forwards to VirtualButton and clears the byte at +97.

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

class VirtualButton : public HudElement {
public:
    virtual ~VirtualButton();
    virtual void processTouchRelease();

private:
    unsigned char unobserved12[85];

protected:
    bool unknown97;  // +97
};

class ToggleButton : public VirtualButton {
public:
    virtual ~ToggleButton();
    virtual void processTouchRelease();
};

void ToggleButton::processTouchRelease()
{
    VirtualButton::processTouchRelease();
    unknown97 = false;
}
