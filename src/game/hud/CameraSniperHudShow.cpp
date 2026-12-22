// Adapted from MIT-licensed WCH HUD show methods at
// 69988911f45f44aa0abe5305ed57be7161e1d984. See WCH-LICENSE.txt.
// Independent ABI views only; no allocation or whole-library ODR claim.
// CSniperHud::show moved to the SniperHud.cpp TU unit.
class CHudManager;
class HudElement {
public:
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
    virtual void show();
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
    unsigned long long visibilityBits;
    CHudManager* manager;
};
    virtual void hide();
    virtual void show();
};
static inline HudElement* component(CHudManager* manager, unsigned int offset)
{
    return *reinterpret_cast<HudElement**>(reinterpret_cast<unsigned char*>(manager) + offset);
}
