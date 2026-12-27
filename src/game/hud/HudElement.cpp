// HudElement.cpp: one source for the retail translation unit HudElement.cpp
// (STT_FILE #3378, Game/HUD/Elements), verified in per-TU mode (miami_tu_v1). It merges the
// HudElement bodies of the former units HudElement.cpp, HudElementTouch.cpp,
// HudElementConstructors.cpp, HudElementDestructors.cpp (the retired
// miami_hud_element_dtors_v1 profile), HudElementResetAlpha.cpp, HudElementDraw2d.cpp and
// HudElementDraw2dThunk.cpp, and ui-1's unintegrated getDrawingLayer thunk, on one class
// view. Functions appear in retail address order.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/HudElement.cpp, HudElement.h and src/game/core/FrameInterfaces.h. The
// upstream MIT notice is retained in ../rendering/WCH-LICENSE.txt. Miami starts the word at
// +52 at 100, adds three cleared words at +56..+64, latches a pressed bit (flags bit 1)
// while visible, draws on layer 1 and rescales the touch region.
//
// Class view: HudElement derives from IUpdatable (+0), IDrawable (+4) and ITouchable (+8)
// and fills the retail 17-slot primary vtable. The destructor, the key function, is
// defined here, so this file emits _ZTV10HudElement: an uncredited data extra that
// justifies the class-inline (retail-WEAK) update selection (comdat_referrers). The inline
// interface destructors and vtables are emitted as uncredited COMDAT extras (foreign
// COMDATs: retail keeps those copies in StateMachine.cpp). The other
// retail-WEAK virtuals (hide, show, isVisible, isBlinking, reset, setHand, processTouch,
// processTouchRelease, isUsed, setUsed, draw) are emitted by another unit and are only
// declared here.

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

// Corner colour of a sprite, as glitch::video::SColor stores it.
struct SpriteColor {
    void set(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
    {
        a = alpha;
        b = blue;
        g = green;
        r = red;
    }
    unsigned char b, g, r, a;
};

class ASprite {
public:
    void PaintFrame(int frame, int x, int y, int flags) const;

    static SpriteColor* s_global_color;
};

class Timer {
public:
    virtual void unknownTimerSlot0();
    virtual void unknownTimerSlot1();
    virtual void unknownTimerSlot2();
    virtual void unknownTimerSlot3();
    virtual unsigned int getTime();
};

struct TimeSource {
    unsigned char unobserved0[32];
    Timer* timer;                       // +32
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unobserved0[0x179bc];
    TimeSource* timeSource;             // +0x179bc
};

class CHudManager {
public:
    bool isInSniperHud() const;
    bool isInCameraHud() const;
    static CHudManager* const s_hudManager;
};

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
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
    virtual void processTouch(long touch) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

// Four returned coordinates; their original rectangle type remains provisional.
struct HudTouchRegion {
    float coordinates[4];
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    HudElement(ASprite* sprite, int frame, bool hand);
    virtual ~HudElement();
    virtual void update(double) {}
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

    void SetElemRegion(float first, float second, float third, float fourth);
    void ReSetElemRegion(float scaleX, float scaleY);
    void setAlpha() const;
    void resetAlpha() const;
    void blink(bool enabled, bool force);
    void setWasInRegionLastFrame(bool value);

