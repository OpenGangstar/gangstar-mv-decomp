// Adapted from WCH CWalkingHud.cpp (see ../world/WCH-LICENSE.txt).
// Partial Miami ABI views. The element names describe their use here.
class HudElement {
public:
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
    virtual void show();
};

struct WalkingToggleManagerPrefix {
    unsigned char unobserved0[112];
    HudElement* sprint;
    unsigned char unobserved116[8];
    HudElement* minisave;
};

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
    virtual bool isVisible() const;

protected:
    bool visible;
    unsigned long long visibilityBits;
    WalkingToggleManagerPrefix* manager;
};

class CWalkingHud : public IHud {
public:
    virtual void hide();
    virtual void show();
    void showMinisave(bool show);
    void showCash(bool show);
    void showSprint(bool show);
};

void CWalkingHud::showMinisave(bool show)
{
    if (show) {
        if (isVisible())
            manager->minisave->show();
        visibilityBits |= 1ULL << 32;
    } else {
        manager->minisave->hide();
        visibilityBits &= ~(1ULL << 32);
    }
}

void CWalkingHud::showCash(bool show)
{
    if (show)
        visibilityBits |= 1ULL << 13;
    else
        visibilityBits &= ~(1ULL << 13);
}

void CWalkingHud::showSprint(bool show)
{
    if (show) {
        if (isVisible())
            manager->sprint->show();
        visibilityBits |= 1ULL << 34;
    } else {
        manager->sprint->hide();
        visibilityBits &= ~(1ULL << 34);
    }
}
