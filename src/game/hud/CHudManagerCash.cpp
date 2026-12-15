// Reconstructed from Miami retail assembly.
// CHudManager cash and sprint-button helpers. Only consumed virtual slots and
// observed offsets are declared.

// Timer reached through Application+0x179bc, then +32; slot +16 returns
// the current time in milliseconds.
class ITimer {
public:
    virtual void unobservedSlot0();
    virtual void unobservedSlot4();
    virtual void unobservedSlot8();
    virtual void unobservedSlot12();
    virtual unsigned int getTime();
};

struct ApplicationDevice {
    unsigned char unobserved0[32];
    ITimer* timer; // +32
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unobserved0[0x179bc];
    ApplicationDevice* device; // +0x179bc
};

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
    virtual bool isVisible() const;
    virtual bool isWalkingHud() const;
};

class CWalkingHud : public IHud {
public:
    void showSprint(bool show);
};

class HudElement {
public:
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
    virtual void show();

    void poke()
    {
        fadeElapsed = 0;
        alpha = 255;
    }

    unsigned char unobserved4[60];
    int fadeElapsed; // +64
    unsigned char unobserved68[16];
    int alpha;       // +84
};

class Cash : public HudElement {
public:
    void setColor(int color);
    void addCash(int amount);
};

class CHudManager {
public:
    void subCash(int amount);
    void addCash(int amount);
    void hideSprint(bool restartTimer);
    void showSprint();

private:
    unsigned char unobserved0[4];
    IHud* activeHud;                   // +4
    unsigned char unobserved8[172];
    HudElement* cashIcon;              // +180
    Cash* cash;                        // +184
    unsigned char unobserved188[40];
    unsigned int sprintHiddenTime;     // +228
};

void CHudManager::subCash(int amount)
{
    cashIcon->poke();
    cash->setColor(2);
    cash->addCash(amount);
    cash->show();
    cash->poke();
}

void CHudManager::addCash(int amount)
{
    cashIcon->poke();
    cash->setColor(1);
    cash->addCash(amount);
    cash->show();
    cash->poke();
}

void CHudManager::hideSprint(bool restartTimer)
{
    if (!activeHud->isWalkingHud())
        return;
    static_cast<CWalkingHud*>(activeHud)->showSprint(false);
    if (restartTimer)
        sprintHiddenTime = Application::GetInstance()->device->timer->getTime();
}

void CHudManager::showSprint()
{
    if (!activeHud->isWalkingHud())
        return;
    if (Application::GetInstance()->device->timer->getTime() < sprintHiddenTime + 1000)
        return;
    static_cast<CWalkingHud*>(activeHud)->showSprint(true);
    sprintHiddenTime = 0;
}
