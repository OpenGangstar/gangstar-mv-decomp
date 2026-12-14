// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/CWalkingHud.cpp:49-78. See src/game/world/WCH-LICENSE.txt.
// Only the consumed virtual slots and fields are declared.

class HudElement {
public:
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
    virtual void show();
};

// Partial Miami CHudManager layout: button pointers at +72 and +76.
struct WalkingNearManagerPrefix {
    unsigned char unobserved0[72];
    HudElement* enterCarButton;  // +72
    HudElement* enterShopButton; // +76
};

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
    virtual bool isVisible() const;

protected:
    bool visible;                      // +4
    unsigned long long visibilityBits; // +8
    WalkingNearManagerPrefix* manager; // +16
};

class CWalkingHud : public IHud {
public:
    virtual void hide();
    virtual void show();
    void nearCar();
    void notNearCar();
    void nearShop();
    void notNearShop();
};

void CWalkingHud::nearCar()
{
    if (isVisible())
        manager->enterCarButton->show();
    visibilityBits |= 0x20ULL;
}

void CWalkingHud::notNearCar()
{
    manager->enterCarButton->hide();
    visibilityBits &= ~0x20ULL;
}

void CWalkingHud::nearShop()
{
    if (isVisible())
        manager->enterShopButton->show();
    visibilityBits |= 0x04000000ULL;
}

void CWalkingHud::notNearShop()
{
    manager->enterShopButton->hide();
    visibilityBits &= ~0x04000000ULL;
}
