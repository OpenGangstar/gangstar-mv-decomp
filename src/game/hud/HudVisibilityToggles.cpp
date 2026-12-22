// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/CDrivingHud.cpp and CWalkingHud.cpp. See src/game/world/WCH-LICENSE.txt.
// The minisave/cover toggles are Miami additions, reconstructed from Miami
// retail assembly using the same pattern. The CFlyingHud toggles are in
// CFlyingHud.cpp.
// CWalkingHud::notNearCover moved to the CWalkingHud.cpp TU unit.

class HudElement {
public:
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
    virtual void show();
};

// Partial Miami CHudManager layout.
struct ToggleManagerPrefix {
    unsigned char unobserved0[108];
    HudElement* coverButton; // +108
    unsigned char unobserved112[12];
    HudElement* minisave;    // +124
    unsigned char unobserved128[48];
    HudElement* spyGauge;    // +176
};

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
    virtual bool isVisible() const;

protected:
    bool visible;                      // +4
    unsigned long long visibilityBits; // +8
    ToggleManagerPrefix* manager;      // +16
};

class CDrivingHud : public IHud {
public:
    virtual void hide();
    virtual void show();
    void showMinisave(bool show);
};

void CDrivingHud::showMinisave(bool show)
{
    if (show) {
        if (isVisible())
            manager->minisave->show();
        visibilityBits |= 0x100000000ULL;
    } else {
        manager->minisave->hide();
        visibilityBits &= ~0x100000000ULL;
    }
}

