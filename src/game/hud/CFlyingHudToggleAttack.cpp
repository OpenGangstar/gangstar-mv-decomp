// Reconstructed from Miami retail assembly.
// The flying HUD has a single attack button (manager +96, visibility bit 0x10000).

class HudElement {
public:
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
    virtual void show();
};

struct FlyingAttackManagerPrefix {
    unsigned char unobserved0[96];
    HudElement* attackButton; // +96
};

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;

protected:
    bool visible;                       // +4
    unsigned long long visibilityBits;  // +8
    FlyingAttackManagerPrefix* manager; // +16
};

class CFlyingHud : public IHud {
public:
    virtual void show();
    virtual void hide();
    void toggleAttackButton(bool show);
};

void CFlyingHud::toggleAttackButton(bool show)
{
    if (!visible)
        return;
    if (show) {
        visibilityBits |= 0x10000ULL;
        manager->attackButton->show();
    } else {
        visibilityBits &= ~0x10000ULL;
        manager->attackButton->hide();
    }
}
