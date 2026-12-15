// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/CHudManager.cpp:47-121. See src/game/world/WCH-LICENSE.txt.
// Only consumed virtual slots and observed Miami manager offsets are declared.

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
    virtual bool isVisible() const;
};

class HudElement {
public:
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
};

class SpyGauge : public HudElement {
public:
    void useSpyBG();
    void useDriveBadBG();
    void useDriveWellBG();
};

class CHudManager {
public:
    void init();
    bool isVisible() const;
    void lock();
    void unlock();
    bool isLocked() const;
    bool isMinimapVisible();
    void useSpyBGInSpyGauge();
    void useDriveBadBGInSpyGauge();
    void useDriveWellBGInSpyGauge();

private:
    unsigned char unobserved0[4];
    IHud* activeHud;                 // +4
    IHud* initialHud;                // +8
    unsigned char unobserved12[144];
    HudElement* minimap;             // +156
    unsigned char unobserved160[16];
    SpyGauge* spyGauge;              // +176
    unsigned char unobserved180[44];
    void* defaultReceiver;           // +224
    unsigned char unobserved228[4];
    bool locked;                     // +232
};

void CHudManager::init()
{
    defaultReceiver = 0;
    activeHud = initialHud;
}

bool CHudManager::isVisible() const { return activeHud->isVisible(); }

void CHudManager::lock() { locked = true; }

void CHudManager::unlock() { locked = false; }

bool CHudManager::isLocked() const { return locked; }

bool CHudManager::isMinimapVisible() { return minimap->isVisible(); }

void CHudManager::useSpyBGInSpyGauge() { spyGauge->useSpyBG(); }

void CHudManager::useDriveBadBGInSpyGauge() { spyGauge->useDriveBadBG(); }

void CHudManager::useDriveWellBGInSpyGauge() { spyGauge->useDriveWellBG(); }
