// CDrivingHud.cpp: one source for the retail translation unit CDrivingHud.cpp
// (STT_FILE #2817, Game/HUD), verified in per-TU mode (miami_tu_v1). It merges the
// CDrivingHud bodies of the former units CDrivingHudShow.cpp, CDrivingHudHide.cpp,
// CDrivingHudShowSpyGauge.cpp, CDrivingHudShowCash.cpp, HudTypeQueries.cpp,
// HudVisibilityToggles.cpp, HudModeStructors.cpp and ActivateAccelerometer.cpp on one
// class view. Functions appear in retail address order.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/IHud.h, CDrivingHud.h and CDrivingHud.cpp. MIT notice retained in
// WCH-LICENSE.txt. Miami widens the element mask (+8) to 64 bits, keeps the manager at +16
// and uses visibility bit 0x2000 for the cash counter where WCH used 0x8000.
//
// Class view: CDrivingHud derives from IHud and fills the retail 6-slot vtable (show, hide,
// isVisible, isWalkingHud, isDrivingHud, isFlyingHud). show, the key function, is defined
// here, so this file emits _ZTV11CDrivingHud: an uncredited data extra that justifies the
// class-inline (retail-WEAK) isDrivingHud selection (comdat_referrers). The IHud defaults
// are declared only; their definitions belong to another unit.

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

class CHudManager;

class LevelObject {
public:
    int GetMetatype();
};

// Named Player primary entries preceding getVehicle. Return types of unused entries
// remain provisional; only their slot order is represented.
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

class HudElement {
public:
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();                                            // +0x0c
    virtual void show();                                            // +0x10
};

class DrivingControlHandler {
public:
    void enableAccelerometer();
};

namespace glf {
class InputManager {
public:
    void EnableAccelerometer(bool enable, float interval);
};

class App {
public:
    InputManager* GetInputMgr();
};
} // namespace glf

class Application : public glf::App {
public:
    static Application* GetInstance();
};

void activateAccelerometer(bool enable);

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

    bool visible;                       // +4
    unsigned long long visibilityBits;  // +8
    CHudManager* manager;               // +16
};

class CDrivingHud : public IHud {
public:
    explicit CDrivingHud(CHudManager* manager);
    ~CDrivingHud();

    virtual void show();
    virtual void hide();
    virtual bool isDrivingHud() const { return true; }

    void showSpyGauge(bool show);
    void showMinisave(bool show);
    void showCash(bool show);
    void toggleAttackButton(bool enable);
};

// CHudManager keeps its HUD elements at fixed offsets; only the offsets are observed here.
static inline HudElement* component(CHudManager* manager, unsigned int offset)
{
    return *reinterpret_cast<HudElement**>(reinterpret_cast<unsigned char*>(manager) + offset);
}

// CHudManager's current throttle mode, set by setThrottleMode.
static inline int throttleMode(CHudManager* manager)
{
    return *reinterpret_cast<int*>(reinterpret_cast<unsigned char*>(manager) + 32);
}

// ---------------------------------------------------------------------------
// Bodies, retail address order.

CDrivingHud::CDrivingHud(CHudManager* hudManager) : IHud(hudManager)
{
    visibilityBits = 0x19b03998ULL;
}

CDrivingHud::~CDrivingHud() {}

void CDrivingHud::hide()
{
    visible = false;
    component(manager, 40)->hide();
    component(manager, 48)->hide();
    component(manager, 52)->hide();
    component(manager, 44)->hide();
    component(manager, 56)->hide();
    component(manager, 64)->hide();
    component(manager, 68)->hide();
    component(manager, 60)->hide();
    component(manager, 84)->hide();
    component(manager, 88)->hide();
    component(manager, 92)->hide();
    component(manager, 96)->hide();
    component(manager, 100)->hide();
    component(manager, 104)->hide();
    component(manager, 156)->hide();
    component(manager, 208)->hide();
    component(manager, 188)->hide();
    component(manager, 160)->hide();
    component(manager, 164)->hide();
    component(manager, 168)->hide();
    component(manager, 172)->hide();
    component(manager, 180)->hide();
    component(manager, 116)->hide();
    component(manager, 120)->hide();
    component(manager, 176)->hide();
    component(manager, 192)->hide();
    component(manager, 148)->hide();
    component(manager, 124)->hide();
}

