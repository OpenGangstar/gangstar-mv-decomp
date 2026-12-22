// Non-virtual draw2d thunks (+4, IDrawable base) of Gauge and the gauge
// bars. The layout comes from the hud worker's GaugeLayout.h and the bodies
// from its verified units hud-gauge and hud-gauge-bars; only the thunks are
// credited to this unit. See src/game/world/WCH-LICENSE.txt.

// Clip rectangle fields observed at ASprite+36..+48.
class ASprite {
public:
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
    virtual void update(double) = 0;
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
    virtual void processTouch(long) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    virtual ~HudElement();
    virtual void draw2d() const;
    void setAlpha() const;
    void resetAlpha() const;

    void poke()
    {
        fadeElapsed = 0;
        alpha = 255;
    }

protected:
    unsigned int flags;   // +12
    unsigned char unobserved16[28];
    ASprite* sprite;      // +44
    int frame;            // +48
    unsigned char unobserved52[12];
    int fadeElapsed;      // +64
    unsigned char unobserved68[16];
    int alpha;            // +84
};

class Gauge : public HudElement {
public:
    virtual ~Gauge();
    virtual void update(double elapsed);
    virtual void draw2d() const;

protected:
    int fillWidth;          // +88
    unsigned char unobserved92[4];
    int fillLeft;           // +96
    int fillTop;            // +100
    int fillRight;          // +104
    int fillBottom;         // +108
    double blinkElapsed;    // +112
    bool flashOn;           // +120
    bool flashing;          // +121
    int flashPeriod;        // +124
    int flashDuration;      // +128, -1 = forever
    unsigned int flashStart; // +132
    int fillFrame;          // +136
    int overlayFrame;       // +140
};

class ArmorBar : public Gauge {
public:
    virtual ~ArmorBar();
    virtual void draw2d() const;
};

class HealthBar : public Gauge {
public:
    virtual ~HealthBar();
    virtual void draw2d() const;
};

class ThrowBar : public Gauge {
public:
    virtual ~ThrowBar();
    virtual void draw2d() const;
};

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

void ArmorBar::draw2d() const
{
    if (flags & 1)
        Gauge::draw2d();
}

void HealthBar::draw2d() const
{
    if (flags & 1)
        Gauge::draw2d();
}

void ThrowBar::draw2d() const
{
    if (flags & 1)
        Gauge::draw2d();
}
