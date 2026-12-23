// SpyGauge.cpp: one source for the retail translation unit SpyGauge.cpp (STT_FILE
// #3685, retail path sources/Game/HUD/Elements/SpyGauge.cpp), verified in per-TU mode
// (miami_tu_v1). It merges the former unit SpyGaugeBackground and this file's
// functions from GaugeBars and GaugeSubclassStructors on one class view. Functions
// appear in retail address order.
//
// Not selected here: the static initializer. draw2d tests the visible flag through the
// inline hasFlag comparison, which makes GCC move the drawing body after the return as
// retail does.
// keeps the drawing body in line, while retail moves it after the return).
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/SpyGauge.cpp and the Gauge/HudElement headers. See
// src/game/world/WCH-LICENSE.txt.
//
// Class view: HudElement derives from IUpdatable, IDrawable and ITouchable; its
// primary vtable group has 17 slots, IDrawable's 5 and ITouchable's 3 (ITouchable has
// no virtual destructor). Offsets are those of the retail loads and stores; gaps are
// unobserved.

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

class Player {
public:
    static Player* s_player;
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
    bool hasFlag(unsigned int flag) const { return (flags & flag) == flag; }

    unsigned int flags;         // +12, bit 0 visible
    unsigned char unobserved16[28];
    ASprite* sprite;            // +44
    unsigned char unobserved48[8];
};

class Gauge : public HudElement {
public:
    Gauge(ASprite* sprite, int frame, int fillFrame, int overlayFrame);
    virtual void update(double elapsed);
    virtual ~Gauge();
    virtual void draw2d() const;

protected:
    int fillWidth;              // +56
    unsigned char unobserved60[44];
    int needleX;                // +104
    unsigned char unobserved108[28];
    int backgroundFrame;        // +136
    int frontFrame;             // +140
};

class SpyGauge : public Gauge {
public:
    // Declared first, draw2d is the key function: the SpyGauge vtable is emitted here.
    virtual void draw2d() const;
    virtual void update(double elapsed);
    SpyGauge(ASprite* sprite, int frame, int spyFrame, int overlayFrame, int driveWellFrame, int driveBadFrame);
    virtual ~SpyGauge();

    void useDriveWellBG();
    void useDriveBadBG();
    void useSpyBG();

private:
    int driveWellFrame;         // +144
    int driveBadFrame;          // +148
    int spyFrame;               // +152
};

void SpyGauge::update(double)
{
}

void SpyGauge::useDriveWellBG() { backgroundFrame = driveWellFrame; }

void SpyGauge::useDriveBadBG() { backgroundFrame = driveBadFrame; }

void SpyGauge::useSpyBG() { backgroundFrame = spyFrame; }

void SpyGauge::draw2d() const
{
    if (Player::s_player && hasFlag(1)) {
        HudElement::draw2d();
        sprite->PaintFrame(backgroundFrame, 0, 0, 0);
        sprite->PaintFrame(frontFrame, 0, 0, 0);
        sprite->PaintFrame(150, needleX, 0, 0);
    }
}

SpyGauge::~SpyGauge() {}

SpyGauge::SpyGauge(ASprite* sprite, int frame, int spyFrame, int overlayFrame, int driveWellFrame,
                   int driveBadFrame)
    : Gauge(sprite, frame, spyFrame, overlayFrame), driveWellFrame(driveWellFrame),
      driveBadFrame(driveBadFrame), spyFrame(spyFrame)
{
}
