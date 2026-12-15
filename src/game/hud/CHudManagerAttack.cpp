// Reconstructed from Miami retail assembly.
// CHudManager forwards the attack-button toggle to the active vehicle HUD and
// sets the retro overlay colours.

namespace glitch {
namespace video {
// Byte-aligned colour; assignments are copied with memcpy.
struct SColor {
    unsigned char component[4];
};
}
}

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
    virtual bool isVisible() const;
    virtual bool isWalkingHud() const;
    virtual bool isDrivingHud() const;
    virtual bool isFlyingHud() const;
};

class CDrivingHud : public IHud {
public:
    void toggleAttackButton(bool show);
};

class CFlyingHud : public IHud {
public:
    void toggleAttackButton(bool show);
};

class HudElement {
public:
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
    virtual void show();
};

class RetroOverlay : public HudElement {
public:
    unsigned char unobserved4[92];
    glitch::video::SColor colorA; // +96
    glitch::video::SColor colorB; // +100
    glitch::video::SColor colorC; // +104
};

class CHudManager {
public:
    void retroEffect(const glitch::video::SColor& a, const glitch::video::SColor& b,
                     const glitch::video::SColor& c);
    void toggleAttackButton(bool show);

private:
    unsigned char unobserved0[4];
    IHud* activeHud;            // +4
    IHud* initialHud;           // +8
    CDrivingHud* drivingHud;    // +12
    CFlyingHud* flyingHud;      // +16
    unsigned char unobserved20[132];
    RetroOverlay* retroOverlay; // +152
};

void CHudManager::retroEffect(const glitch::video::SColor& a, const glitch::video::SColor& b,
                              const glitch::video::SColor& c)
{
    retroOverlay->show();
    RetroOverlay* overlay = retroOverlay;
    overlay->colorA = a;
    overlay->colorB = b;
    overlay->colorC = c;
}

void CHudManager::toggleAttackButton(bool show)
{
    if (activeHud->isDrivingHud())
        drivingHud->toggleAttackButton(show);
    else if (activeHud->isFlyingHud())
        flyingHud->toggleAttackButton(show);
}
