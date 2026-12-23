// AnimatedButton.cpp: one source for the retail translation unit AnimatedButton.cpp
// (STT_FILE #3135), verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the
// former units AnimatedButtonGrayOut.cpp, AnimatedButtonDraw2d.cpp,
// AnimatedButtonUpdate.cpp and the TU's part of AnimatedButtonDtor.cpp (D1, D0 and
// their thunks), HudWidgetAccessors.cpp (setAnim) and HudElement.cpp (reset), on one
// class view.
// Functions appear in retail address order.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/AnimatedButton.cpp and src/game/hud/HudElement.h; see
// src/game/world/WCH-LICENSE.txt. Miami has no gray color path, and
// AnimObject::UpdateFrame takes the elapsed time as float.
//
// HudElement's three interface bases are IUpdatable at +0, IDrawable at +4 and
// ITouchable at +8; the virtual order is read from retail _ZTV14AnimatedButton.
// HudElement and VirtualButton keep their key functions elsewhere, so their vtables
// are external. AnimatedButton's key function is update, so its vtable is emitted here
// (an uncredited extra) and is the comdat referrer of the inline (retail WEAK)
// HudElement::reset and the inline AnimatedButton destructors. The inline
// VirtualButton destructor restores the VirtualButton vtables before the HudElement
// base destructor runs; -finline-limit=72 keeps D1 out of line in D0. The WEAK D2 copy
// is anchored in WeaponSelector.cpp and selected there. The constructors are still
// open, and the retail static initializer (_GLOBAL__I_, anchor only) is not
// reconstructed.

class AnimObject {
public:
    ~AnimObject();
    void Draw();
    void UpdateFrame(float elapsed);
    void SetAnim(int anim);
};

struct HudTouchRegion;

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
    virtual void update(double elapsed);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudTouchRegion getTouchRegion();
    virtual void reset() { flags &= ~2u; }
    virtual void setHand(bool hand);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
    virtual void setUsed(bool used);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;

    void setAlpha() const;
    void resetAlpha() const;

protected:
    unsigned int flags;  // +12
};

class VirtualButton : public HudElement {
public:
    virtual ~VirtualButton() {}
    virtual void update(double elapsed);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();

protected:
    unsigned char unknown16[76];
};

class AnimatedButton : public VirtualButton {
public:
    virtual ~AnimatedButton()
    {
        delete animation;
        animation = 0;
    }
    virtual void update(double elapsed);
    virtual void draw2d() const;

    void grayOut(bool gray);
    void setAnim(int anim);

private:
    AnimObject* animation;  // +92
};

void AnimatedButton::grayOut(bool gray)
{
    if (gray)
        flags |= 32;
    else
        flags &= ~32u;
}

void AnimatedButton::setAnim(int value)
{
    animation->SetAnim(value);
}

void AnimatedButton::draw2d() const
{
    if (!isVisible())
        return;
    setAlpha();
    animation->Draw();
    resetAlpha();
}

void AnimatedButton::update(double elapsed)
{
    VirtualButton::update(elapsed);
    animation->UpdateFrame(elapsed);
}
