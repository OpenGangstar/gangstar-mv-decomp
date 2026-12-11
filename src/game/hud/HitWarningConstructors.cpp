// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/combat/HitWarning.cpp and its class declarations.
// The upstream MIT notice is retained in WCH-LICENSE.txt in this packet.

class ASprite;
struct HudTouchRegion;

class IUpdatable {
public:
    virtual ~IUpdatable();
    virtual void update(double) = 0;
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
    virtual void processTouch(long) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    HudElement(ASprite* sprite, int firstFrame, bool);
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudTouchRegion getTouchRegion();
    virtual void reset();
    virtual void setHand(bool);
    virtual void processTouch(long);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
    virtual void setUsed(bool);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;

private:
    // The three vptrs precede 76 bytes of Miami base storage. This translation
    // unit uses the base constructor and the extent, with no access to this storage.
    unsigned char baseStorage[76];
};

class HitWarning : public HudElement {
public:
    HitWarning(ASprite* sprite, int firstFrame);
    virtual ~HitWarning();
    virtual void update(double);
    virtual void draw2d() const;

private:
    int timers[4];
    int frames[4];
};

typedef char HudElementExtent[sizeof(HudElement) == 88 ? 1 : -1];
typedef char HitWarningExtent[sizeof(HitWarning) == 120 ? 1 : -1];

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