    static int s_dt;

protected:
    unsigned int flags;          // +12, bit 0 visible, bit 1 pressed, bit 4 blinking, bit 5 translucent
    HudTouchRegion touchRegion;  // +16
    float unknown32;
    float unknown36;
    bool wasInRegionLastFrame;   // +40
    ASprite* sprite;             // +44
    int frame;                   // +48
    int minimumAlpha;                // +52
    unsigned int fadeDelay;          // +56
    int fadeDuration;                // +60
    mutable unsigned int fadeTimer;  // +64
    mutable SpriteColor colors[4];   // +68
    mutable int alpha;               // +84
};

typedef char HudElementExtent[sizeof(HudElement) == 88 ? 1 : -1];

// ---------------------------------------------------------------------------
// Bodies, retail address order.

HudElement::HudElement(ASprite* value, int firstFrame, bool hand)
    : flags(8), touchRegion(), unknown32(0.0f), unknown36(0.0f),
      sprite(value), frame(firstFrame), minimumAlpha(100),
      fadeDelay(0), fadeDuration(0), fadeTimer(0)
{
    if (hand) flags = 4;
}

HudElement::~HudElement()
{
}

HudTouchRegion HudElement::getTouchRegion()
{
    HudTouchRegion result;
    result.coordinates[0] = touchRegion.coordinates[0];
    result.coordinates[1] = touchRegion.coordinates[1];
    result.coordinates[2] = touchRegion.coordinates[2];
    result.coordinates[3] = touchRegion.coordinates[3];
    return result;
}

void HudElement::SetElemRegion(float first, float second, float third, float fourth)
{
    touchRegion.coordinates[0] = first;
    touchRegion.coordinates[1] = second;
    touchRegion.coordinates[2] = third;
    touchRegion.coordinates[3] = fourth;
}

void HudElement::ReSetElemRegion(float scaleX, float scaleY)
{
    touchRegion.coordinates[0] = touchRegion.coordinates[0] * scaleX;
    touchRegion.coordinates[1] = touchRegion.coordinates[1] * scaleY;
    touchRegion.coordinates[2] = touchRegion.coordinates[2] * scaleX;
    touchRegion.coordinates[3] = touchRegion.coordinates[3] * scaleY;
}

void HudElement::resetAlpha() const
{
    ASprite::s_global_color = 0;
}

int HudElement::getDrawingLayer() const
{
    return 1;
}

void HudElement::blink(bool enabled, bool force)
{
    if ((isVisible() || force) && enabled) flags |= 16;
    else flags &= ~16u;
}

void HudElement::setWasInRegionLastFrame(bool value)
{
    wasInRegionLastFrame = value;
}

// Picks the alpha and the tint of the element for this frame: translucent (bit 5), blinking (bit 4) or
// fading out after a delay. The sniper and camera HUDs keep an alpha of 200.
void HudElement::setAlpha() const
{
    const unsigned int time = Application::GetInstance()->timeSource->timer->getTime();
    if (flags & 0x20) {
        colors[0].set(160, 255, 255, 255);
        colors[1].set(160, 255, 255, 255);
        colors[2].set(160, 255, 255, 255);
        colors[3].set(160, 255, 255, 255);
    } else if (flags & 0x10) {
        if (time & 0x100) {
            alpha = 255;
            colors[0].set(255, 51, 255, 255);
            colors[1].set(255, 51, 255, 255);
            colors[2].set(255, 51, 255, 255);
            colors[3].set(255, 51, 255, 255);
        } else {
            if (CHudManager::s_hudManager->isInSniperHud() || CHudManager::s_hudManager->isInCameraHud())
                alpha = 200;
            else
                alpha = minimumAlpha;
            colors[0].set(alpha, 255, 255, 255);
            colors[1].set(alpha, 255, 255, 255);
            colors[2].set(alpha, 255, 255, 255);
            colors[3].set(alpha, 255, 255, 255);
        }
    } else if ((flags & 6) == 4) {
        if (fadeTimer < fadeDelay) {
            fadeTimer += s_dt;
            alpha = 255;
            return;
        }
        const float step = 255.0f / fadeDuration * s_dt;
        alpha = static_cast<int>(alpha - step);
        if (minimumAlpha > 0
            && (CHudManager::s_hudManager->isInSniperHud() || CHudManager::s_hudManager->isInCameraHud())) {
            if (alpha <= 200)
                alpha = 200;
        } else if (alpha <= minimumAlpha) {
            alpha = minimumAlpha;
        }
        colors[0].set(alpha, 255, 255, 255);
        colors[1].set(alpha, 255, 255, 255);
        colors[2].set(alpha, 255, 255, 255);
        colors[3].set(alpha, 255, 255, 255);
    } else {
        alpha = 255;
        return;
    }
    ASprite::s_global_color = colors;
}

void HudElement::draw2d() const
{
    if (!(flags & 1))
        return;
    setAlpha();
    sprite->PaintFrame(frame, 0, 0, 0);
    resetAlpha();
}

int HudElement::s_dt = 0;
