// Adapted from Gangstar West Coast Hustle. See ../world/WCH-LICENSE.txt.
// Isolated observed ABI declarations. This unit defines no class metadata.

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

protected:
    bool visible;
    unsigned long long visibilityBits;
    CHudManager* manager;
};

class CDrivingHud : public IHud {
public:
    virtual void hide();
    virtual void show();
    void showSpyGauge(bool show);
};

static inline HudElement* spyGauge(CHudManager* manager)
{
    return *reinterpret_cast<HudElement**>(
        reinterpret_cast<unsigned char*>(manager) + 176);
}

void CDrivingHud::showSpyGauge(bool show)
{
    if (show) {
        spyGauge(manager)->show();
        visibilityBits |= 0x02000000ULL;
    } else {
        spyGauge(manager)->hide();
        visibilityBits &= ~0x02000000ULL;
    }
}
