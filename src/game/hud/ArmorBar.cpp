// ArmorBar.cpp translation unit (retail sources/Game/HUD/Elements/ArmorBar.cpp),
// merged from the per-function units hud-element-touch, hud-gauge-bars,
// hud-gauge-thunks and gauge-subclass-structors. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/hud/ArmorBar.cpp and the
// HudElement/Gauge headers; MIT notice in src/game/world/WCH-LICENSE.txt.
// The HudElement virtual list follows the retail ArmorBar vtable slot for slot.
// HudElement derives from IUpdatable, IDrawable (+4) and ITouchable (+8).
// Uncalled return types are provisional.

class ASprite;

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    T X, Y, Z;

    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
};
}
namespace ps {
// Particle-system header constant.
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

class IUpdatable {
public:
    virtual ~IUpdatable();
    virtual void update(double elapsed) = 0;
};

class IDrawable {
public:
    virtual ~IDrawable();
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

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    HudElement(ASprite* sprite, int frame, bool visible);
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual void* getTouchRegion();
    virtual void reset();
    virtual void setHand(bool hand);

    // Miami latches a pressed bit (flags bit 1) while visible and restarts the
    // fade on release.
    virtual void processTouch(long)
    {
        if (flags & 1)
            flags |= 2;
    }

    virtual void processTouchRelease()
    {
        if (flags & 1) {
            flags &= ~2u;
            fadeElapsed = 0;
            alpha = 255;
        }
    }

    virtual bool isUsed() const;
    virtual void setUsed(bool used);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;

protected:
    unsigned int flags;   // +12, bit 0 visible, bit 1 pressed
    unsigned char unobserved16[48];
    int fadeElapsed;      // +64
    unsigned char unobserved68[16];
    int alpha;            // +84
};

class Gauge : public HudElement {
public:
    Gauge(ASprite* sprite, int frame, int fillFrame, int overlayFrame);
    virtual ~Gauge();
    virtual void update(double elapsed);
    virtual void draw2d() const;

protected:
    int fillWidth;          // +88
    unsigned char unobserved92[4];
    int fillLeft;           // +96
    unsigned char unobserved100[44];
};

class Player {
public:
    static Player* s_player;

    int getArmor() const { return armor; }

private:
    unsigned char unobserved0[0x580];
    int armor;              // +0x580
};

class Hud;

class CHudManager {
public:
    static CHudManager* s_hudManager;

    unsigned char unobserved0[4];
    Hud* activeHud;         // +4
    unsigned char unobserved8[4];
    Hud* drivingHud;        // +12
};

class ArmorBar : public Gauge {
public:
    ArmorBar(ASprite* sprite, int frame, int fillFrame, int overlayFrame);
    virtual ~ArmorBar();
    virtual void update(double elapsed);
    virtual void show() {}
    virtual void draw2d() const;
};

void ArmorBar::draw2d() const
{
    if (flags & 1)
        Gauge::draw2d();
}

void ArmorBar::update(double elapsed)
{
    Player* player = Player::s_player;
    if (!player) {
        flags &= ~1u;
        return;
    }
    const int armor = player->getArmor();
    fillLeft = fillWidth - fillWidth * armor / 200;
    if (armor > 0 && CHudManager::s_hudManager->activeHud != CHudManager::s_hudManager->drivingHud)
        flags |= 1;
    else
        flags &= ~1u;
    Gauge::update(elapsed);
}

ArmorBar::~ArmorBar() {}

ArmorBar::ArmorBar(ASprite* sprite, int frame, int fillFrame, int overlayFrame)
    : Gauge(sprite, frame, fillFrame, overlayFrame)
{
}
