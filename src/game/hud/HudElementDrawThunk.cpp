// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/HudElement.cpp and src/game/core/FrameInterfaces.h.
// The upstream MIT notice is retained in WCH-LICENSE.txt.
// Private declaration of the observed Miami virtual layout; only draw is defined.

class ASprite;
struct HudTouchRegion;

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
    // Inline in the original header: retail binds draw and its thunk WEAK.
    __attribute__((used)) virtual void draw() const {}
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;

private:
    // The three observed vptrs precede 76 bytes of partial Miami storage.
    // The destructor uses the base layout without accessing those bytes.
    unsigned char baseStorage[76];
};

typedef char HudElementExtent[sizeof(HudElement) == 88 ? 1 : -1];

// GCC emits the forced inline draw with its ARM non-virtual thunk
// _ZThn4_NK10HudElement4drawEv; the thunk literal is an R_ARM_REL32 to the
// Thumb body.
