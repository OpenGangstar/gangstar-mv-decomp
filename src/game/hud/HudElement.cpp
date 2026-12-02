// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/HudElement.cpp. License in ../rendering/WCH-LICENSE.txt.

// Partial storage view. Constructor stores establish three vtable pointers
// at 0/4/8 and a 32-bit flags field at 12. Virtual slots and the remaining
// object storage are outside this isolated body verification.
// Observed prefix of the primary virtual interface: two destructor slots,
// update, hide, show, then visibility. No interface objects are instantiated.
class HudVisibilityInterface {
public:
    virtual ~HudVisibilityInterface() = 0;
    virtual void update(double) = 0;
    virtual void hide() = 0;
    virtual void show() = 0;
    virtual bool isVisible() const = 0;
};

class HudElement {
    const void* updatableVtable;
    const void* drawableVtable;
    const void* touchableVtable;
    unsigned int flags;
    // Four coordinate words follow flags. Their coordinate meanings and
    // the two following words remain provisional.
    float touchRegion[4];
    unsigned int unknown32;
    unsigned int unknown36;
    bool wasInRegionLastFrame;
public:
    bool isVisible() const;
    bool isBlinking() const;
    bool isUsed() const;
    void show();
    void setHand(bool);
    void setUsed(bool);
    void hide();
    void reset();
    void setWasInRegionLastFrame(bool);
    void blink(bool, bool);
};

bool HudElement::isVisible() const
{
    return flags & 1;
}

bool HudElement::isBlinking() const
{
    return (flags >> 4) & 1;
}

bool HudElement::isUsed() const
{
    return (flags >> 1) & 1;
}

void HudElement::show()
{
    flags |= 1;
}

void HudElement::setHand(bool value)
{
    if (value) flags |= 8;
    else flags &= ~8u;
}

void HudElement::setUsed(bool value)
{
    if (value) flags |= 2;
    else flags &= ~2u;
}

void HudElement::hide()
{
    flags &= ~3u;
    wasInRegionLastFrame = false;
}

void HudElement::reset()
{
    flags &= ~2u;
}

void HudElement::setWasInRegionLastFrame(bool value)
{
    wasInRegionLastFrame = value;
}

void HudElement::blink(bool enabled, bool force)
{
    // The recovered primary vtable dispatches visibility through slot 5.
    // Keep that dynamic call while the complete virtual hierarchy is unresolved.
    const HudVisibilityInterface* visibility =
        reinterpret_cast<const HudVisibilityInterface*>(this);
    if ((visibility->isVisible() || force) && enabled) flags |= 16;
    else flags &= ~16u;
}
