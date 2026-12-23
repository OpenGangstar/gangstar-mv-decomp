// CarBar.cpp: Miami translation unit (retail file symbol index 3221).
// Reconstructed from Miami retail assembly; the HUD element shapes are adapted
// from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/HudElement.h and ArmorBar.cpp. See src/game/world/WCH-LICENSE.txt.
// CarBar shows the player's vehicle health, flashing below 30%. Player has
// its Character base at +4. update is CarBar's key function, so its vtable
// is emitted here.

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

// Shared header statics of gameloft::ai: the vehicle state transition tables.
namespace gameloft {
namespace ai {

struct TransitionTable {
    TransitionTable(const int* transitions, int count) : transitions(transitions), count(count) {}

    const int* transitions;
    int count;
};

static const int civ_vehicle_trans[] = {
    0, 2, 3, 1, 0, 1, 1, 2, 3,
};

static const int cop_vehicle_trans[] = {
    1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
    5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1,
};

static const int scripted_vehicle_trans[] = {
    1, 0, 1, 1, 2, 1, 5, 0, 5, 5, 6, 3, 3, 7, 5, 3, 5, 7,
};

static const TransitionTable civ_vehicle(civ_vehicle_trans, 9);
static const TransitionTable cop_vehicle(cop_vehicle_trans, 33);
static const TransitionTable scripted_vehicle(scripted_vehicle_trans, 18);

}
}

class ASprite;

class Weapon {
public:
    bool isGrenade() const;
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

// irr::core::vector2d<f32> / rect<f32> shapes for the touch region.
struct vector2df {
    vector2df(float x, float y) : X(x), Y(y) {}
    vector2df(const vector2df& other) : X(other.X), Y(other.Y) {}
    vector2df& operator=(const vector2df& other)
    {
        X = other.X;
        Y = other.Y;
        return *this;
    }
    float X;
    float Y;
};

struct HudTouchRegion {
    HudTouchRegion(float x, float y, float x2, float y2) : UpperLeftCorner(x, y), LowerRightCorner(x2, y2) {}
    vector2df UpperLeftCorner;
    vector2df LowerRightCorner;
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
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
    int touchTime;               // +64
    unsigned char unobserved68[16];
    int flashTime;               // +84
};

class Gauge : public HudElement {
public:
    Gauge(ASprite* sprite, int frame, int fillFrame, int overlayFrame);
    virtual ~Gauge();
    virtual void update(double elapsed);
    virtual void draw2d() const;
    void triggerFlash(int duration, int count);

protected:
    int maximum;   // +88
    int capacity;  // +92
    int value96;   // +96
    int value100;  // +100
    unsigned char unobserved104[40];
};

class CarBar : public Gauge {
public:
    virtual void update(double elapsed);
    CarBar(ASprite* sprite, int frame, int fillFrame, int overlayFrame);
    virtual ~CarBar();
    virtual void draw2d() const;
};

CarBar::CarBar(ASprite* sprite, int frame, int fillFrame, int overlayFrame)
    : Gauge(sprite, frame, fillFrame, overlayFrame)
{
}

CarBar::~CarBar() {}

// draw2d keeps retail's inverted null test, which GCC folds into a call on
// the constant-null player.
void CarBar::draw2d() const
{
    Player* player = Player::s_player;
    if (!(flags & 1))
        return;
    if (player == 0) {
        if (!(player->stateFlags & 0x400))
            return;
        if (!player->isInVehicle())
            return;
    }
    Gauge::draw2d();
}

void CarBar::update(double elapsed)
{
    Player* player = Player::s_player;
    if (!player)
        return;
    if ((player->stateFlags & 0x400) && player->isInVehicle()) {
        int health = player->getVehicle()->getHealth();
        int maxHealth = player->getVehicle()->getMaxHealth();
        if ((float)health / (float)maxHealth < 0.3)
            triggerFlash(250, -1);
        int top = maximum;
        value96 = top - top * player->getVehicle()->getHealth() / player->getVehicle()->getMaxHealth();
    }
    Gauge::update(elapsed);
}
