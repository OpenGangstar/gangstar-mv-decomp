// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/CHudManager.cpp:95-185. See src/game/world/WCH-LICENSE.txt.
// Only consumed virtual slots and observed Miami manager offsets are declared.

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
    virtual bool isVisible() const;
    virtual bool isWalkingHud() const;
};

class CWalkingHud : public IHud {
public:
    void showCash(bool show);
    void showSpyGauge(bool show);
    bool isNearShop() const;
    void notNearShop();
    void nearShop();
    void notNearCar();
    void nearCar();
};

class CDrivingHud : public IHud {
public:
    void showCash(bool show);
    void showSpyGauge(bool show);
};

class AnalogStick {
public:
    enum Mode { Mode0 = 0, Mode1 = 1, Mode2 = 2 };
    void switchMode(Mode mode);
};

class AnimatedButton {
public:
    void setAnim(int anim);
};

class CHudManager {
public:
    void toggleRadioCB(bool enabled);
    void showCash(bool show);
    void showSpyGauge(bool show);
    bool isNearShop() const;
    void notNearShop();
    void nearShop();
    void notNearCar();
    void nearCar();
    void walking();
    void driving();

private:
    unsigned char unobserved0[4];
    IHud* activeHud;                 // +4
    IHud* initialHud;                // +8, walking HUD
    IHud* drivingHud;                // +12
    unsigned char unobserved16[24];
    AnalogStick* analogStick;        // +40
    unsigned char unobserved44[104];
    AnimatedButton* radioButton;     // +148
};

void CHudManager::toggleRadioCB(bool enabled)
{
    if (enabled)
        radioButton->setAnim(43);
    else
        radioButton->setAnim(42);
}

void CHudManager::showCash(bool show)
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud*>(activeHud)->showCash(show);
    else if (activeHud)
        static_cast<CDrivingHud*>(activeHud)->showCash(show);
}

void CHudManager::showSpyGauge(bool show)
{
    static_cast<CWalkingHud*>(initialHud)->showSpyGauge(show);
    static_cast<CDrivingHud*>(drivingHud)->showSpyGauge(show);
}

bool CHudManager::isNearShop() const
{
    if (activeHud->isWalkingHud())
        return static_cast<const CWalkingHud*>(activeHud)->isNearShop();
    return false;
}

void CHudManager::notNearShop()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud*>(activeHud)->notNearShop();
}

void CHudManager::nearShop()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud*>(activeHud)->nearShop();
}

void CHudManager::notNearCar()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud*>(activeHud)->notNearCar();
}

void CHudManager::nearCar()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud*>(activeHud)->nearCar();
}

// Miami tolerates a missing active HUD here and then always shows the
// walking HUD.
void CHudManager::walking()
{
    bool wasVisible = true;
    if (activeHud) {
        wasVisible = activeHud->isVisible();
        activeHud->hide();
    }
    activeHud = initialHud;
    analogStick->switchMode(AnalogStick::Mode2);
    if (wasVisible)
        activeHud->show();
}

void CHudManager::driving()
{
    const bool wasVisible = activeHud->isVisible();
    activeHud->hide();
    activeHud = drivingHud;
    analogStick->switchMode(AnalogStick::Mode0);
    if (wasVisible)
        activeHud->show();
}
