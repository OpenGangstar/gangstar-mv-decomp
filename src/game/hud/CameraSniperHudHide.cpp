// Adapted from the MIT-licensed WCH HUD hide implementations at
// 69988911f45f44aa0abe5305ed57be7161e1d984; see WCH-LICENSE.txt.
// These are isolated ABI prefixes, not allocation-ready class definitions.
// CSniperHud::hide moved to the SniperHud.cpp TU unit.
class CHudManager;

class HudElement {
public:
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
};

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
    virtual bool isVisible() const;
    virtual bool isWalkingHud() const;
    virtual bool isDrivingHud() const;
    virtual bool isFlyingHud() const;
protected:
    bool visible;
    unsigned int visibilityBitsLow;
    unsigned int visibilityBitsHigh;
    CHudManager* manager;
};

public:
    virtual void show();
    virtual void hide();
};

// Only observed manager pointer slots are accessed; concrete component types
// and the rest of CHudManager are deliberately left undeclared.
static inline HudElement* component(CHudManager* manager, unsigned int offset)
{
    return *reinterpret_cast<HudElement**>(reinterpret_cast<unsigned char*>(manager) + offset);
}
