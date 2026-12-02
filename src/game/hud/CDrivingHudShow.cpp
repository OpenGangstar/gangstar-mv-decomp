// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/CDrivingHud.cpp. License in ../rendering/WCH-LICENSE.txt.
// Isolated observed ABI views only; no objects, vtables or class data defined.
class CHudManager;
class Vehicle;
namespace Structs { struct Player; }
namespace glitch { namespace collada { class CColladaFactory; } }

class LevelObject {
public:
    int GetMetatype();
};

// Actual named primary entries preceding getVehicle. Return types of unused
// entries remain provisional; only their observed slot order is represented.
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
    virtual void hide();
    virtual void show();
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

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
protected:
    bool visible;
    unsigned long long visibilityBits;
    CHudManager* manager;
};
class CDrivingHud : public IHud {
public:
    // Actual existing hide is the external key function for this isolated
    // declaration order. Base virtual slot positions remain show0/hide4.
    virtual void hide();
    virtual void show();
};

static inline HudElement* component(CHudManager* manager, unsigned int offset)
{
    return *reinterpret_cast<HudElement**>(reinterpret_cast<unsigned char*>(manager) + offset);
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
            // The actual caller passes the returned pointer unchanged.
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
