// HudElement non-virtual thunks for its second (+4, drawable) and third
// (+8, touchable) bases. The bodies are copied from the verified units
// hud-element-touch (hud worker) and hud-element-flags; only the thunks are
// credited to this unit. The weak (inline) bodies share the comdat
// section with their thunks, so they are listed for verification too; they
// are already credited to their owning units.

class HudPrimary {
public:
    virtual ~HudPrimary();
};

// Drawable interface, at +4.
class HudSecondary {
public:
    virtual ~HudSecondary();
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
};

// Touchable interface, at +8.
class HudTertiary {
public:
    virtual void processTouch(long touch) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class HudElement : public HudPrimary, public HudSecondary, public HudTertiary {
public:
    virtual ~HudElement();
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual bool isUsed() const;

private:
    unsigned int flags;  // +12, bit 0 visible, bit 1 pressed
    unsigned char unobserved16[48];
    int fadeElapsed;  // +64
    unsigned char unobserved68[16];
    int alpha;  // +84
};

void inline __attribute__((used)) HudElement::processTouch(long)
{
    if (flags & 1)
        flags |= 2;
}

void inline __attribute__((used)) HudElement::processTouchRelease()
{
    if (flags & 1) {
        flags &= ~2u;
        fadeElapsed = 0;
        alpha = 255;
    }
}

int HudElement::getDrawingLayer() const
{
    return 1;
}

bool inline __attribute__((used)) HudElement::isUsed() const
{
    return (flags >> 1) & 1;
}
