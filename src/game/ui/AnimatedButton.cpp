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
// is anchored in WeaponSelector.cpp and selected there. The constructors set the touch
// region from the animation's first frame module; the user-defined vector2df copy
// constructor matters for the store order.

class ASprite;

void* CustomAlloc(unsigned int size, const char* file, int line, int flags);

inline void* operator new(unsigned int size, const char* file, int line, int flags)
{
    return CustomAlloc(size, file, line, flags);
}

namespace EvVButton {
namespace ButtonType {
enum Type { Type0 };
}
}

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

class AnimObject {
public:
    AnimObject();
    ~AnimObject();
    void Draw();
    void UpdateFrame(float elapsed);
    void SetAnim(int anim);

private:
    unsigned char unknown0[40];

public:
    ASprite* sprite;  // +40
};

// Sprite tables are unaligned, so their halfwords are read bytewise.
struct SpriteFrame {
    unsigned char unknown0[20];
    short firstFModule;  // +20
} __attribute__((packed));

struct SpriteFModule {
    unsigned short module;  // +0
    short x;                // +2
    short y;                // +4
} __attribute__((packed));

struct SpriteModule {
    unsigned char unknown0[6];
    short width;   // +6
    short height;  // +8
} __attribute__((packed));

class ASprite {
public:
    int GetFrameFromAFrame(int animation, int aframe) const;
    const SpriteFrame* GetFrame(int frame) const;
    const SpriteFModule* GetFModule(int fmodule) const;
    const SpriteModule* GetModule(int module) const;
};

// irr::core::vector2d<f32> / dimension2d<f32> / rect<f32> shapes for the touch region.
struct vector2df {
    vector2df(float x, float y) : X(x), Y(y) {}
    vector2df(const vector2df& other) : X(other.X), Y(other.Y) {}
    vector2df& operator=(const vector2df& other)
    {
        X = other.X;
        Y = other.Y;
        return *this;
    }
    float X;
    float Y;
};

struct dimension2df {
    dimension2df(float width, float height) : Width(width), Height(height) {}
    float Width;
    float Height;
};

struct HudTouchRegion {
    HudTouchRegion(const vector2df& position, const dimension2df& size)
        : UpperLeftCorner(position), LowerRightCorner(position.X + size.Width, position.Y + size.Height) {}
    vector2df UpperLeftCorner;
    vector2df LowerRightCorner;
};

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
    unsigned int flags;          // +12
    HudTouchRegion touchRegion;  // +16
    unsigned char unknown32[12];
    ASprite* sprite;             // +44
    unsigned char unknown48[40];
};

class VirtualButton : public HudElement {
public:
    VirtualButton(ASprite* sprite, int frame, EvVButton::ButtonType::Type type, bool hand);
    virtual ~VirtualButton() {}
    virtual void update(double elapsed);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();

protected:
    int buttonType;  // +88
};

class AnimatedButton : public VirtualButton {
public:
    AnimatedButton(ASprite* sprite, int animationIndex, EvVButton::ButtonType::Type type, bool hand);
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

AnimatedButton::AnimatedButton(ASprite* sprite, int animationIndex, EvVButton::ButtonType::Type type, bool hand)
    : VirtualButton(sprite, animationIndex, type, hand)
{
    animation = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\HUD\\Elements\\AnimatedButton.cpp", 17, 1) AnimObject();
    animation->sprite = sprite;
    animation->SetAnim(animationIndex);
    int frameIndex = this->sprite->GetFrameFromAFrame(animationIndex, 0);
    const SpriteFrame* frameData = this->sprite->GetFrame(frameIndex);
    const SpriteFModule* part = this->sprite->GetFModule(frameData->firstFModule);
    const SpriteModule* module = this->sprite->GetModule(part->module);
    touchRegion = HudTouchRegion(vector2df(part->x, part->y), dimension2df(module->width, module->height));
}
