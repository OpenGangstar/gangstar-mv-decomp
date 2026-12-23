// GSWeaponShopMenu.cpp: one source for the retail translation unit GSWeaponShopMenu.cpp
// (STT_FILE #2009), verified in got-tools per-TU mode (miami_tu_v1). It merges
// gs-weapon-shop-menu-ctor and the GSWeaponShopMenu members of game-menu-state-structors
// and ui-gs-menu-stubs.
//
// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/GSWeaponShopMenu.cpp (GSWeaponShopMenu::ctor). Its MIT notice is retained in
// WCH-LICENSE.txt. Miami reaches the player, touch screen and HUD through
// their static instances and deactivates the HUD screen instead of touching
// the camera inputs. dtor() undoes ctor() and is reconstructed from Miami retail assembly.
// StateBase is header-only in retail (WEAK copies elsewhere); its virtuals are only
// declared here so they stay external. ctor() is GSWeaponShopMenu's key function, so this
// file emits _ZTV16GSWeaponShopMenu.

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

class StateMachine;

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void pause();
    void resume();
};

class MenuManager {
public:
    static MenuManager* getInstance();
    void hideTexts();
    void showTexts();
    void push(const char* name, bool keep);
};

class TouchScreenBase {
public:
    static TouchScreenBase* s_touchScreenBase;
    void clear();
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void hide();
    void show();
    void deactivateScreen();
    void activateScreen();
};

class Player {
public:
    static Player* s_player;

    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void Stop();
};

class StateBase {
public:
    virtual ~StateBase() {}
    virtual void ctor(const StateMachine* machine);
    virtual void dtor(const StateMachine* machine);
    virtual void pause(const StateMachine* machine);
    virtual void resume(const StateMachine* machine);
    virtual void update(StateMachine* machine);
    virtual void draw(const StateMachine* machine);
    virtual void draw2d(const StateMachine* machine);
    virtual void sleep(const StateMachine* machine);
    virtual void wakeup(const StateMachine* machine);
    virtual bool IsKindOf(int kind);
    virtual bool isDrawable();
};

class GSWeaponShopMenu : public StateBase {
public:
    GSWeaponShopMenu();
    virtual ~GSWeaponShopMenu();
    virtual void ctor(const StateMachine* machine);
    virtual void dtor(const StateMachine* machine);
    virtual void update(StateMachine* machine);
    virtual void draw(const StateMachine* machine);
};

GSWeaponShopMenu::GSWeaponShopMenu() {}

GSWeaponShopMenu::~GSWeaponShopMenu() {}

void GSWeaponShopMenu::update(StateMachine*) {}

void GSWeaponShopMenu::draw(const StateMachine*) {}

void GSWeaponShopMenu::dtor(const StateMachine*)
{
    MenuManager::getInstance()->showTexts();
    CHudManager* hud = CHudManager::s_hudManager;
    hud->show();
    ScriptManager::getInstance()->resume();
    hud->activateScreen();
}

void GSWeaponShopMenu::ctor(const StateMachine*)
{
    Player::s_player->Stop();
    TouchScreenBase::s_touchScreenBase->clear();
    ScriptManager::getInstance()->pause();
    CHudManager* hud = CHudManager::s_hudManager;
    hud->hide();
    MenuManager::getInstance()->hideTexts();
    MenuManager::getInstance()->push("InGameWeaponShop", false);
    hud->deactivateScreen();
}
