// ToggleButton.cpp: one source for the retail translation unit ToggleButton.cpp (STT_FILE #3789,
// retail path Game/HUD/Elements/ToggleButton.cpp), verified in got-tools-v3.7 per-TU mode
// (miami_tu_v1). It merges ToggleButtonTouchDraw.cpp, ToggleButtonProcessTouchRelease.cpp,
// ToggleButtonCtor.cpp and the ToggleButton destructors from legacy-b's HudButtonDestructors.cpp.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/ToggleButton.h, ToggleButton.cpp and src/game/hud/HudElement.h (the WCH MIT notice is
// retained at src/game/world/WCH-LICENSE.txt), and reconstructed from Miami retail assembly.
// Miami differences:
// - ToggleButton derives from VirtualButton, built as a type-10 button. The extra constructor
//   argument is the inactive frame at +92, and the button starts switched on.
// - processTouch toggles, latched by the byte at +97; processTouchRelease forwards to
//   VirtualButton and clears the latch (WCH toggles on release).
// - The destructors are inline: the destructor stores the VirtualButton vtable before the
//   HudElement base destructor, and both are emitted WEAK through this file's vtable.
//
// HudElement's three interface bases are IUpdatable at +0, IDrawable at +4 and ITouchable at +8.
// Overriding their members makes GCC emit the retail non-virtual thunks (_ZThn4_ / _ZThn8_).
// processTouch is ToggleButton's key function, so this file emits _ZTV12ToggleButton.

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

class ASprite {
public:
    void PaintFrame(int frame, int x, int y, int flags) const;
};

struct HudTouchRegion;

namespace EvVButton {
struct ButtonType {
    enum Type { Type0 };
};
}  // namespace EvVButton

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
    virtual void update(double);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudTouchRegion getTouchRegion();
    virtual void reset();
    virtual void setHand(bool);
    virtual void processTouch(long);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
    virtual void setUsed(bool);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;

protected:
    unsigned int flags;  // +12, bit 0 = active
    unsigned char unobserved16[28];
    ASprite* sprite;     // +44
    unsigned char unobserved48[40];
};

class VirtualButton : public HudElement {
public:
    VirtualButton(ASprite* sprite, int frame, EvVButton::ButtonType::Type type, bool flag);
    virtual void update(double);
    virtual ~VirtualButton() {}
    virtual void processTouch(long touch);
    virtual void processTouchRelease();

private:
    unsigned char unobserved88[4];
};

class ToggleButton : public VirtualButton {
public:
    ToggleButton(ASprite* sprite, int frame, int inactiveFrame);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual void draw2d() const;
    virtual ~ToggleButton() {}

private:
    int inactiveFrame;  // +92
    bool toggled;       // +96
    bool touchLatched;  // +97
};

typedef char ToggleButtonLayout[sizeof(VirtualButton) == 92 ? 1 : -1];

void operator delete(void*) throw();

void ToggleButton::draw2d() const
{
    if (flags & 1) {
        if (toggled)
            HudElement::draw2d();
        else
            sprite->PaintFrame(inactiveFrame, 0, 0, 0);
    }
}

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

void ToggleButton::processTouchRelease()
{
    VirtualButton::processTouchRelease();
    touchLatched = false;
}

ToggleButton::ToggleButton(ASprite* sprite, int frame, int inactiveFrame)
    : VirtualButton(sprite, frame, static_cast<EvVButton::ButtonType::Type>(10), false),
      inactiveFrame(inactiveFrame), toggled(true), touchLatched(false)
{
}
