// SpyGauge.cpp: one source for the retail translation unit SpyGauge.cpp (STT_FILE
// #3685, retail path sources/Game/HUD/Elements/SpyGauge.cpp), verified in per-TU mode
// (miami_tu_v1). It merges the former unit SpyGaugeBackground and this file's
// functions from GaugeBars and GaugeSubclassStructors on one class view. Functions
// appear in retail address order.
//
// Not selected here: draw2d and its +4 thunk (unit hud-spy-gauge-draw2d-thunk: GCC
// keeps the drawing body in line, while retail moves it after the return) and the
// static initializer.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/SpyGauge.cpp and the Gauge/HudElement headers. See
// src/game/world/WCH-LICENSE.txt.
//
// Class view: HudElement derives from IUpdatable, IDrawable and ITouchable; its
// primary vtable group has 17 slots, IDrawable's 5 and ITouchable's 3 (ITouchable has
// no virtual destructor). Offsets are those of the retail loads and stores; gaps are
// unobserved.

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
    // draw2d is not matched yet and stays in unit hud-spy-gauge-draw2d-thunk; declared
    // first, it is the key function here, so the SpyGauge vtable and the draw2d thunk
    // stay out of this file.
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

SpyGauge::~SpyGauge() {}

SpyGauge::SpyGauge(ASprite* sprite, int frame, int spyFrame, int overlayFrame, int driveWellFrame,
                   int driveBadFrame)
    : Gauge(sprite, frame, spyFrame, overlayFrame), driveWellFrame(driveWellFrame),
      driveBadFrame(driveBadFrame), spyFrame(spyFrame)
{
}
