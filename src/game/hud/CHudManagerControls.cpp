// Reconstructed from Miami retail assembly.
// Small CHudManager accessors and HUD element pokes. Only consumed virtual
// slots and observed Miami manager offsets are declared.

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
    virtual bool isVisible() const;
    virtual bool isWalkingHud() const;
};

class CWalkingHud : public IHud {
public:
    void showMinisave(bool show);
    void notNearCover();
    void nearCover();
};

class CDrivingHud : public IHud {
public:
    void showMinisave(bool show);
};

class AnalogStick {
public:
    enum Mode { Mode0 = 0, Mode1 = 1, Mode2 = 2 };
    void switchMode(Mode mode);
};

// Primary HudElement slots: destructors +0/+4, update +8, hide +12,
// show +16, isVisible +20.
class HudElement {
public:
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;

    // Restart the fade: alpha step at +64 and alpha at +84.
    void poke()
    {
        fadeElapsed = 0;
        alpha = 255;
    }

    unsigned char unobserved4[60];
    int fadeElapsed; // +64
    unsigned char unobserved68[16];
    int alpha;       // +84
    unsigned char unobserved88[4];
    float value92;   // +92, retro overlay intensity
};

class Gauge : public HudElement {
public:
    void triggerFlash(int period, int duration);
};

class HudScreen {
public:
    unsigned char unobserved0[88];
    bool active; // +88
};

class Weapon;

class WeaponSelector : public HudElement {
public:
    void setWeapon(Weapon* weapon);
};

class MiniMap {
public:
    void cleanCarForMapTracking();
    void deregisterAllForMapTracking();

    unsigned char unobserved0[100];
    void* followedObject; // +100
};

class CHudManager {
public:
    bool isInWalkHud() const;
    bool isInDriveHud() const;
    bool isInFlyHud() const;
    bool isInSniperHud() const;
    bool isInCameraHud() const;
    void activateScreen();
    void deactivateScreen();
    bool isVehicleButtonActive() const;
    bool isCoverButtonActive() const;
    void setHUDWeapon(Weapon* weapon);
    void pokeWeaponSelector();
    void pokeCash();
    void retroEffect(float intensity);
    void hideMinisave();
    void showMinisave();
    void notNearCover();
    void nearCover();
    void enable();
    void disable();
    void showRetro(bool show);
    void toggleSnipingScope(bool show);
    void pokeCarBar(bool flash);
    void pokeArmorBar(bool flash);
    void pokeHealthBar(bool flash);
    void pokeThrowBar(bool flash);
    void flying();

    void regDrawableComponents();
    void unregDrawableComponents();
    void regUpdatableComponents();
    void unregUpdatableComponents();

private:
    unsigned char unobserved0[4];
    IHud* activeHud;                 // +4
    IHud* initialHud;                // +8, walking HUD
    IHud* drivingHud;                // +12
    IHud* flyingHud;                 // +16
    IHud* sniperHud;                 // +20
    IHud* cameraHud;                 // +24
    unsigned char unobserved28[12];
    AnalogStick* analogStick;        // +40
    unsigned char unobserved44[28];
    HudElement* enterVehicleButton;  // +72
    unsigned char unobserved76[32];
    HudElement* coverButton;         // +108
    unsigned char unobserved112[16];
    HudElement* snipingScope;        // +128
    unsigned char unobserved132[12];
    HudScreen* screen;               // +144
    unsigned char unobserved148[4];
    HudElement* retroOverlay;        // +152
    MiniMap* minimap;                // +156
    Gauge* healthBar;                // +160
    Gauge* armorBar;                 // +164
    Gauge* carBar;                   // +168
    Gauge* throwBar;                 // +172
    unsigned char unobserved176[4];
    HudElement* cash;                // +180
    unsigned char unobserved184[24];
    WeaponSelector* weaponSelector;  // +208
};

bool CHudManager::isInWalkHud() const { return activeHud == initialHud; }

bool CHudManager::isInDriveHud() const { return activeHud == drivingHud; }

bool CHudManager::isInFlyHud() const { return activeHud == flyingHud; }

bool CHudManager::isInSniperHud() const { return activeHud == sniperHud; }

bool CHudManager::isInCameraHud() const { return activeHud == cameraHud; }

void CHudManager::activateScreen() { screen->active = true; }

void CHudManager::deactivateScreen() { screen->active = false; }

bool CHudManager::isVehicleButtonActive() const { return enterVehicleButton->isVisible(); }

bool CHudManager::isCoverButtonActive() const { return coverButton->isVisible(); }

void CHudManager::setHUDWeapon(Weapon* weapon) { weaponSelector->setWeapon(weapon); }

void CHudManager::pokeWeaponSelector() { weaponSelector->poke(); }

void CHudManager::pokeCash() { cash->poke(); }

void CHudManager::retroEffect(float intensity)
{
    retroOverlay->show();
    retroOverlay->value92 = intensity;
}

void CHudManager::hideMinisave()
{
    static_cast<CWalkingHud*>(initialHud)->showMinisave(false);
    static_cast<CDrivingHud*>(drivingHud)->showMinisave(false);
}

void CHudManager::showMinisave()
{
    static_cast<CWalkingHud*>(initialHud)->showMinisave(true);
    static_cast<CDrivingHud*>(drivingHud)->showMinisave(true);
}

void CHudManager::notNearCover()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud*>(activeHud)->notNearCover();
}

void CHudManager::nearCover()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud*>(activeHud)->nearCover();
}

void CHudManager::enable()
{
    regDrawableComponents();
    regUpdatableComponents();
    if (minimap)
        minimap->cleanCarForMapTracking();
}

void CHudManager::disable()
{
    unregDrawableComponents();
    unregUpdatableComponents();
    minimap->followedObject = 0;
    if (minimap)
        minimap->deregisterAllForMapTracking();
}

void CHudManager::showRetro(bool show)
{
    if (show)
        retroOverlay->show();
    else
        retroOverlay->hide();
}

void CHudManager::toggleSnipingScope(bool show)
{
    if (show)
        snipingScope->show();
    else
        snipingScope->hide();
}

void CHudManager::pokeCarBar(bool flash)
{
    carBar->poke();
    if (flash)
        carBar->triggerFlash(250, 1000);
}

void CHudManager::pokeArmorBar(bool flash)
{
    armorBar->poke();
    if (flash)
        armorBar->triggerFlash(250, 1000);
}

void CHudManager::pokeHealthBar(bool flash)
{
    healthBar->poke();
    if (flash)
        healthBar->triggerFlash(250, 1000);
}

void CHudManager::pokeThrowBar(bool flash)
{
    throwBar->poke();
    if (flash)
        throwBar->triggerFlash(250, 1000);
    else
        throwBar->triggerFlash(0, 0);
}

void CHudManager::flying()
{
    const bool wasVisible = activeHud->isVisible();
    activeHud->hide();
    activeHud = flyingHud;
    analogStick->switchMode(AnalogStick::Mode2);
    if (wasVisible)
        activeHud->show();
}
