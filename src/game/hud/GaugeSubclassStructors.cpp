// Constructors and destructors of the Miami Gauge subclasses, plus the
// Gauge and HudScreen destructors.
// Adapted from gangstar-wch-decomp 69988911, src/game/hud/ArmorBar.cpp:43 and
// the Gauge/HudElement headers. See src/game/world/WCH-LICENSE.txt.
// HudElement derives from IUpdatable, IDrawable and ITouchable; its primary
// vtable group has 17 slots, IDrawable's 5 and ITouchable's 3 (ITouchable has
// no virtual destructor), so the secondary vptrs sit 76 and 104 bytes past the
// primary one. Only the interface counts matter here.

class ASprite;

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
    HudElement(ASprite* sprite, int frame, bool visible);
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual void show();
    virtual void unknownHudSlot0();
    virtual void unknownHudSlot1();
    virtual void unknownHudSlot2();
    virtual void unknownHudSlot3();
    virtual void unknownHudSlot4();
    virtual void unknownHudSlot5();
    virtual void unknownHudSlot6();
    virtual void unknownHudSlot7();
    virtual void unknownHudSlot8();
    virtual void unknownHudSlot9();
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;

protected:
    unsigned char unobserved12[44];
};

class Gauge : public HudElement {
public:
    Gauge(ASprite* sprite, int frame, int fillFrame, int overlayFrame);
    virtual void update(double elapsed);
    virtual ~Gauge();
    virtual void draw2d() const;

protected:
    int fillWidth;  // +56
    unsigned char unobserved60[84];
};

Gauge::~Gauge() {}

// HudScreen shares HudElement's vtable layout; its own members are not
// touched by the destructor.
class HudScreen : public HudElement {
public:
    virtual void update(double elapsed);
    HudScreen();
    virtual ~HudScreen();
};

HudScreen::~HudScreen() {}

class ArmorBar : public Gauge {
public:
    virtual void update(double elapsed);
    ArmorBar(ASprite* sprite, int frame, int fillFrame, int overlayFrame);
    virtual ~ArmorBar();
};

ArmorBar::~ArmorBar() {}

ArmorBar::ArmorBar(ASprite* sprite, int frame, int fillFrame, int overlayFrame)
    : Gauge(sprite, frame, fillFrame, overlayFrame)
{
}

class CarBar : public Gauge {
public:
    virtual void update(double elapsed);
    CarBar(ASprite* sprite, int frame, int fillFrame, int overlayFrame);
    virtual ~CarBar();
};

CarBar::~CarBar() {}

CarBar::CarBar(ASprite* sprite, int frame, int fillFrame, int overlayFrame)
    : Gauge(sprite, frame, fillFrame, overlayFrame)
{
}

class HealthBar : public Gauge {
public:
    virtual void update(double elapsed);
    HealthBar(ASprite* sprite, int frame, int fillFrame, int overlayFrame);
    virtual ~HealthBar();
};

HealthBar::~HealthBar() {}

HealthBar::HealthBar(ASprite* sprite, int frame, int fillFrame, int overlayFrame)
    : Gauge(sprite, frame, fillFrame, overlayFrame)
{
}

class SpyGauge : public Gauge {
public:
    virtual void update(double elapsed);
    SpyGauge(ASprite* sprite, int frame, int fillFrame, int overlayFrame, int markerFrame, int markerOffset);
    virtual ~SpyGauge();

private:
    int markerFrame;   // +144
    int markerOffset;  // +148
    int baseFrame;     // +152
};

SpyGauge::~SpyGauge() {}

SpyGauge::SpyGauge(ASprite* sprite, int frame, int fillFrame, int overlayFrame, int marker, int offset)
    : Gauge(sprite, frame, fillFrame, overlayFrame), markerFrame(marker), markerOffset(offset), baseFrame(fillFrame)
{
}

class ThrowBar : public Gauge {
public:
    virtual void update(double elapsed);
    ThrowBar(ASprite* sprite, int frame, int fillFrame, int overlayFrame);
    virtual ~ThrowBar();
};

ThrowBar::~ThrowBar() {}

ThrowBar::ThrowBar(ASprite* sprite, int frame, int fillFrame, int overlayFrame)
    : Gauge(sprite, frame, fillFrame, overlayFrame)
{
    fillWidth = 0;
}
