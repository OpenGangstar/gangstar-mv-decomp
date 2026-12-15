// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/CHudManager.cpp:61 and CWalkingHud.cpp:69.
// See src/game/world/WCH-LICENSE.txt.

class HudElement {
public:
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
};

struct QueryManagerPrefix {
    unsigned char unobserved0[76];
    HudElement* enterShopButton; // +76
};

class CHudManager {
public:
    bool isWeaponVisible() const;

private:
    unsigned char unobserved0[208];
    HudElement* weaponSelector; // +208
};

class CWalkingHud {
public:
    bool isNearShop() const;

private:
    unsigned char unobserved0[16];
    QueryManagerPrefix* manager; // +16
};

bool CHudManager::isWeaponVisible() const { return weaponSelector->isVisible(); }

bool CWalkingHud::isNearShop() const
{
    return manager->enterShopButton->isVisible();
}
