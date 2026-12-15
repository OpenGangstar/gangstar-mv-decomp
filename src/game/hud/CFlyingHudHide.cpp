// Reconstructed from Miami retail assembly.
// CFlyingHud::hide hides every flying-HUD component.

class HudElement {
public:
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
    virtual void show();
};

// Partial Miami CHudManager layout; components addressed by byte offset.
struct ModeManagerPrefix {
    unsigned char unobserved0[32];
    int throttleMode;           // +32, see CHudManager::setThrottleMode
    unsigned char unobserved36[4];
    HudElement* component40;    // +40
    HudElement* component44;    // +44
    HudElement* component48;    // +48
    HudElement* component52;    // +52, attack button for throttle 0xc004
    HudElement* component56;    // +56
    HudElement* component60;    // +60
    HudElement* component64;    // +64
    HudElement* component68;    // +68
    unsigned char unobserved72[12];
    HudElement* component84;    // +84
    HudElement* component88;    // +88
    HudElement* component92;    // +92
    HudElement* component96;    // +96, attack button for throttle 0x70000
    HudElement* component100;   // +100
    HudElement* component104;   // +104, attack button for throttle 0x300008
    unsigned char unobserved108[8];
    HudElement* component116;   // +116
    HudElement* component120;   // +120
    unsigned char unobserved124[24];
    HudElement* component148;   // +148
    unsigned char unobserved152[4];
    HudElement* minimap;        // +156
    HudElement* healthBar;      // +160
    HudElement* armorBar;       // +164
    HudElement* carBar;         // +168
    HudElement* throwBar;       // +172
    HudElement* spyGauge;       // +176
    HudElement* cashIcon;       // +180
    unsigned char unobserved184[4];
    HudElement* component188;   // +188
    HudElement* component192;   // +192
    unsigned char unobserved196[12];
    HudElement* weaponSelector; // +208
};

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;

protected:
    bool visible;                      // +4
    unsigned long long visibilityBits; // +8
    ModeManagerPrefix* manager;        // +16
};

class CFlyingHud : public IHud {
public:
    virtual void show();
    virtual void hide();
};

void CFlyingHud::hide()
{
    visible = false;
    manager->component40->hide();
    manager->component48->hide();
    manager->component52->hide();
    manager->component44->hide();
    manager->component56->hide();
    manager->component64->hide();
    manager->component68->hide();
    manager->component60->hide();
    manager->component84->hide();
    manager->component88->hide();
    manager->component92->hide();
    manager->component96->hide();
    manager->component100->hide();
    manager->component104->hide();
    manager->minimap->hide();
    manager->weaponSelector->hide();
    manager->component188->hide();
    manager->healthBar->hide();
    manager->armorBar->hide();
    manager->carBar->hide();
    manager->throwBar->hide();
    manager->cashIcon->hide();
    manager->component116->hide();
    manager->component120->hide();
    manager->spyGauge->hide();
    manager->component192->hide();
    manager->component148->hide();
}
