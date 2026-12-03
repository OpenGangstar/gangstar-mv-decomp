// Adapted from Gangstar West Coast Hustle. See ../world/WCH-LICENSE.txt.
// This unit uses the consumed HUD layout and defines only the selected method.

struct HudTouchRegion;
struct WalkingShowManagerPrefix;

class HudElement {
public:
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudTouchRegion getTouchRegion();
    virtual void reset();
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
    WalkingShowManagerPrefix* manager;
};

class CWalkingHud : public IHud {
public:
    virtual void hide();
    virtual void show();
    void showSpyGauge(bool show);
};

static inline HudElement* spyGauge(WalkingShowManagerPrefix* manager)
{
    return *reinterpret_cast<HudElement**>(
        reinterpret_cast<unsigned char*>(manager) + 176);
}

void CWalkingHud::showSpyGauge(bool show)
{
    if (show) {
        spyGauge(manager)->show();
        visibilityBits |= 0x02000000ULL;
    } else {
        spyGauge(manager)->hide();
        visibilityBits &= ~0x02000000ULL;
    }
}
