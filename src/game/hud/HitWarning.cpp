// Adapted from pinned WCH HitWarning.cpp at
// 69988911f45f44aa0abe5305ed57be7161e1d984; MIT notice in ../rendering/WCH-LICENSE.txt.
//
// Translation unit Game/HUD/Elements/HitWarning.cpp (HitWarning.cpp#3351),
// in retail address order. Miami keeps the four tint colours in the object
// (+0x44) instead of a stack array; timers are at +0x58 and frames at
// +0x68. HudElement storage is only partly named. The constructors and destructors come from the former
// hit-warning-constructors and hit-warning-destructors units. The
// destructor is the key function, so this file emits _ZTV10HitWarning, as
// retail does.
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

namespace irr {
namespace video {
class SColor {
public:
    SColor() {}
    SColor(unsigned int a, unsigned int r, unsigned int g, unsigned int b)
    {
        this->a = a; this->r = r; this->g = g; this->b = b;
    }
    unsigned char b, g, r, a;
};
}
}

class ASprite {
public:
    static irr::video::SColor* s_global_color;
    void PaintFrame(int frame, int x, int y, int flags) const;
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

struct HudTouchRegion;

// Primary vptr at +0, IDrawable at +4, ITouchable at +8; 88 bytes.
class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    HudElement(ASprite* sprite, int frame, bool visible);
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudTouchRegion getTouchRegion();
    virtual void reset();
    virtual void setHand(bool hand);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
    virtual void setUsed(bool used);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;

protected:
    unsigned char unobserved12[0x2c - 12];
    ASprite* sprite;                       // +0x2c
    unsigned char unobserved30[0x44 - 0x30];
    mutable irr::video::SColor colors[4];  // +0x44
    unsigned char unobserved54[4];
};

class HitWarning : public HudElement {
public:
    HitWarning(ASprite* sprite, int firstFrame);
    virtual ~HitWarning();
    virtual void update(double elapsed);
    virtual void draw2d() const;

private:
    int timers[4];                         // +0x58
    int frames[4];                         // +0x68
};

typedef char HudElementExtent[sizeof(HudElement) == 88 ? 1 : -1];
typedef char HitWarningExtent[sizeof(HitWarning) == 120 ? 1 : -1];

void HitWarning::update(double elapsed)
{
    const int amount = static_cast<int>(elapsed * 0.51f);
    if (timers[0] > 0) timers[0] -= amount;
    if (timers[1] > 0) timers[1] -= amount;
    if (timers[2] > 0) timers[2] -= amount;
    if (timers[3] > 0) timers[3] -= amount;
}

void HitWarning::draw2d() const
{
    if (timers[0] > 0) {
        colors[0].a = timers[0]; colors[0].b = 255; colors[0].g = 255; colors[0].r = 255;
        colors[1].a = timers[0]; colors[1].b = 255; colors[1].g = 255; colors[1].r = 255;
        colors[2].a = timers[0]; colors[2].b = 255; colors[2].g = 255; colors[2].r = 255;
        colors[3].a = timers[0]; colors[3].b = 255; colors[3].g = 255; colors[3].r = 255;
        ASprite::s_global_color = colors;
        sprite->PaintFrame(frames[0], 0, 0, 0);
    }
    if (timers[1] > 0) {
        colors[0].a = timers[1]; colors[0].b = 255; colors[0].g = 255; colors[0].r = 255;
        colors[1].a = timers[1]; colors[1].b = 255; colors[1].g = 255; colors[1].r = 255;
        colors[2].a = timers[1]; colors[2].b = 255; colors[2].g = 255; colors[2].r = 255;
        colors[3].a = timers[1]; colors[3].b = 255; colors[3].g = 255; colors[3].r = 255;
        ASprite::s_global_color = colors;
        sprite->PaintFrame(frames[1], 0, 0, 0);
    }
    if (timers[2] > 0) {
        colors[0].a = timers[2]; colors[0].b = 255; colors[0].g = 255; colors[0].r = 255;
        colors[1].a = timers[2]; colors[1].b = 255; colors[1].g = 255; colors[1].r = 255;
        colors[2].a = timers[2]; colors[2].b = 255; colors[2].g = 255; colors[2].r = 255;
        colors[3].a = timers[2]; colors[3].b = 255; colors[3].g = 255; colors[3].r = 255;
        ASprite::s_global_color = colors;
        sprite->PaintFrame(frames[2], 0, 0, 0);
    }
    if (timers[3] > 0) {
        colors[0].a = timers[3]; colors[0].b = 255; colors[0].g = 255; colors[0].r = 255;
        colors[1].a = timers[3]; colors[1].b = 255; colors[1].g = 255; colors[1].r = 255;
        colors[2].a = timers[3]; colors[2].b = 255; colors[2].g = 255; colors[2].r = 255;
        colors[3].a = timers[3]; colors[3].b = 255; colors[3].g = 255; colors[3].r = 255;
        ASprite::s_global_color = colors;
        sprite->PaintFrame(frames[3], 0, 0, 0);
    }
    ASprite::s_global_color = 0;
}

HitWarning::~HitWarning()
{
}

HitWarning::HitWarning(ASprite* sprite, int firstFrame)
    : HudElement(sprite, firstFrame, true)
{
    frames[0] = firstFrame;
    timers[0] = 0;
    timers[1] = 0;
    timers[2] = 0;
    timers[3] = 0;
    frames[1] = firstFrame + 1;
    frames[2] = firstFrame + 2;
    frames[3] = firstFrame + 3;
}
