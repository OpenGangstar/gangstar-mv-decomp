// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/CHudManager.cpp:53 and :272. See src/game/world/WCH-LICENSE.txt.
// Miami show() drops the cutscene global, clears a byte flag (+121) on the
// three gauges at +160..+168 and clears the manager byte at +233.
// isAnyMessageDisplayed() checks a third Miami message at +204.

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
};

// Partial gauge storage: only the flash-request byte consumed here.
struct GaugeFlashPrefix {
    unsigned char unobserved0[121];
    bool flashRequested; // +121, read by Gauge::update
};

class Message {
public:
    bool isDisplayed();
};

class CHudManager {
public:
    void show();
    bool isAnyMessageDisplayed();

private:
    unsigned char unobserved0[4];
    IHud* activeHud;                 // +4
    unsigned char unobserved8[152];
    GaugeFlashPrefix* gauge160;      // +160
    GaugeFlashPrefix* gauge164;      // +164
    GaugeFlashPrefix* gauge168;      // +168
    unsigned char unobserved172[24];
    Message* message196;             // +196
    Message* message200;             // +200
    Message* message204;             // +204
    unsigned char unobserved208[25];
    bool hidden;                     // +233
};

void CHudManager::show()
{
    activeHud->show();
    gauge160->flashRequested = false;
    gauge164->flashRequested = false;
    gauge168->flashRequested = false;
    hidden = false;
}

bool CHudManager::isAnyMessageDisplayed()
{
    return message200->isDisplayed() || message196->isDisplayed() || message204->isDisplayed();
}
