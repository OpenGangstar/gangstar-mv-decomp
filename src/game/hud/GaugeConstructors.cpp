// Gauge constructors.
// Class shapes adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/Gauge.h and HudElement.h. See src/game/world/WCH-LICENSE.txt.
// Miami's Gauge measures its fill from the first module of its frame. The
// sprite tables are unaligned, so their halfwords are read bytewise.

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

class ASprite {
public:
    const SpriteFrame* GetFrame(int frame) const;
    const SpriteFModule* GetFModule(int fmodule) const;
    const SpriteModule* GetModule(int module) const;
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
    virtual HudTouchRegion getTouchRegion() const;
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
    int unknown64;
    unsigned char unobserved68[20];
};

class Gauge : public HudElement {
public:
    Gauge(ASprite* sprite, int frame, int fillFrame, int overlayFrame);
    virtual void update(double elapsed);
    virtual ~Gauge();

protected:
    int fillWidth;        // +88
    int fillHeight;       // +92
    int fillLeft;         // +96
    int fillRight;        // +100
    int lastValue;        // +104
    int targetValue;      // +108
    double blinkElapsed;  // +112
    bool hideFill;        // +120
    bool blinking;        // +121
    int blinkPeriod;      // +124
    int blinkFrame;       // +128
    int unknown132;
    int fillFrame;        // +136
    int overlayFrame;     // +140
};

Gauge::Gauge(ASprite* sprite, int frame, int fill, int overlay)
    : HudElement(sprite, frame, true),
      fillLeft(0), fillRight(0), lastValue(-1), targetValue(-1),
      blinkElapsed(0.0), hideFill(false), blinking(false),
      blinkPeriod(250), blinkFrame(-1), fillFrame(fill), overlayFrame(overlay)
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
