// The HealthBar.cpp translation unit (file symbol 3325,
// Game/HUD/Elements/HealthBar.cpp), reconstructed from Miami retail assembly.
// draw2d and the structors are adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/hud/HealthBar.cpp,
// ArmorBar.cpp and the Gauge/HudElement headers; see
// src/game/world/WCH-LICENSE.txt.
//
// Merged from health-bar-update and the HealthBar parts of
// gauge-subclass-structors, hud-gauge-bars and hud-gauge-thunks. update is the
// key function, so _ZTV9HealthBar is emitted here. The HudElement slots follow
// the retail vtable (primary update group, draw group at +4, touch group at +8).

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

class ASprite;

// The health queries are Character vtable slots 32 (+128) and 33 (+132); the
// earlier slots are placeholders for the unmodeled virtual functions.
#define VSLOT(n) virtual void slot##n();
#define VSLOT8(n) VSLOT(n##0) VSLOT(n##1) VSLOT(n##2) VSLOT(n##3) \
    VSLOT(n##4) VSLOT(n##5) VSLOT(n##6) VSLOT(n##7)

class PlayerBase {
public:
    virtual void playerBaseSlot0();
};

class Character {
public:
    VSLOT8(0) VSLOT8(1) VSLOT8(2) VSLOT8(3)
    virtual int getMaxHealth();  // +128
    virtual int getHealth();     // +132
};

class Player : public PlayerBase, public Character {
public:
    static Player* s_player;
};

struct HudRect;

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
    virtual ~HudElement();
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudRect* getTouchRegion();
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
    unsigned int flags;  // +12, bit 0 visible
    unsigned char unobserved16[72];
};

class Gauge : public HudElement {
public:
    Gauge(ASprite* sprite, int frame, int fillFrame, int overlayFrame);
    virtual ~Gauge();
    virtual void update(double elapsed);
    virtual void draw2d() const;
    void triggerFlash(int duration, int color);

protected:
    int range;  // +88
    unsigned char unobserved92[4];
    int value;  // +96
    unsigned char unobserved100[44];
};

class HealthBar : public Gauge {
public:
    virtual void update(double elapsed);
    HealthBar(ASprite* sprite, int frame, int fillFrame, int overlayFrame);
    virtual ~HealthBar();
    virtual void draw2d() const;
};

void HealthBar::draw2d() const
{
    if (flags & 1)
        Gauge::draw2d();
}

void HealthBar::update(double elapsed)
{
    Player* player = Player::s_player;
    if (player) {
        if (player->getHealth() < 100)
            triggerFlash(250, -1);
        value = range - range * player->getHealth() / player->getMaxHealth();
        Gauge::update(elapsed);
    }
}

HealthBar::~HealthBar() {}

HealthBar::HealthBar(ASprite* sprite, int frame, int fillFrame, int overlayFrame)
    : Gauge(sprite, frame, fillFrame, overlayFrame)
{
}
