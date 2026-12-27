// Reconstructed from Miami retail assembly; the class shapes are adapted
// from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/HudElement.h and the Gauge headers. See
// src/game/world/WCH-LICENSE.txt. ThrowBar is a Miami addition.
//
// Translation unit Game/HUD/Elements/ThrowBar.cpp (ThrowBar.cpp#3762), in
// retail address order. ThrowBar shows the grenade throw charge. HudElement
// derives from IUpdatable, IDrawable (+4) and ITouchable (+8); its primary
// vtable group has 17 slots, IDrawable's 5 and ITouchable's 3 (ITouchable
// has no virtual destructor). ThrowBar::update is ThrowBar's key function,
// so this file emits _ZTV8ThrowBar, as retail does; it justifies the
// header-inline show() (retail WEAK), which ignores the call. Field names
// are placeholders.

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

class Weapon {
public:
    bool isGrenade() const;
    unsigned int getRange() const;
};

class Vehicle {
public:
    virtual void unknownVehicleSlot0();
    virtual void unknownVehicleSlot1();
    virtual void unknownVehicleSlot2();
    virtual void unknownVehicleSlot3();
    virtual void unknownVehicleSlot4();
    virtual void unknownVehicleSlot5();
    virtual void unknownVehicleSlot6();
    virtual void unknownVehicleSlot7();
    virtual void unknownVehicleSlot8();
    virtual void unknownVehicleSlot9();
    virtual void unknownVehicleSlot10();
    virtual void unknownVehicleSlot11();
    virtual void unknownVehicleSlot12();
    virtual void unknownVehicleSlot13();
    virtual void unknownVehicleSlot14();
    virtual void unknownVehicleSlot15();
    virtual void unknownVehicleSlot16();
    virtual void unknownVehicleSlot17();
    virtual void unknownVehicleSlot18();
    virtual void unknownVehicleSlot19();
    virtual void unknownVehicleSlot20();
    virtual void unknownVehicleSlot21();
    virtual void unknownVehicleSlot22();
    virtual void unknownVehicleSlot23();
    virtual void unknownVehicleSlot24();
    virtual void unknownVehicleSlot25();
    virtual void unknownVehicleSlot26();
    virtual void unknownVehicleSlot27();
    virtual void unknownVehicleSlot28();
    virtual void unknownVehicleSlot29();
    virtual void unknownVehicleSlot30();
    virtual void unknownVehicleSlot31();
    virtual int getMaxHealth();  // slot 32 (+128)
    virtual int getHealth();     // slot 33 (+132)
};

class PlayerPrimary {
public:
    virtual void unknownPlayerSlot0();
    virtual void unknownPlayerSlot1();
    virtual void unknownPlayerSlot2();
    virtual void unknownPlayerSlot3();
    virtual void unknownPlayerSlot4();
    virtual void unknownPlayerSlot5();
    virtual void unknownPlayerSlot6();
    virtual void unknownPlayerSlot7();
    virtual void unknownPlayerSlot8();
    virtual void unknownPlayerSlot9();
    virtual void unknownPlayerSlot10();
    virtual void unknownPlayerSlot11();
    virtual void unknownPlayerSlot12();
    virtual void unknownPlayerSlot13();
    virtual void unknownPlayerSlot14();
    virtual void unknownPlayerSlot15();
    virtual void unknownPlayerSlot16();
    virtual Vehicle* getVehicle();       // slot 17 (+68)
    virtual Weapon* getCurrentWeapon();  // slot 18 (+72)
};

