// HudScreen constructors.
// HudElement shape adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/HudElement.h. See src/game/world/WCH-LICENSE.txt.
// HudScreen is the full-screen touch element: it registers itself as the
// HUD manager's screen touchable and then lays out its touch zones.

class ASprite;

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
};

class IDrawable {
public:
    virtual ~IDrawable() {}
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
};

class ITouchable {
public:
    virtual void processTouch(long touch) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

struct HudTouchRegion {
    float coordinates[4];
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    HudElement(ASprite* sprite, int frame, bool hand);
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudTouchRegion getTouchRegion() const;
    virtual void reset();
    virtual void setHand(bool hand);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
    virtual void setUsed(bool used);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;

protected:
    unsigned int flags;          // +12
    HudTouchRegion touchRegion;  // +16
    float unknown32;
    float unknown36;
    bool wasInRegionLastFrame;   // +40
    ASprite* sprite;             // +44
    int frame;                   // +48
    int unknown52;
    int unknown56;
    int unknown60;
    int unknown64;
    unsigned char unobserved68[20];
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    unsigned char unknown0[224];
    ITouchable* screenTouchable;  // +224
};

class HudScreen : public HudElement {
public:
    virtual void update(double elapsed);
    HudScreen();
    virtual ~HudScreen();
private:
    void setupScreenZones();

    bool zoneFlag88;
    bool zoneFlag89;
    bool zoneFlag90;
    int zones[9];       // +92
    int zoneState[5];   // +128
};

HudScreen::HudScreen() : HudElement(0, 0, true)
{
    zoneFlag88 = false;
    zoneFlag89 = false;
    zoneFlag90 = false;
    zoneState[0] = 0;
    zoneState[1] = 0;
    zoneState[2] = 0;
    zoneState[3] = 0;
    zoneState[4] = 0;
    zones[0] = 0;
    zones[1] = 0;
    zones[2] = 0;
    zones[3] = 0;
    zones[4] = 0;
    zones[5] = 0;
    zones[6] = 0;
    zones[7] = 0;
    zones[8] = 0;
    CHudManager::s_hudManager->screenTouchable = this;
    setupScreenZones();
}
