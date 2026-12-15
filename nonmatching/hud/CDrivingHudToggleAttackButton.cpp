// Reconstructed from Miami retail assembly.
// CDrivingHud::toggleAttackButton selects the attack button for the current
// throttle mode; CFlyingHud::hide hides every flying-HUD component.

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

class CDrivingHud : public IHud {
public:
    virtual void hide();
    virtual void show();
    void toggleAttackButton(bool show);
};

class CFlyingHud : public IHud {
public:
    virtual void hide();
    virtual void show();
};

void CDrivingHud::toggleAttackButton(bool show)
{
    if (!visible)
        return;
    if (show) {
        if (manager->throttleMode == 0x70000) {
            visibilityBits |= 0x10000ULL;
            manager->component96->show();
        } else if (manager->throttleMode == 0x300008) {
            visibilityBits |= 0x100000ULL;
            manager->component104->show();
        } else if (manager->throttleMode == 0xc004) {
            visibilityBits |= 0x4000ULL;
            manager->component52->show();
        }
    } else {
        if (manager->throttleMode == 0x70000) {
            visibilityBits &= ~0x10000ULL;
            manager->component96->hide();
        } else if (manager->throttleMode == 0x300008) {
            visibilityBits &= ~0x100000ULL;
            manager->component104->hide();
        } else if (manager->throttleMode == 0xc004) {
            visibilityBits &= ~0x4000ULL;
            manager->component52->hide();
        }
    }
}