class Character {
public:
    virtual void unknownCharacterSlot0();
    virtual void unknownCharacterSlot1();
    virtual void unknownCharacterSlot2();
    virtual void unknownCharacterSlot3();
    virtual void unknownCharacterSlot4();
    virtual void unknownCharacterSlot5();
    virtual void unknownCharacterSlot6();
    virtual void unknownCharacterSlot7();
    virtual void unknownCharacterSlot8();
    virtual void unknownCharacterSlot9();
    virtual void unknownCharacterSlot10();
    virtual void unknownCharacterSlot11();
    virtual void unknownCharacterSlot12();
    virtual void unknownCharacterSlot13();
    virtual void unknownCharacterSlot14();
    virtual void unknownCharacterSlot15();
    virtual void unknownCharacterSlot16();
    virtual void unknownCharacterSlot17();
    virtual void unknownCharacterSlot18();
    virtual void unknownCharacterSlot19();
    virtual void unknownCharacterSlot20();
    virtual void unknownCharacterSlot21();
    virtual void unknownCharacterSlot22();
    virtual void unknownCharacterSlot23();
    virtual void unknownCharacterSlot24();
    virtual void unknownCharacterSlot25();
    virtual void unknownCharacterSlot26();
    virtual void unknownCharacterSlot27();
    virtual void unknownCharacterSlot28();
    virtual void unknownCharacterSlot29();
    virtual void unknownCharacterSlot30();
    virtual void unknownCharacterSlot31();
    virtual void unknownCharacterSlot32();
    virtual void unknownCharacterSlot33();
    virtual void unknownCharacterSlot34();
    virtual void unknownCharacterSlot35();
    virtual void unknownCharacterSlot36();
    virtual void unknownCharacterSlot37();
    virtual void unknownCharacterSlot38();
    virtual void unknownCharacterSlot39();
    virtual void unknownCharacterSlot40();
    virtual void unknownCharacterSlot41();
    virtual void unknownCharacterSlot42();
    virtual void unknownCharacterSlot43();
    virtual void unknownCharacterSlot44();
    virtual void unknownCharacterSlot45();
    virtual void unknownCharacterSlot46();
    virtual void unknownCharacterSlot47();
    virtual void unknownCharacterSlot48();
    virtual void unknownCharacterSlot49();
    virtual void unknownCharacterSlot50();
    virtual void unknownCharacterSlot51();
    virtual void unknownCharacterSlot52();
    virtual void unknownCharacterSlot53();
    virtual void unknownCharacterSlot54();
    virtual void unknownCharacterSlot55();
    virtual void unknownCharacterSlot56();
    virtual void unknownCharacterSlot57();
    virtual void unknownCharacterSlot58();
    virtual void unknownCharacterSlot59();
    virtual void unknownCharacterSlot60();
    virtual void unknownCharacterSlot61();
    virtual void unknownCharacterSlot62();
    virtual void unknownCharacterSlot63();
    virtual void unknownCharacterSlot64();
    virtual void unknownCharacterSlot65();
    virtual void unknownCharacterSlot66();
    virtual bool isInVehicle();  // slot 67 (+268)
};

class Player : public PlayerPrimary, public Character {
public:
    static Player* s_player;
    unsigned char unobserved8[0x588 - 8];
    unsigned int stateFlags;  // +0x588; 0x400 = driving
};

class Timer {
public:
    virtual void unknownTimerSlot0();
    virtual void unknownTimerSlot1();
    virtual void unknownTimerSlot2();
    virtual void unknownTimerSlot3();
    virtual unsigned int getTime();  // slot 4 (+16)
};

struct TimeSource {
    unsigned char unobserved0[32];
    Timer* timer;  // +32
};

class CControlManager {
public:
    unsigned int getThrowTimer();
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unobserved0[0x179bc];
    TimeSource* m_time;                  // +0x179bc
    unsigned char unobserved179c0[0x179e4 - 0x179c0];
    CControlManager* m_controlManager;   // +0x179e4
};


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

struct vector2df {
    float X;
    float Y;
};

struct HudTouchRegion {
    vector2df UpperLeftCorner;
    vector2df LowerRightCorner;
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
    virtual HudTouchRegion getTouchRegion();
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
    unsigned int flags;          // +12, bit 0 visible
    HudTouchRegion touchRegion;  // +16
    float unknown32;
    float unknown36;
    bool wasInRegionLastFrame;   // +40
    ASprite* sprite;             // +44
    int frame;                   // +48
    int unknown52;
    int unknown56;               // +56
    int unknown60;
    int unknown64;
    unsigned char unobserved68[16];
    int m_flashTime;             // +84
};

class Gauge : public HudElement {
public:
    Gauge(ASprite* sprite, int frame, int fillFrame, int overlayFrame);
    virtual void update(double elapsed);
    virtual ~Gauge();
    virtual void draw2d() const;

protected:
    int m_maximum;               // +88
    int m_capacity;              // +92
    int m_value96;               // +96
    int m_value100;              // +100
};

class ThrowBar : public Gauge {
public:
    virtual void update(double elapsed);
    ThrowBar(ASprite* sprite, int frame, int fillFrame, int overlayFrame);
    virtual ~ThrowBar();
    virtual void show() {}
    virtual void draw2d() const;

    static int y;
};

// No code uses this member; its type is assumed.
int ThrowBar::y = 0;

void ThrowBar::draw2d() const
{
    if (flags & 1)
        Gauge::draw2d();
}

void ThrowBar::update(double elapsed)
{
    Player* player = Player::s_player;
    if (!player || !player->getCurrentWeapon() || !player->getCurrentWeapon()->isGrenade()) {
        flags &= ~1;
        return;
    }
    unsigned int held = Application::GetInstance()->m_time->timer->getTime();
    held -= Application::GetInstance()->m_controlManager->getThrowTimer();
    unsigned int range = player->getCurrentWeapon()->getRange();
    if (held <= range) {
        if (held != 0) {
            flags |= 1;
            m_value100 = m_capacity - held * m_capacity / range;
        }
    }
    if (m_flashTime == 0)
        m_value100 = m_capacity;
    Gauge::update(elapsed);
}

ThrowBar::~ThrowBar() {}

ThrowBar::ThrowBar(ASprite* sprite, int frame, int fillFrame, int overlayFrame)
    : Gauge(sprite, frame, fillFrame, overlayFrame)
{
    unknown56 = 0;
}
