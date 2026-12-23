// CFlyingHud.cpp: one source for the retail translation unit CFlyingHud.cpp (STT_FILE #2853,
// retail path Game/HUD/CFlyingHud.cpp), verified in got-tools-v3.7 per-TU mode (miami_tu_v1).
// It merges CFlyingHudHide.cpp, CFlyingHudToggleAttack.cpp, CFlyingHudShow.cpp and the
// CFlyingHud parts of HudTypeQueries.cpp, HudModeStructors.cpp and HudVisibilityToggles.cpp.
// Functions appear in retail address order.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/IHud.h and CDrivingHud.cpp (the WCH MIT notice is retained at
// src/game/world/WCH-LICENSE.txt); the flying HUD is a Miami addition reconstructed from Miami
// retail assembly. Miami widens the element mask (+8) to 64 bits and keeps the manager at +16.
//
// show() is CFlyingHud's key function, so this file emits _ZTV10CFlyingHud. Its slots hold the
// IHud queries and the inline CFlyingHud::isFlyingHud, which are weak in retail. The IHud
// queries are only declared here: their retail copies are in CCameraHud.cpp, and declaring them
// keeps IHud's vtable and query copies out of this object without changing any linked byte.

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

class Vehicle;
namespace Structs { struct Player; }
namespace glitch { namespace collada { class CColladaFactory; } }

class LevelObject {
public:
    int GetMetatype();
};

// Actual named primary entries preceding getVehicle. Return types of unused entries remain
// provisional; only their observed slot order is represented.
class Player {
public:
    virtual int getMarkerType();
    virtual ~Player();
    virtual void Load(const Structs::Player&, glitch::collada::CColladaFactory*);
    virtual void enable();
    virtual bool isInSnipingHUD();
    virtual void leaveCombat();
    virtual void Update(int);
    virtual void Stop();
    virtual void setVehicle(Vehicle*);
    virtual void move(float, float);
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual void show(bool);
    virtual void hide();
    virtual void applyDamage(int, int, LevelObject*);
    virtual void startDriving();
    virtual Vehicle* getVehicle() const;
    static Player* s_player;
};

class DrivingControlHandler {
public:
    void enableAccelerometer();
};

class Application {
public:
    static Application* GetInstance();
};

void activateAccelerometer(bool);

class HudElement {
public:
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
    virtual void show();
};

// Partial Miami CHudManager layout; components addressed by byte offset.
class CHudManager {
public:
    unsigned char unobserved0[32];
    int throttleMode;           // +32, see CHudManager::setThrottleMode
    unsigned char unobserved36[4];
    HudElement* component40;    // +40
    HudElement* component44;    // +44
    HudElement* component48;    // +48
    HudElement* component52;    // +52
    HudElement* component56;    // +56
    HudElement* component60;    // +60
    HudElement* component64;    // +64
    HudElement* component68;    // +68
    unsigned char unobserved72[12];
    HudElement* component84;    // +84
    HudElement* component88;    // +88
    HudElement* component92;    // +92
    HudElement* attackButton;   // +96: the flying HUD's single attack button
    HudElement* component100;   // +100
    HudElement* component104;   // +104
    unsigned char unobserved108[8];
    HudElement* component116;   // +116
    HudElement* component120;   // +120
    unsigned char unobserved124[24];
    HudElement* component148;   // +148
    unsigned char unobserved152[4];
    HudElement* minimap;        // +156
    HudElement* healthBar;      // +160
    HudElement* armorBar;       // +164
    HudElement* carBar;         // +168
    HudElement* throwBar;       // +172
    HudElement* spyGauge;       // +176
    HudElement* cashIcon;       // +180
    unsigned char unobserved184[4];
    HudElement* component188;   // +188
    HudElement* component192;   // +192
    unsigned char unobserved196[12];
    HudElement* weaponSelector; // +208
};

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
    virtual bool isVisible() const;
    virtual bool isWalkingHud() const;
    virtual bool isDrivingHud() const;
    virtual bool isFlyingHud() const;

protected:
    explicit IHud(CHudManager* hudManager) : visible(false), manager(hudManager) {}

    bool visible;                      // +4
    unsigned long long visibilityBits; // +8
    CHudManager* manager;              // +16
};

class CFlyingHud : public IHud {
public:
    explicit CFlyingHud(CHudManager* manager);
    ~CFlyingHud();
    virtual void show();
    virtual void hide();
    virtual bool isFlyingHud() const { return true; }

