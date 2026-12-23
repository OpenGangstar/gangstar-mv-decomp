// Gauge.cpp: one source for the retail translation unit Gauge.cpp (STT_FILE #3294),
// verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the former units
// Gauge.cpp (with GaugeLayout.h), GaugeFlash.cpp and GaugeConstructors.cpp, plus the
// Gauge parts of GaugeSubclassStructors.cpp and HudGaugeThunks.cpp, on one class view.
// Functions appear in retail address order.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/Gauge.cpp, Gauge.h and HudElement.h. See src/game/world/WCH-LICENSE.txt.
// Miami adds timed flashing (triggerFlash/update/flash), a clip rectangle for the fill
// and an optional overlay frame, and measures its fill from the first module of its
// frame.
//
// HudElement derives from IUpdatable, IDrawable (+4) and ITouchable (+8); its virtual
// order is read from retail _ZTV10HudElement. Gauge's key function is update, so
// _ZTV5Gauge is emitted here (an uncredited extra).

// The sprite tables are unaligned, so their halfwords are read bytewise.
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

struct SpriteFrame {
    unsigned char unknown0[20];
    short firstFModule;  // +20
} __attribute__((packed));

struct SpriteFModule {
    unsigned short module;  // +0
} __attribute__((packed));

struct SpriteModule {
    unsigned char unknown0[6];
    short width;   // +6
    short height;  // +8
} __attribute__((packed));

// Clip rectangle fields observed at ASprite+36..+48.
class ASprite {
public:
    const SpriteFrame* GetFrame(int frame) const;
    const SpriteFModule* GetFModule(int fmodule) const;
    const SpriteModule* GetModule(int module) const;
    void PaintFrame(int frame, int x, int y, int flags) const;

    void setClip(int left, int top, int right, int bottom)
    {
        clipLeft = left;
        clipTop = top;
        clipRight = right;
        clipBottom = bottom;
    }

    unsigned char unobserved0[36];
    int clipLeft;   // +36
    int clipTop;    // +40
    int clipRight;  // +44
    int clipBottom; // +48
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

struct HudTouchRegion {
    float coordinates[4];
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    HudElement(ASprite* sprite, int frame, bool hand);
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
    void setAlpha() const;
    void resetAlpha() const;

    void poke()
    {
        fadeElapsed = 0;
        alpha = 255;
    }

protected:
    unsigned int flags;          // +12
    HudTouchRegion touchRegion;  // +16
    float unknown32;
    float unknown36;
    bool wasInRegionLastFrame;   // +40
    ASprite* sprite;             // +44
    int frame;                   // +48
    int unknown52;
    int unknown56;
    int unknown60;
    int fadeElapsed;             // +64
    unsigned char unobserved68[16];
    int alpha;                   // +84
};

class Gauge : public HudElement {
public:
    Gauge(ASprite* sprite, int frame, int fillFrame, int overlayFrame);
    virtual void update(double elapsed);
    virtual ~Gauge();
    virtual void draw2d() const;
    void setPercentage(float percentage);
    void flash(double elapsed);
    void triggerFlash(int period, int duration);

protected:
    int fillWidth;           // +88
    int fillHeight;          // +92
    int fillLeft;            // +96
    int fillTop;             // +100
    int fillRight;           // +104
    int fillBottom;          // +108
    double blinkElapsed;     // +112
    bool flashOn;            // +120
    bool flashing;           // +121
    int flashPeriod;         // +124
    int flashDuration;       // +128, -1 = forever
    unsigned int flashStart; // +132
    int fillFrame;           // +136
    int overlayFrame;        // +140
};

// Timer reached through Application+0x179bc, then +32; slot +16 returns
// the current time in milliseconds.
class ITimer {
public:
    virtual void unobservedSlot0();
    virtual void unobservedSlot4();
    virtual void unobservedSlot8();
    virtual void unobservedSlot12();
    virtual unsigned int getTime();
};

struct ApplicationDevice {
    unsigned char unobserved0[32];
    ITimer* timer; // +32
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unobserved0[0x179bc];
    ApplicationDevice* device; // +0x179bc
};

void Gauge::setPercentage(float percentage)
{
    const float width = fillWidth;
    fillRight = static_cast<int>(width - width * percentage);
}

// Toggles the fill every flash period; a full on/off cycle resets the accumulated time.
void Gauge::flash(double elapsed)
{
    poke();
    blinkElapsed = elapsed + blinkElapsed;
    if (blinkElapsed >= flashPeriod * 2) {
        flashOn = false;
        blinkElapsed = 0.0;
    } else if (blinkElapsed >= flashPeriod) {
        flashOn = true;
    }
}

void Gauge::triggerFlash(int period, int duration)
{
    flashDuration = duration;
    flashPeriod = period;
    flashing = period != 0;
    flashStart = Application::GetInstance()->device->timer->getTime();
}

void Gauge::update(double elapsed)
{
    if (!flashing) {
        flashOn = false;
        return;
    }
    const unsigned int now = Application::GetInstance()->device->timer->getTime();
    if (flashDuration != -1 && now >= flashDuration + flashStart)
        flashOn = false;
    else
        flash(elapsed);
}

void Gauge::draw2d() const
{
    HudElement::draw2d();
    setAlpha();
    if (!flashOn) {
        sprite->setClip(fillLeft, fillTop, fillRight, fillBottom);
        sprite->PaintFrame(fillFrame, 0, 0, 0);
        sprite->setClip(0, 0, -1, -1);
    }
    if (overlayFrame >= 0)
        sprite->PaintFrame(overlayFrame, 0, 0, 0);
    resetAlpha();
}

Gauge::~Gauge() {}

Gauge::Gauge(ASprite* sprite, int frame, int fill, int overlay)
    : HudElement(sprite, frame, true),
      fillLeft(0), fillTop(0), fillRight(-1), fillBottom(-1),
      blinkElapsed(0.0), flashOn(false), flashing(false),
      flashPeriod(250), flashDuration(-1), fillFrame(fill), overlayFrame(overlay)
{
    unknown56 = 6000;
    unknown60 = 1000;
    unknown52 = 0;
    const SpriteFrame* spriteFrame = this->sprite->GetFrame(this->frame);
    const SpriteFModule* fmodule = this->sprite->GetFModule(spriteFrame->firstFModule);
    const SpriteModule* module = this->sprite->GetModule(fmodule->module);
    fillWidth = module->width;
    fillHeight = module->height;
}