void CDrivingHud::showSpyGauge(bool show)
{
    if (show) {
        component(manager, 176)->show();
        visibilityBits |= 0x02000000ULL;
    } else {
        component(manager, 176)->hide();
        visibilityBits &= ~0x02000000ULL;
    }
}

void CDrivingHud::showMinisave(bool show)
{
    if (show) {
        if (isVisible())
            component(manager, 124)->show();
        visibilityBits |= 0x100000000ULL;
    } else {
        component(manager, 124)->hide();
        visibilityBits &= ~0x100000000ULL;
    }
}

void CDrivingHud::showCash(bool show)
{
    if (show)
        visibilityBits |= 0x2000ULL;
    else
        visibilityBits &= ~0x2000ULL;
}

void CDrivingHud::toggleAttackButton(bool show)
{
    if (!visible)
        return;
    if (show) {
        switch (throttleMode(manager)) {
        case 0x70000:
            visibilityBits |= 0x10000ULL;
            component(manager, 96)->show();
            break;
        case 0x300008:
            visibilityBits |= 0x100000ULL;
            component(manager, 104)->show();
            break;
        case 0xc004:
            visibilityBits |= 0x4000ULL;
            component(manager, 52)->show();
            break;
        }
    } else {
        switch (throttleMode(manager)) {
        case 0x70000:
            visibilityBits &= ~0x10000ULL;
            component(manager, 96)->hide();
            break;
        case 0x300008:
            visibilityBits &= ~0x100000ULL;
            component(manager, 104)->hide();
            break;
        case 0xc004:
            visibilityBits &= ~0x4000ULL;
            component(manager, 52)->hide();
            break;
        }
    }
}

void activateAccelerometer(bool enable)
{
    Application::GetInstance()->GetInputMgr()->EnableAccelerometer(enable, 1.0f / 30.0f);
}

void CDrivingHud::show()
{
    visible = true;
    if (visibilityBits & (1ull << 0)) component(manager, 40)->show();
    if (visibilityBits & (1ull << 1)) component(manager, 44)->show();
    if (visibilityBits & (1ull << 2)) {
        component(manager, 56)->show();
        component(manager, 60)->show();
    }
    if (visibilityBits & (1ull << 3)) {
        component(manager, 64)->show();
        component(manager, 68)->show();
    }
    if (visibilityBits & (1ull << 14)) component(manager, 52)->show();
    if (visibilityBits & (1ull << 15)) component(manager, 48)->show();
    if (visibilityBits & (1ull << 18)) component(manager, 84)->show();
    if (visibilityBits & (1ull << 19)) component(manager, 88)->show();
    if (visibilityBits & (1ull << 16)) component(manager, 96)->show();
    if (visibilityBits & (1ull << 17)) component(manager, 92)->show();
    if (visibilityBits & (1ull << 20)) component(manager, 104)->show();
    if (visibilityBits & (1ull << 21)) component(manager, 100)->show();
    if (visibilityBits & (1ull << 7)) component(manager, 156)->show();
    if (visibilityBits & (1ull << 8)) component(manager, 208)->show();
    if (visibilityBits & (1ull << 12)) component(manager, 188)->show();
    if (visibilityBits & (1ull << 10)) component(manager, 160)->show();
    if (visibilityBits & (1ull << 29)) component(manager, 164)->show();
    if (visibilityBits & (1ull << 27)) component(manager, 168)->show();
    if (visibilityBits & (1ull << 13)) component(manager, 180)->show();
    if (visibilityBits & (1ull << 24)) {
        component(manager, 116)->show();
        component(manager, 120)->show();
    }
    if (visibilityBits & (1ull << 25)) component(manager, 176)->show();
    if (visibilityBits & (1ull << 28)) component(manager, 192)->show();
    if (visibilityBits & (1ull << 32)) component(manager, 124)->show();
    if (visibilityBits & (1ull << 4)) {
        if (Player::s_player->getVehicle()) {
            // The retail caller passes the returned pointer unchanged.
            int type = reinterpret_cast<LevelObject*>(Player::s_player->getVehicle())->GetMetatype();
            if (type == 242 || type == 74 || type == 5)
                component(manager, 148)->show();
        }
    }
    if (visibilityBits & (1ull << 23)) {
        activateAccelerometer(true);
        unsigned char* app = reinterpret_cast<unsigned char*>(Application::GetInstance());
        unsigned char* controls = *reinterpret_cast<unsigned char**>(app + 0x179e4);
        (*reinterpret_cast<DrivingControlHandler**>(controls + 8))->enableAccelerometer();
    }
}