    void showSpyGauge(bool show);
    void showCash(bool show);
    void toggleAttackButton(bool show);
};

CFlyingHud::CFlyingHud(CHudManager* hudManager) : IHud(hudManager)
{
    visibilityBits = 0x190f3990ULL;
}

CFlyingHud::~CFlyingHud() {}

void CFlyingHud::hide()
{
    visible = false;
    manager->component40->hide();
    manager->component48->hide();
    manager->component52->hide();
    manager->component44->hide();
    manager->component56->hide();
    manager->component64->hide();
    manager->component68->hide();
    manager->component60->hide();
    manager->component84->hide();
    manager->component88->hide();
    manager->component92->hide();
    manager->attackButton->hide();
    manager->component100->hide();
    manager->component104->hide();
    manager->minimap->hide();
    manager->weaponSelector->hide();
    manager->component188->hide();
    manager->healthBar->hide();
    manager->armorBar->hide();
    manager->carBar->hide();
    manager->throwBar->hide();
    manager->cashIcon->hide();
    manager->component116->hide();
    manager->component120->hide();
    manager->spyGauge->hide();
    manager->component192->hide();
    manager->component148->hide();
}

void CFlyingHud::showSpyGauge(bool show)
{
    if (show) {
        manager->spyGauge->show();
        visibilityBits |= 0x02000000ULL;
    } else {
        manager->spyGauge->hide();
        visibilityBits &= ~0x02000000ULL;
    }
}

void CFlyingHud::showCash(bool show)
{
    if (show)
        visibilityBits |= 0x2000ULL;
    else
        visibilityBits &= ~0x2000ULL;
}

// The flying HUD has a single attack button (visibility bit 0x10000).
void CFlyingHud::toggleAttackButton(bool show)
{
    if (!visible)
        return;
    if (show) {
        visibilityBits |= 0x10000ULL;
        manager->attackButton->show();
    } else {
        visibilityBits &= ~0x10000ULL;
        manager->attackButton->hide();
    }
}

// The same body as CDrivingHud::show without the bit-32 element.
void CFlyingHud::show()
{
    visible = true;
    if (visibilityBits & (1ull << 0)) manager->component40->show();
    if (visibilityBits & (1ull << 1)) manager->component44->show();
    if (visibilityBits & (1ull << 2)) {
        manager->component56->show();
        manager->component60->show();
    }
    if (visibilityBits & (1ull << 3)) {
        manager->component64->show();
        manager->component68->show();
    }
    if (visibilityBits & (1ull << 14)) manager->component52->show();
    if (visibilityBits & (1ull << 15)) manager->component48->show();
    if (visibilityBits & (1ull << 18)) manager->component84->show();
    if (visibilityBits & (1ull << 19)) manager->component88->show();
    if (visibilityBits & (1ull << 16)) manager->attackButton->show();
    if (visibilityBits & (1ull << 17)) manager->component92->show();
    if (visibilityBits & (1ull << 20)) manager->component104->show();
    if (visibilityBits & (1ull << 21)) manager->component100->show();
    if (visibilityBits & (1ull << 7)) manager->minimap->show();
    if (visibilityBits & (1ull << 8)) manager->weaponSelector->show();
    if (visibilityBits & (1ull << 12)) manager->component188->show();
    if (visibilityBits & (1ull << 10)) manager->healthBar->show();
    if (visibilityBits & (1ull << 29)) manager->armorBar->show();
    if (visibilityBits & (1ull << 27)) manager->carBar->show();
    if (visibilityBits & (1ull << 13)) manager->cashIcon->show();
    if (visibilityBits & (1ull << 24)) {
        manager->component116->show();
        manager->component120->show();
    }
    if (visibilityBits & (1ull << 25)) manager->spyGauge->show();
    if (visibilityBits & (1ull << 28)) manager->component192->show();
    if (visibilityBits & (1ull << 4)) {
        if (Player::s_player->getVehicle()) {
            // The actual caller passes the returned pointer unchanged.
            int type = reinterpret_cast<LevelObject*>(Player::s_player->getVehicle())->GetMetatype();
            if (type == 242 || type == 74 || type == 5)
                manager->component148->show();
        }
    }
    if (visibilityBits & (1ull << 23)) {
        activateAccelerometer(true);
        unsigned char* app = reinterpret_cast<unsigned char*>(Application::GetInstance());
        unsigned char* controls = *reinterpret_cast<unsigned char**>(app + 0x179e4);
        (*reinterpret_cast<DrivingControlHandler**>(controls + 8))->enableAccelerometer();
    }
}
